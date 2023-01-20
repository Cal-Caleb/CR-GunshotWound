--[[
    NOTIFICATIONS

    Added by Request of James C.
]]
if Config.Framework then
    local qbo = exports['qb-core']:GetCoreObject()
end

function CF_NOTIFY(NOTIFYMSG)
    if Config.Framework then
        qbo.Functions.Notify(NOTIFYMSG)
    else
        exports["CR-Common"]:crSNotify(NOTIFYMSG); -- Default
    end
end