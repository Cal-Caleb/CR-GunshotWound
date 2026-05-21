--[[
    Blood Trail System (Client)
    Renders blood decal puddles on the ground for bleeding entities.
    Decals are synced across all clients via the server.
]]

local BloodDecals = {}  -- { x, y, z, scale, time }
local DecalTypes = { 1084, 1085, 1086, 1087 }  -- Blood puddle decal IDs

--- Receive blood decal from server
RegisterNetEvent("GSW:SpawnBloodDecal")
AddEventHandler("GSW:SpawnBloodDecal", function(x, y, z)
    if not Config.BloodTrails or not Config.BloodTrails.enabled then return end

    local scaleMin = Config.BloodTrails.decal_scale_min or 0.25
    local scaleMax = Config.BloodTrails.decal_scale_max or 0.75
    local scale = scaleMin + math.random() * (scaleMax - scaleMin)

    BloodDecals[#BloodDecals + 1] = {
        x = x,
        y = y,
        z = z,
        scale = scale,
        time = GetGameTimer(),
        decalType = DecalTypes[math.random(1, #DecalTypes)],
    }

    -- Place the actual decal
    local groundZ = z
    local found, groundResult = GetGroundZFor_3dCoord(x, y, z + 1.0, false)
    if found then groundZ = groundResult end

    AddDecal(
        BloodDecals[#BloodDecals].decalType,
        x, y, groundZ,
        0.0, 0.0, -1.0,  -- Normal direction (pointing down)
        1.0, 0.0, 0.0,   -- Forward direction
        scale, scale,
        0.5, 0.0, 0.0,   -- RGB (dark red)
        1.0,              -- Opacity
        -1.0,             -- Timeout (-1 = permanent until cleanup)
        false, false, false
    )
end)

-- Periodic cleanup of old decals
Citizen.CreateThread(function()
    while true do
        Wait(30000)  -- Check every 30 seconds

        if not Config.BloodTrails or not Config.BloodTrails.enabled then goto continue end

        local removalTime = Config.BloodTrails.removal_time or 1800000
        local now = GetGameTimer()
        local i = 1

        while i <= #BloodDecals do
            if now - BloodDecals[i].time > removalTime then
                table.remove(BloodDecals, i)
            else
                i = i + 1
            end
        end

        -- If too many decals, remove oldest
        while #BloodDecals > 200 do
            table.remove(BloodDecals, 1)
        end

        ::continue::
    end
end)
