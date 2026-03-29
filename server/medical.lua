--[[
    Server Medical
    Handles server-side medical actions: item consumption, treatment
    logging, and framework inventory integration.
]]

-- =========================================================================
-- ITEM CONSUMPTION
-- =========================================================================
-- Client requests item removal after successful treatment application.

RegisterNetEvent("GSW:ConsumeItem")
AddEventHandler("GSW:ConsumeItem", function(itemName)
    local src = source
    if type(itemName) ~= "string" or itemName == "" then return end

    -- Sanitize item name
    itemName = itemName:gsub("[^%w_%-]", "")

    local framework = GSW.GetFramework()

    -- Try ox_inventory first
    local ok = pcall(function()
        exports.ox_inventory:RemoveItem(src, itemName, 1)
    end)
    if ok then return end

    -- Try QBCore
    if framework and framework.Functions then
        ok = pcall(function()
            local Player = framework.Functions.GetPlayer(src)
            if Player then
                Player.Functions.RemoveItem(itemName, 1)
                TriggerClientEvent('inventory:client:ItemBox', src, QBShared.Items[itemName], "remove")
            end
        end)
        if ok then return end
    end

    -- Try ESX
    if framework and framework.GetPlayerFromId then
        ok = pcall(function()
            local xPlayer = framework.GetPlayerFromId(src)
            if xPlayer then
                xPlayer.removeInventoryItem(itemName, 1)
            end
        end)
        if ok then return end
    end

    -- Fallback: log warning
    if Config and Config.System and Config.System.debug_mode then
        print(string.format("^3[GSW] Warning: Could not remove item '%s' from player %d (no framework)^0", itemName, src))
    end
end)

-- =========================================================================
-- TREATMENT LOGGING (Optional)
-- =========================================================================
-- Logs treatments for server analytics if enabled.

RegisterNetEvent("GSW:LogTreatment")
AddEventHandler("GSW:LogTreatment", function(treatmentKey, targetNetId, success)
    local src = source
    if not Config or not Config.Analytics or not Config.Analytics.enabled then return end

    -- Minimal server-side logging
    print(string.format("[GSW] Player %d applied %s to entity %d (%s)",
        src, tostring(treatmentKey), tonumber(targetNetId) or 0,
        success and "success" or "failed"))
end)

-- =========================================================================
-- ADMIN COMMANDS
-- =========================================================================

-- /gswheal [playerId] - Server-side heal command for admins
RegisterCommand("gswheal", function(src, args)
    -- Only console or admins
    if src ~= 0 then
        local framework = GSW.GetFramework()
        -- Basic permission check (customize per framework)
        if framework and framework.Functions and framework.Functions.GetPlayer then
            -- QBCore admin check
            local ok, isAdmin = pcall(function()
                return IsPlayerAceAllowed(src, "command.gswheal")
            end)
            if not ok or not isAdmin then
                TriggerClientEvent("chat:addMessage", src, { args = { "^1GSW", "No permission" } })
                return
            end
        end
    end

    local targetId = tonumber(args[1])
    if not targetId then
        if src == 0 then
            print("[GSW] Usage: gswheal [playerId]")
        else
            TriggerClientEvent("chat:addMessage", src, { args = { "^3GSW", "Usage: /gswheal [playerId]" } })
        end
        return
    end

    TriggerClientEvent("GSW:AdminHeal", targetId)

    local msg = string.format("Healed player %d", targetId)
    if src == 0 then
        print("[GSW] " .. msg)
    else
        TriggerClientEvent("chat:addMessage", src, { args = { "^2GSW", msg } })
    end
end, true)  -- restricted = true (requires ACE permission)

-- Client handler for admin heal
RegisterNetEvent("GSW:AdminHeal")
-- This event is handled client-side; here we just register it for the manifest
