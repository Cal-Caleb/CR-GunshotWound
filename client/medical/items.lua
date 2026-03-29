--[[
    Medical Items Integration
    Bridges the treatment system with the server's inventory framework.
    Supports two modes: "framework" (QBCore/ESX inventory items) and
    "standalone" (no items required, cooldown-based).
]]

local FrameworkCore = nil

--- Initialize framework connection
local function InitFramework()
    if not Config.Framework or not Config.Framework.enabled then return end

    local resourceName = Config.Framework.resource_name
    local exportName = Config.Framework.core_export

    if not resourceName or not exportName then return end

    -- Wait for framework to be available
    local attempts = 0
    while not GetResourceState(resourceName) == "started" and attempts < 20 do
        Wait(500)
        attempts = attempts + 1
    end

    local ok, core = pcall(exports[resourceName][exportName])
    if ok and core then
        FrameworkCore = core
        print("^2[GSW] Framework connected: " .. resourceName .. "^0")
    else
        print("^3[GSW] Warning: Could not connect to framework " .. resourceName .. "^0")
    end
end

--- Check if the local player has an inventory item
---@param itemName string
---@return boolean
function GSW.HasItem(itemName)
    if not itemName then return true end  -- No item required

    local itemMode = Config.Medical and Config.Medical.item_mode or "framework"

    if itemMode == "standalone" then
        return true  -- Standalone mode doesn't require items
    end

    if not FrameworkCore then
        -- Fallback: try ox_inventory export
        local ok, result = pcall(function()
            return exports.ox_inventory:Search('count', itemName) > 0
        end)
        if ok then return result end

        -- Fallback: try QBCore
        ok, result = pcall(function()
            local Player = FrameworkCore.Functions.GetPlayerData()
            for _, item in pairs(Player.items or {}) do
                if item.name == itemName and item.amount > 0 then
                    return true
                end
            end
            return false
        end)
        if ok then return result end

        -- No framework connected, allow in standalone
        return true
    end

    -- QBCore style
    local ok, result = pcall(function()
        local Player = FrameworkCore.Functions.GetPlayerData()
        for _, item in pairs(Player.items or {}) do
            if item.name == itemName and item.amount > 0 then
                return true
            end
        end
        return false
    end)
    if ok then return result end

    return true  -- Fail open rather than blocking treatment
end

--- Consume an inventory item
---@param itemName string
function GSW.ConsumeItem(itemName)
    if not itemName then return end

    local itemMode = Config.Medical and Config.Medical.item_mode or "framework"
    if itemMode == "standalone" then return end

    -- Try server-side removal via event
    TriggerServerEvent("GSW:ConsumeItem", itemName)
end

-- Initialize on ready
GSW.OnReady(function()
    Citizen.CreateThread(function()
        Wait(2000)  -- Let framework load first
        InitFramework()
    end)
end)
