--[[
    NOTIFICATIONS

    Added by Request of James C.
]]
local qbo = nil
if Config.Framework then
    qbo = exports['qb-core']:GetCoreObject()
end

function CF_NOTIFY(NOTIFYMSG)
    if Config.Framework then
        qbo.Functions.Notify(NOTIFYMSG)
    else
        exports["CR-Common"]:crSNotify(NOTIFYMSG); -- Default
    end
end