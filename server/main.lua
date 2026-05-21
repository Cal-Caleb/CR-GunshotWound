--[[
    Server Main
    Handles state synchronization, entity persistence, and server-side
    coordination for the GSW system.
]]

GSW = GSW or {}

-- =========================================================================
-- STATE SYNCHRONIZATION
-- =========================================================================
-- Clients send entity states periodically; server applies them to state bags
-- so all clients can read wound/vitals states for any entity.

RegisterNetEvent("GSW:SyncStates")
AddEventHandler("GSW:SyncStates", function(entityStates)
    local src = source
    if type(entityStates) ~= "table" then return end

    for netId, states in pairs(entityStates) do
        local entity = NetworkGetEntityFromNetworkId(tonumber(netId) or 0)
        if entity and entity ~= 0 and DoesEntityExist(entity) then
            local stateBag = Entity(entity).state
            stateBag:set("GSW", states, true)  -- Replicated to all clients
        end
    end
end)

-- =========================================================================
-- ENTITY PERSISTENCE
-- =========================================================================
-- When a client marks an NPC as persistent (injured), the server ensures
-- the network ID stays active across all machines.

RegisterNetEvent("GSW:EntityPersistent")
AddEventHandler("GSW:EntityPersistent", function(netId)
    if type(netId) ~= "number" or netId == 0 then return end

    local entity = NetworkGetEntityFromNetworkId(netId)
    if entity and entity ~= 0 and DoesEntityExist(entity) then
        -- Ensure entity stays networked
        SetEntityDistanceCullingRadius(entity, 500.0)
    end
end)

-- =========================================================================
-- FRAMEWORK INTEGRATION
-- =========================================================================
local FrameworkCore = nil

Citizen.CreateThread(function()
    Wait(2000)

    local fwCfg = Config and Config.Framework or {}
    if not fwCfg.enabled then
        print("^2[GSW Server] Running in standalone mode^0")
        return
    end

    local resourceName = fwCfg.resource_name
    local exportName = fwCfg.core_export

    if not resourceName or not exportName then
        print("^3[GSW Server] Warning: Framework config incomplete^0")
        return
    end

    local ok, core = pcall(function()
        return exports[resourceName][exportName]()
    end)

    if ok and core then
        FrameworkCore = core
        print("^2[GSW Server] Framework connected: " .. resourceName .. "^0")
    else
        print("^3[GSW Server] Warning: Could not connect to " .. resourceName .. "^0")
    end
end)

--- Get framework core (for other server scripts)
---@return table|nil
function GSW.GetFramework()
    return FrameworkCore
end

-- =========================================================================
-- PLAYER EVENTS
-- =========================================================================

-- Notify when resource starts
AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        print("^2[GSW] Gunshot Wound System v11.0.0 loaded^0")
    end
end)

-- Log player connections for debug
if Config and Config.System and Config.System.debug_mode then
    AddEventHandler('playerConnecting', function(name)
        print(string.format("^3[GSW] Player connecting: %s^0", name))
    end)
end
