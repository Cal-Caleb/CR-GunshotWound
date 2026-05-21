--[[
    Client Initialization
    Waits for the player ped to exist, then fires ready callbacks.
    All systems should use GSW.OnReady() to defer initialization.
]]

GSW = GSW or {}

local _isReady = false
local _readyCallbacks = {}

--- Register a callback to fire when the client is ready
---@param callback function
function GSW.OnReady(callback)
    if _isReady then
        callback()
    else
        _readyCallbacks[#_readyCallbacks + 1] = callback
    end
end

--- Check if the system is initialized
---@return boolean
function GSW.IsReady()
    return _isReady
end

-- Wait for player ped to exist
Citizen.CreateThread(function()
    while true do
        local ped = PlayerPedId()
        if ped and ped ~= 0 and DoesEntityExist(ped) then
            _isReady = true
            for _, cb in ipairs(_readyCallbacks) do
                cb()
            end
            _readyCallbacks = {}
            print("^2[GSW] Client initialized.^0")
            return
        end
        Wait(500)
    end
end)
