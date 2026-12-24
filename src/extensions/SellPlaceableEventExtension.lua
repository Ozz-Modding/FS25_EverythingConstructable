SellPlaceableEventExtension = {}

-- Server side of a sell request. Anything that isn't a regular sale of a qualifying building
-- (free removals, undoing a recent placement, permission/in-use failures) goes to the base game.
function SellPlaceableEventExtension.getDemolitionPlan(event, connection)
    local placeable = event.placeable
    if placeable == nil or event.forFree or event.forFullPrice then
        return nil
    end
    if not event.ignorePermissions and not g_currentMission:getHasPlayerPermission("sellPlaceable", connection) then
        return nil
    end
    if not placeable:canBeSold() then
        return nil
    end
    return ECDemolition.getPlan(placeable)
end

SellPlaceableEvent.run = Utils.overwrittenFunction(SellPlaceableEvent.run, function(self, superFunc, connection)
    if connection:getIsServer() then
        superFunc(self, connection)
        return
    end

    local plan = SellPlaceableEventExtension.getDemolitionPlan(self, connection)
    if plan == nil then
        superFunc(self, connection)
        return
    end

    local state = SellPlaceableEvent.STATE_FAILED
    if ECDemolition.start(self.placeable, plan) then
        state = SellPlaceableEvent.STATE_SUCCESS
    end

    -- No "sold" popup: the demolition started notification replaces it
    connection:sendEvent(SellPlaceableEvent.newServerToClient(state, 0, false))
end)
