--[[
    Entity State Management
    Tracks per-entity states (is in shock, is paralyzed, etc.)
    Syncs to server periodically via state bags.
]]

local EntityStates = {}

--- Set a state variable for an entity
---@param entity number Entity handle
---@param key string State variable name
---@param value any State value
function GSW.SetState(entity, key, value)
    local netId = NetworkGetNetworkIdFromEntity(entity)
    if not netId or netId == 0 then return end

    EntityStates[netId] = EntityStates[netId] or {}
    EntityStates[netId][key] = value
end

--- Get a state variable for an entity
---@param entity number Entity handle
---@param key string State variable name
---@param default? any Default value if not set
---@return any
function GSW.GetState(entity, key, default)
    local netId = NetworkGetNetworkIdFromEntity(entity)
    if not netId or netId == 0 then return default end

    EntityStates[netId] = EntityStates[netId] or {}

    local localVal = EntityStates[netId][key]
    if localVal ~= nil then return localVal end

    -- Check state bag
    local stateBag = Entity(entity).state.GSW
    if stateBag and stateBag[key] ~= nil then
        return stateBag[key]
    end

    return default
end

--- Increment a numeric state
---@param entity number
---@param key string
function GSW.IncrementState(entity, key)
    local current = GSW.GetState(entity, key, 0)
    GSW.SetState(entity, key, current + 1)
end

-- Sync states to server periodically
Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if GSW.TableCount(EntityStates) > 0 then
            TriggerServerEvent("GSW:SyncStates", EntityStates)
            EntityStates = {}
        end
    end
end)
