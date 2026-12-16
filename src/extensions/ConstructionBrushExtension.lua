ConstructionBrushExtension = {}

-- The brush blocks placement when the full purchase price exceeds the farm's money. Instead of
-- depending on how the game computes that price (which can change between patches), we credit
-- the farm with the part of the price the deposit defers while the brush runs its checks.
-- Whatever form the vanilla check takes, it then reduces to: deposit + displacement <= money.
ConstructionBrushExtension.activeCredit = nil

function ConstructionBrushExtension.appliesTo(brush)
    return ECSettings.current.constructionEnabled
        and brush.storeItem ~= nil
        and ECConfig.shouldApplyConstruction(brush.storeItem, brush.placeable)
end

function ConstructionBrushExtension.getDeferredAmount(brush)
    local price = g_currentMission.economyManager:getBuyPrice(brush.storeItem)
    return price - ECConfig.getDepositAmount(price)
end

function ConstructionBrushExtension.beginCredit(brush)
    if ConstructionBrushExtension.activeCredit ~= nil or not ConstructionBrushExtension.appliesTo(brush) then
        return false
    end

    local mission = g_currentMission
    local credit = ConstructionBrushExtension.getDeferredAmount(brush)
    local originalGetMoney = mission.getMoney

    ConstructionBrushExtension.activeCredit = {
        mission = mission,
        ownGetMoney = rawget(mission, "getMoney"),
    }
    mission.getMoney = function(m, ...)
        return originalGetMoney(m, ...) + credit
    end
    return true
end

function ConstructionBrushExtension.endCredit()
    local active = ConstructionBrushExtension.activeCredit
    if active == nil then
        return
    end
    -- Restoring nil falls back to the class method via the metatable
    active.mission.getMoney = active.ownGetMoney
    ConstructionBrushExtension.activeCredit = nil
end

-- Wraps a brush method so the game's money checks inside it only require the deposit.
-- Nested calls (e.g. updatePlaceablePosition -> verifyPlacement) apply the credit once.
function ConstructionBrushExtension.wrapWithDepositCredit(methodName)
    ConstructionBrushPlaceable[methodName] = Utils.overwrittenFunction(
        ConstructionBrushPlaceable[methodName],
        function(self, superFunc, ...)
            local started = ConstructionBrushExtension.beginCredit(self)
            local a, b = superFunc(self, ...)
            if started then
                ConstructionBrushExtension.endCredit()
            end
            return a, b
        end
    )
end

ConstructionBrushExtension.wrapWithDepositCredit("verifyPlacement")
ConstructionBrushExtension.wrapWithDepositCredit("onButtonPrimary")

ConstructionBrushPlaceable.updatePlaceablePosition = Utils.overwrittenFunction(
    ConstructionBrushPlaceable.updatePlaceablePosition,
    function(self, superFunc)
        if self.placeable == nil or not ConstructionBrushExtension.appliesTo(self) then
            superFunc(self)
            return
        end

        local originalSetMessage = self.cursor.setMessage
        self.cursor.setMessage = function(cursor, _message)
            local price = g_currentMission.economyManager:getBuyPrice(self.storeItem)
            local months = ECConfig.getMonthsForPrice(price)
            local upfront = ECConfig.getDepositAmount(price) + (self:getDisplacementCost() or 0)
            local symbol = g_i18n:getCurrencySymbol(true)
            local amount = g_i18n:formatNumber(upfront, 0)
            local initial = g_i18n:getText("ec_brush_initial")
            local duration = g_i18n:getText("ec_brush_duration")
            local monthsText = string.format(g_i18n:getText("ec_brush_months"), months)
            local text = symbol .. amount .. " " .. initial .. " | " .. duration .. " " .. monthsText
            originalSetMessage(cursor, text)
        end

        local started = ConstructionBrushExtension.beginCredit(self)
        superFunc(self)
        if started then
            ConstructionBrushExtension.endCredit()
        end

        self.cursor.setMessage = originalSetMessage
    end
)
