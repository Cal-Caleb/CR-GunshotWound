--[[
    Server Blood Trails
    Receives blood decal positions from clients and broadcasts them to
    all nearby players so everyone sees the same blood trails.
]]

local BloodDecalHistory = {}  -- Recent decals for late-joining players
local MAX_HISTORY = 500

RegisterNetEvent("GSW:BloodDecal")
AddEventHandler("GSW:BloodDecal", function(x, y, z)
    local src = source
    if type(x) ~= "number" or type(y) ~= "number" or type(z) ~= "number" then return end

    -- Broadcast to all other players
    TriggerClientEvent("GSW:SpawnBloodDecal", -1, x, y, z)

    -- Store in history
    BloodDecalHistory[#BloodDecalHistory + 1] = {
        x = x, y = y, z = z,
        time = os.time(),
    }

    -- Trim history
    while #BloodDecalHistory > MAX_HISTORY do
        table.remove(BloodDecalHistory, 1)
    end
end)

-- Send recent blood decals to newly spawned players
RegisterNetEvent("GSW:RequestBloodDecals")
AddEventHandler("GSW:RequestBloodDecals", function()
    local src = source
    local removalTimeSec = ((Config and Config.BloodTrails and Config.BloodTrails.removal_time) or 1800000) / 1000
    local now = os.time()

    for _, decal in ipairs(BloodDecalHistory) do
        if now - decal.time < removalTimeSec then
            TriggerClientEvent("GSW:SpawnBloodDecal", src, decal.x, decal.y, decal.z)
        end
    end
end)

-- Periodic cleanup of expired decals
Citizen.CreateThread(function()
    while true do
        Wait(60000)  -- Every minute

        local removalTimeSec = ((Config and Config.BloodTrails and Config.BloodTrails.removal_time) or 1800000) / 1000
        local now = os.time()
        local i = 1

        while i <= #BloodDecalHistory do
            if now - BloodDecalHistory[i].time > removalTimeSec then
                table.remove(BloodDecalHistory, i)
            else
                i = i + 1
            end
        end
    end
end)
