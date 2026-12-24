ECConfig = {}

ECConfig.DURATION_THRESHOLDS = {
    { maxPrice = 10000, months = 1 },
    { maxPrice = 50000, months = 2 },
    { maxPrice = 100000, months = 3 },
    { maxPrice = 250000, months = 4 },
    { maxPrice = 500000, months = 6 },
    { maxPrice = 1000000, months = 7 },
    { maxPrice = math.huge, months = 8 },
}

ECConfig.PLACEABLE_EXEMPTIONS = {
    "data/placeables/brandless/animalHusbandries/chickenBarnSmall/chickenBarnSmall.xml",
    "data/placeables/brandless/animalHusbandries/sheepBarnSmall/sheepBarnSmall.xml",
    "data/placeables/brandless/animalHusbandries/pigBarnSmall/pigBarnSmall.xml",
    "data/placeables/brandless/animalHusbandries/horseBarnSmall/horseBarnSmall.xml",
    "data/placeables/brandless/animalHusbandries/cowBarnSmall/cowBarnSmall.xml",
    { modName = "FS25_FencelessPastures", path = "xml/caprines00.xml" },
    { modName = "FS25_FencelessPastures", path = "xml/caprines01.xml" },
    { modName = "FS25_FencelessPastures", path = "xml/chicken01.xml" },
    { modName = "FS25_FencelessPastures", path = "xml/cow00.xml" },
    { modName = "FS25_FencelessPastures", path = "xml/cow01.xml" },
    { modName = "FS25_FencelessPastures", path = "xml/grass.xml" },
    { modName = "FS25_FencelessPastures", path = "xml/horse00.xml" },
    { modName = "FS25_FencelessPastures", path = "xml/horse01.xml" },
    { modName = "FS25_FencelessPastures", path = "xml/pig00.xml" },
    { modName = "FS25_FencelessPastures", path = "xml/pig01.xml" },
}

ECConfig.DEPOSIT_FRACTION = 0.10

-- Ordered list of fill types used for material generation; weights come from ECSettings
ECConfig.RESOURCE_FILL_TYPES = {
    "BOARDS", "PLANKS", "WOODBEAM", "CEMENT", "PREFABWALL", "CEMENTBRICKS", "ROOFPLATES",
}

ECConfig.DEFAULT_MODE = "automatic"


ECConfig.GROUND_TYPE = "asphalt"

ECConfig.MIN_PRICE_FOR_CONSTRUCTION = 5000

ECConfig.OVERRIDE_EXISTING_CONSTRUCTIBLES = false

ECConfig.CANCELLATION_REFUND_FRACTION = 0.20
ECConfig.CANCELLATION_MATERIAL_REFUND_FRACTION = 0.35

ECConfig.FENCE_PADDING = 2
ECConfig.FENCE_INNER_OFFSET = 2

ECConfig.ACTIVATABLE_BUFFER = 3

ECConfig.FENCE_SIGN_I3D = "assets/sitesafety/i3ds/WarningSign1024.i3d"
ECConfig.FENCE_SIGN_HEIGHT = 1.25
ECConfig.FENCE_SIGN_PANEL_INTERVAL = 3

ECConfig.SITE_DECORATION_CELL_SIZE = 1
ECConfig.SITE_DECORATION_SIZE_BUFFER = 0.5
ECConfig.SITE_DECORATION_CLUSTER_CHANCE = 0.6
ECConfig.SITE_DECORATION_CLUSTER_RADIUS = 3
ECConfig.SITE_DECORATION_ATTEMPT_MULTIPLIER = 5
ECConfig.SITE_DECORATIONS = {
    { i3d = "data/maps/mapEU/textures/props/boots.i3d", max = 1 },
    { i3d = "data/maps/mapEU/textures/props/cementMixer01.i3d", max = 1 },
    { i3d = "data/maps/mapEU/textures/props/lockedContainer01.i3d", max = 1 },
    { i3d = "data/maps/mapEU/textures/props/sawhorse.i3d", max = 1, width = 3, depth = 2 },
    { i3d = "data/maps/mapEU/textures/props/stepStool.i3d", max = 1 },
    { i3d = "data/maps/mapEU/textures/props/wheelBarrow.i3d", max = 1 },
    { i3d = "data/maps/mapEU/textures/props/workBench01.i3d", max = 1 },
    { i3d = "data/placeables/brandless/decoration/boardStacks/boardStackSmall.i3d", max = 4, width = 5, depth = 2 },
    { i3d = "data/placeables/brandless/decoration/palletTruck/palletTruck.i3d", max = 1, width = 4, depth = 2 },
    { i3d = "data/placeables/brandless/decoration/garbageContainers/barrel01.i3d", max = 2 },
    { i3d = "data/placeables/brandless/decoration/garbageContainers/barrel02.i3d", max = 2 },
    { i3d = "data/placeables/brandless/decoration/garbageContainers/barrel03.i3d", max = 2 },
    { i3d = "data/placeables/brandless/decoration/garbageContainers/barrel04.i3d", max = 2 },
    { i3d = "data/placeables/brandless/decoration/garbageContainers/trashcan01.i3d", max = 2 },
    { i3d = "data/placeables/brandless/decoration/benches/bench02.i3d", max = 2 },
    { i3d = "data/placeables/brandless/decoration/garbageContainers/garbageContainers.i3d", max = 1 },
    { i3d = "data/placeables/mapAS/farmShacksAS/shackContainer01.i3d", max = 1, width = 9, depth = 6, priority = 1 },
    { i3d = "assets/fence/sign01.i3d", modLocal = true, max = 1 },
    { i3d = "assets/fence/sign02.i3d", modLocal = true, max = 1, width = 4, depth = 3 },
}

ECConfig.EASTER_EGG_SOUNDS = {
    "assets/sounds/easter_eggs/George1.ogg",
    "assets/sounds/easter_eggs/George2.ogg",
    "assets/sounds/easter_eggs/George3.ogg",
    "assets/sounds/easter_eggs/George4.ogg",
    "assets/sounds/easter_eggs/George5.ogg",
    "assets/sounds/easter_eggs/George6.ogg",
    "assets/sounds/easter_eggs/George7.ogg",
    "assets/sounds/easter_eggs/Ross 1.ogg",
    "assets/sounds/easter_eggs/Ross 2.ogg",
    "assets/sounds/easter_eggs/Ross3.ogg",
}
ECConfig.EASTER_EGG_CHANCE = 0.15
ECConfig.EASTER_EGG_COOLDOWN = 5000

ECConfig.SITE_SOUND_FILE = "assets/sounds/background.ogg"
ECConfig.SITE_SOUND_INNER_RADIUS_PADDING = 4
ECConfig.SITE_SOUND_OUTER_RADIUS_PADDING = 20
ECConfig.SITE_SOUND_VOLUME = 0.2

-- Demolition (optional, off by default): selling a building creates a demolition site instead
ECConfig.DEMOLITION_BASE_COST = 2000
ECConfig.DEMOLITION_COST_PER_SQM = 5
ECConfig.DEMOLITION_MAX_COST = 50000
ECConfig.DEMOLITION_LONG_PRICE_THRESHOLD = 100000
ECConfig.DEMOLITION_SHORT_MONTHS = 1
ECConfig.DEMOLITION_LONG_MONTHS = 2
ECConfig.DEMOLITION_SALVAGE_FRACTION = 0.25
ECConfig.DEMOLITION_MAX_PALLETS = 40
ECConfig.DEMOLITION_PALLET_GAP = 0.5
ECConfig.DEMOLITION_PALLET_TERRAIN_OFFSET = 0.2

ECConfig.SITE_VEHICLES = {
    { xmlFilename = "data/vehicles/jungheinrich/efgS50S/efgS50S.xml" },
    { xmlFilename = "data/vehicles/jcb/series547/series547.xml" }
}

function ECConfig.getMonthsForPrice(price)
    for _, threshold in ipairs(ECConfig.DURATION_THRESHOLDS) do
        if price <= threshold.maxPrice then
            return threshold.months
        end
    end
    return 12
end

function ECConfig.getDepositAmount(totalPrice)
    return math.floor(totalPrice * ECConfig.DEPOSIT_FRACTION)
end

function ECConfig.getLabourCost(totalPrice)
    local labourFraction = ECSettings.getValue('labourFraction')
    return math.floor(totalPrice * labourFraction) - ECConfig.getDepositAmount(totalPrice)
end

function ECConfig.getMaterialBudget(totalPrice)
    local labourFraction = ECSettings.getValue('labourFraction')
    return totalPrice - math.floor(totalPrice * labourFraction)
end

function ECConfig.getLabourPerPhase(totalPrice, numPhases)
    return math.floor(ECConfig.getLabourCost(totalPrice) / numPhases)
end

function ECConfig.getMaterialPerPhase(totalPrice, numPhases)
    return math.floor(ECConfig.getMaterialBudget(totalPrice) / numPhases)
end

function ECConfig.getMaterialUnitValue(fillTypeIndex)
    local fillType = g_fillTypeManager:getFillTypeByIndex(fillTypeIndex)
    if fillType == nil then
        return 0
    end
    return (fillType.pricePerLiter or 0) * EconomyManager.getPriceMultiplier()
end

-- Resources with a usable price and a non-zero budget weight (all weighted equally if every weight is 0)
function ECConfig.getWeightedResources()
    local validResources = {}
    local totalWeight = 0

    local rawWeights = {}
    local allZero = true
    for _, fillTypeName in ipairs(ECConfig.RESOURCE_FILL_TYPES) do
        local w = ECSettings.getValue("resourceWeight_" .. fillTypeName) or 0
        rawWeights[fillTypeName] = w
        if w > 0 then allZero = false end
    end

    for _, fillTypeName in ipairs(ECConfig.RESOURCE_FILL_TYPES) do
        local fillTypeIndex = g_fillTypeManager:getFillTypeIndexByName(fillTypeName)
        if fillTypeIndex ~= nil then
            local fillType = g_fillTypeManager:getFillTypeByIndex(fillTypeIndex)
            if fillType ~= nil and (fillType.pricePerLiter or 0) > 0 then
                local w = allZero and 1 or rawWeights[fillTypeName]
                if w > 0 then
                    table.insert(validResources, {
                        fillTypeIndex = fillTypeIndex,
                        fillTypeName = fillTypeName,
                        weight = w,
                        pricePerLiter = ECConfig.getMaterialUnitValue(fillTypeIndex),
                    })
                    totalWeight = totalWeight + w
                end
            end
        end
    end

    return validResources, totalWeight
end

function ECConfig.generateMaterialList(materialBudget)
    local validResources, totalWeight = ECConfig.getWeightedResources()

    if totalWeight == 0 or #validResources == 0 then
        return {}
    end

    local materials = {}
    for _, res in ipairs(validResources) do
        local share = (res.weight / totalWeight) * materialBudget
        local amount = math.max(1, math.floor(share / res.pricePerLiter))
        table.insert(materials, {
            fillTypeIndex = res.fillTypeIndex,
            fillTypeName = res.fillTypeName,
            amount = amount,
            delivered = 0,
            pricePerLiter = res.pricePerLiter,
        })
    end

    local supplyBonus = ECSettings.getValue('materialSupplyBonus')
    if supplyBonus > 0 then
        local discountRemaining = materialBudget * supplyBonus

        table.sort(materials, function(a, b) return a.pricePerLiter > b.pricePerLiter end)

        for _, mat in ipairs(materials) do
            if discountRemaining <= 0 then
                break
            end
            local unitsToRemove = math.min(mat.amount - 1, math.floor(discountRemaining / mat.pricePerLiter))
            mat.amount = mat.amount - unitsToRemove
            discountRemaining = discountRemaining - (unitsToRemove * mat.pricePerLiter)
        end
    end

    for _, mat in ipairs(materials) do
        mat.pricePerLiter = nil
    end

    return materials
end

-- Salvage returned on a demolition site: the value is split across resources using the same
-- budget weights as construction materials. Only fill types that come on a pallet are used.
function ECConfig.generateSalvageList(salvageValue)
    local validResources, totalWeight = ECConfig.getWeightedResources()
    local salvage = {}
    if totalWeight == 0 or salvageValue <= 0 then
        return salvage
    end

    for _, res in ipairs(validResources) do
        local fillType = g_fillTypeManager:getFillTypeByIndex(res.fillTypeIndex)
        if fillType ~= nil and fillType.palletFilename ~= nil and res.pricePerLiter > 0 then
            local share = (res.weight / totalWeight) * salvageValue
            local amount = math.floor(share / res.pricePerLiter)
            if amount >= 1 then
                table.insert(salvage, {
                    fillTypeIndex = res.fillTypeIndex,
                    fillTypeName = res.fillTypeName,
                    amount = amount,
                })
            end
        end
    end

    return salvage
end

function ECConfig.isExemptXmlFilename(xmlFilename)
    if xmlFilename == nil then
        return false
    end
    for _, exemption in ipairs(ECConfig.PLACEABLE_EXEMPTIONS) do
        local resolved
        if type(exemption) == "string" then
            resolved = exemption
        elseif exemption.resolved ~= nil then
            resolved = exemption.resolved
        else
            local mod = g_modManager:getModByName(exemption.modName)
            resolved = mod ~= nil and (mod.modDir .. exemption.path) or ""
            exemption.resolved = resolved
        end
        if xmlFilename == resolved then
            return true
        end
    end
    return false
end

function ECConfig.shouldApplyDemolition(placeable)
    if placeable == nil or placeable.isDeleted or placeable.storeItem == nil then
        return false
    end

    if placeable.spec_fence ~= nil then
        return false
    end

    -- Rice fields etc. are removed node by node, not sold as a whole
    if placeable:getDestructionMethod() ~= Placeable.DESTRUCTION.SELL then
        return false
    end

    -- Preplaced map buildings that revert to the map instead of being removed
    if placeable:getSellAction() == Placeable.SELL_AND_SPECTATOR_FARM then
        return false
    end

    if ECConfig.getPlaceableValue(placeable) <= ECConfig.MIN_PRICE_FOR_CONSTRUCTION then
        return false
    end

    return not ECConfig.isExemptXmlFilename(placeable.storeItem.xmlFilename)
end

function ECConfig.getPlaceableValue(placeable)
    local price = placeable:getPrice()
    if price == nil or price <= 0 then
        price = placeable.storeItem ~= nil and placeable.storeItem.price or 0
    end
    return price
end

function ECConfig.getDemolitionMonths(buildingValue)
    if buildingValue < ECConfig.DEMOLITION_LONG_PRICE_THRESHOLD then
        return ECConfig.DEMOLITION_SHORT_MONTHS
    end
    return ECConfig.DEMOLITION_LONG_MONTHS
end

-- Footprint sizes include the fence padding on each side; cost is based on the building itself
function ECConfig.getDemolitionCost(footprint)
    local pad = ECConfig.FENCE_PADDING * 2
    local sizeX = math.max(1, (footprint.sizeX or 10) - pad)
    local sizeZ = math.max(1, (footprint.sizeZ or 10) - pad)
    local cost = ECConfig.DEMOLITION_BASE_COST + sizeX * sizeZ * ECConfig.DEMOLITION_COST_PER_SQM
    return math.floor(math.min(cost, ECConfig.DEMOLITION_MAX_COST))
end

function ECConfig.getDemolitionSalvageValue(buildingValue)
    return math.floor(buildingValue * ECConfig.DEMOLITION_SALVAGE_FRACTION)
end

function ECConfig.shouldApplyConstruction(storeItem, placeable)
    if storeItem == nil then
        return false
    end

    local price = storeItem.price or 0
    if price <= ECConfig.MIN_PRICE_FOR_CONSTRUCTION then
        return false
    end

    if not ECConfig.OVERRIDE_EXISTING_CONSTRUCTIBLES then
        if placeable ~= nil and placeable.spec_constructible ~= nil then
            return false
        end
    end

    if placeable ~= nil and placeable.spec_fence ~= nil then
        return false
    end

    if ECConfig.isExemptXmlFilename(storeItem.xmlFilename) then
        return false
    end

    return true
end
