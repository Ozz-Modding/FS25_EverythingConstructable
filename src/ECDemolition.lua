ECDemolition = {}

-- ─── planning ────────────────────────────────────────────────────────────────

function ECDemolition.getPlaceableTransform(placeable)
    local root = placeable.rootNode
    local x, y, z = getWorldTranslation(root)
    local dx, _, dz = localDirectionToWorld(root, 0, 0, 1)
    local rotY = MathUtil.getYRotationFromDirection(dx, dz)
    return {x, y, z}, {0, rotY, 0}
end

-- Everything needed to show or start a demolition for a placeable, or nil if it doesn't apply.
-- Runs on both server and clients; the server's result is authoritative.
function ECDemolition.getPlan(placeable)
    if not ECSettings.getValue('demolitionEnabled') then
        return nil
    end
    if not ECConfig.shouldApplyDemolition(placeable) or placeable.rootNode == nil then
        return nil
    end

    local position, rotation = ECDemolition.getPlaceableTransform(placeable)
    local footprint = BuyPlaceableDataExtension.extractFootprint(placeable, position, rotation)
    local buildingValue = ECConfig.getPlaceableValue(placeable)

    return {
        position = position,
        rotation = rotation,
        footprint = footprint,
        buildingValue = buildingValue,
        cost = ECConfig.getDemolitionCost(footprint),
        months = ECConfig.getDemolitionMonths(buildingValue),
        salvageValue = ECConfig.getDemolitionSalvageValue(buildingValue),
    }
end

function ECDemolition.formatDuration(months)
    if months == 1 then
        return g_i18n:getText("ec_demolition_oneMonth")
    end
    return string.format(g_i18n:getText("ec_brush_months"), months)
end

-- ─── start (server) ──────────────────────────────────────────────────────────

-- Replaces the sale: the building is removed without payout, the demolition cost is charged
-- and a demolition site is created in its place. Returns false if the farm can't afford it.
function ECDemolition.start(placeable, plan)
    local manager = g_currentMission.ecProjectManager
    if manager == nil then
        return false
    end

    local farmId = placeable:getOwnerFarmId()
    local farm = g_farmManager:getFarmById(farmId)
    if farm == nil or farm.money < plan.cost then
        return false
    end

    local storeItemXml = placeable.storeItem.xmlFilename
    local salvage = ECConfig.generateSalvageList(plan.salvageValue)

    placeable:onSell()
    placeable:delete()

    if plan.cost > 0 then
        g_currentMission:addMoney(-plan.cost, farmId, MoneyType.SHOP_PROPERTY_BUY, true, true)
    end

    local project = manager:createDemolitionProject(
        farmId, storeItemXml, plan.position, plan.rotation,
        plan.buildingValue, plan.cost, plan.footprint, salvage
    )

    ECFenceBuilder.buildFence(project)
    ECFenceBuilder.buildInnerFence(project)
    ECSiteDecorator.decorate(project)

    g_server:broadcastEvent(ECCreateProjectEvent.new(project))

    if g_currentMission:getIsClient() then
        ECDemolition.notifyStarted(project)
    end

    print(string.format("EverythingConstructable: Demolition project %d started for %s (cost %d, %d month(s))",
        project.id, project:getStoreItemName(), plan.cost, project:getNumPhases()))

    return true
end

function ECDemolition.notifyStarted(project)
    g_currentMission:addGameNotification("", g_i18n:getText("ec_demolitionStarted"):format(project:getStoreItemName()), "")
end

-- ─── salvage (server) ────────────────────────────────────────────────────────

function ECDemolition.spawnSalvage(project)
    if not g_currentMission:getIsServer() then
        return
    end

    local queue = {}
    local maxPalletSize = 0
    for _, item in ipairs(project.salvage or {}) do
        local fillType = g_fillTypeManager:getFillTypeByIndex(item.fillTypeIndex)
        if fillType ~= nil and fillType.palletFilename ~= nil and item.amount >= 1 then
            local size = StoreItemUtil.getSizeValues(fillType.palletFilename, "vehicle", 0, {})
            maxPalletSize = math.max(maxPalletSize, size.width or 2, size.length or 2)
            table.insert(queue, {
                fillTypeIndex = item.fillTypeIndex,
                filename = fillType.palletFilename,
                remaining = item.amount,
            })
        end
    end

    if #queue == 0 then
        return
    end

    local spacing = maxPalletSize + ECConfig.DEMOLITION_PALLET_GAP
    local job = {
        project = project,
        queue = queue,
        positions = ECDemolition.getSalvagePositions(project, spacing),
        nextPosition = 1,
        numSpawned = 0,
    }

    ECDemolition.spawnNextPallet(job)
end

-- Grid of pallet positions across the cleared site, closest to the centre first
function ECDemolition.getSalvagePositions(project, spacing)
    local area = ECSiteDecorator.getPlacementArea(project)
    if area == nil then
        return {}
    end

    local cols = math.max(1, math.floor((area.halfX * 2) / spacing))
    local rows = math.max(1, math.floor((area.halfZ * 2) / spacing))

    local positions = {}
    for c = 1, cols do
        for r = 1, rows do
            local localX = (c - (cols + 1) * 0.5) * spacing
            local localZ = (r - (rows + 1) * 0.5) * spacing
            table.insert(positions, {
                x = area.cx + area.sideX * localX + area.dirX * localZ,
                z = area.cz + area.sideZ * localX + area.dirZ * localZ,
                rotY = area.rotY,
                dist = localX * localX + localZ * localZ,
            })
        end
    end

    table.sort(positions, function(a, b) return a.dist < b.dist end)
    return positions
end

function ECDemolition.spawnNextPallet(job)
    while #job.queue > 0 and job.queue[1].remaining < 1 do
        table.remove(job.queue, 1)
    end
    if #job.queue == 0 then
        return
    end

    local canAddPallet = g_currentMission.slotSystem:getCanAddLimitedObjects(SlotSystem.LIMITED_OBJECT_PALLET, 1)
    if job.numSpawned >= ECConfig.DEMOLITION_MAX_PALLETS or job.nextPosition > #job.positions or not canAddPallet then
        print(string.format("EverythingConstructable: Demolition project %d stopped spawning salvage after %d pallets (%d fill types left)",
            job.project.id, job.numSpawned, #job.queue))
        return
    end

    local item = job.queue[1]
    local pos = job.positions[job.nextPosition]
    job.nextPosition = job.nextPosition + 1

    local data = VehicleLoadingData.new()
    data:setFilename(item.filename)
    data:setPosition(pos.x, nil, pos.z, ECConfig.DEMOLITION_PALLET_TERRAIN_OFFSET)
    data:setRotation(0, pos.rotY, 0)
    data:setPropertyState(VehiclePropertyState.OWNED)
    data:setOwnerFarmId(job.project.farmId)
    data:setCustomParameter("spawnEmpty", true)

    data:load(ECDemolition.onSalvagePalletLoaded, ECDemolition, job)
end

function ECDemolition:onSalvagePalletLoaded(loadedVehicles, loadState, job)
    local item = job.queue[1]
    local pallet = loadedVehicles ~= nil and loadedVehicles[1] or nil

    if loadState ~= VehicleLoadingState.OK or pallet == nil then
        if loadedVehicles ~= nil then
            for _, v in ipairs(loadedVehicles) do
                v:delete()
            end
        end
        print("EverythingConstructable: Failed to load salvage pallet: " .. tostring(item.filename))
        table.remove(job.queue, 1)
        ECDemolition.spawnNextPallet(job)
        return
    end

    local fillUnitIndex = pallet:getFirstValidFillUnitToFill(item.fillTypeIndex)
    local capacity = fillUnitIndex ~= nil and pallet:getFillUnitCapacity(fillUnitIndex) or 0

    if capacity <= 0 then
        pallet:delete()
        table.remove(job.queue, 1)
    else
        local amount = math.min(item.remaining, capacity)
        pallet:addFillUnitFillLevel(job.project.farmId, fillUnitIndex, amount, item.fillTypeIndex, ToolType.UNDEFINED)
        item.remaining = item.remaining - amount
        job.numSpawned = job.numSpawned + 1
    end

    ECDemolition.spawnNextPallet(job)
end
