DemolitionPromptExtension = {}

-- The sell confirmation is built in three places (destruct brush, placeable info dialog, map
-- frame). The latter two are GUI callbacks bound before mods load, so instead of hooking them
-- we rewrite the confirmation in YesNoDialog.show, which is looked up at call time.
DemolitionPromptExtension.brushPlaceable = nil

function DemolitionPromptExtension.getSellConfirmationText(placeable)
    local price, forFullPrice = placeable:getSellPrice()
    local text = string.format(g_i18n:getText("ui_constructionSellConfirmation"),
        placeable:getName(), g_i18n:formatMoney(price, 0, true, true))
    return text, forFullPrice
end

-- Returns the placeable being sold, whether `text` is the plain sell confirmation (as opposed
-- to a warning such as animals being lost), and whether this is an undo (full price refund).
function DemolitionPromptExtension.findSellTarget(text)
    local brushPlaceable = DemolitionPromptExtension.brushPlaceable
    if brushPlaceable ~= nil and not brushPlaceable.isDeleted then
        local standardText, forFullPrice = DemolitionPromptExtension.getSellConfirmationText(brushPlaceable)
        return brushPlaceable, text == standardText, forFullPrice
    end

    if type(text) ~= "string" then
        return nil
    end

    local farmId = g_currentMission:getFarmId()
    for _, placeable in ipairs(g_currentMission.placeableSystem.placeables) do
        if placeable:getOwnerFarmId() == farmId and not placeable.isDeleted then
            local standardText, forFullPrice = DemolitionPromptExtension.getSellConfirmationText(placeable)
            if standardText == text then
                return placeable, true, forFullPrice
            end
        end
    end
    return nil
end

function DemolitionPromptExtension.getDemolitionText(plan)
    return string.format(g_i18n:getText("ec_demolitionConfirm"),
        g_i18n:formatMoney(plan.cost, 0, true, true),
        ECDemolition.formatDuration(plan.months),
        g_i18n:formatMoney(plan.salvageValue, 0, true, true))
end

local originalYesNoShow = YesNoDialog.show
YesNoDialog.show = function(callback, target, text, ...)
    if ECSettings.getValue('demolitionEnabled') then
        local placeable, isStandardText, forFullPrice = DemolitionPromptExtension.findSellTarget(text)
        local plan = (placeable ~= nil and not forFullPrice) and ECDemolition.getPlan(placeable) or nil
        if plan ~= nil then
            if g_currentMission:getMoney() < plan.cost then
                InfoDialog.show(string.format(g_i18n:getText("ec_demolitionNotEnoughMoney"),
                    g_i18n:formatMoney(plan.cost, 0, true, true)), nil, nil, DialogElement.TYPE_WARNING)
                return
            end

            local header = string.format(g_i18n:getText("ec_demolitionConfirmTitle"), placeable:getName())
            local demolitionText = header .. "\n\n" .. DemolitionPromptExtension.getDemolitionText(plan)
            if not isStandardText then
                demolitionText = text .. "\n\n" .. demolitionText
            end
            text = demolitionText
        end
    end

    return originalYesNoShow(callback, target, text, ...)
end

ConstructionBrushDestruct.onButtonPrimary = Utils.overwrittenFunction(
    ConstructionBrushDestruct.onButtonPrimary,
    function(self, superFunc, isDown, isDrag, isUp)
        if isDown and ECSettings.getValue('demolitionEnabled') then
            DemolitionPromptExtension.brushPlaceable = self.cursor:getHitPlaceable()
        end
        superFunc(self, isDown, isDrag, isUp)
        DemolitionPromptExtension.brushPlaceable = nil
    end
)
