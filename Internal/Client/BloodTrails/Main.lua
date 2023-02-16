local configRemovalTime = Config.BloodTrails.removal_time
local advancedBloodTrails = Config.System.Performance.UseAdvancedBloodTrails
local TAwaitingDecals = {}
local TDecalAreas = {}

local function GetAvailableCoords(baseCoords)
    local isCoordsTaken = function(coords, otherCoords, removalTime)
        local distance = #(coords - otherCoords)
        return distance < 0.05 or GetGameTimer() > removalTime
    end

    -- Check if baseCoords are taken first
    local isTaken = false
    for j = 1, #TDecalAreas do
        if isCoordsTaken(baseCoords, TDecalAreas[j].Coords, TDecalAreas[j].DespawnTime) then
            isTaken = true
            break
        end
    end

    if not isTaken then
        return baseCoords
    end

    -- Start expanding circle
    local radius = 0.1
    local maxRadius = 5.0
    local angle = 0.0
    local angleStep = 5.0

    while radius <= maxRadius do
        Wait(0)

        local xOffset = radius * math.sin(math.rad(angle))
        local yOffset = radius * math.cos(math.rad(angle))
        local coords = vector3(baseCoords.x + xOffset, baseCoords.y + yOffset, baseCoords.z)

        isTaken = false
        for j = 1, #TDecalAreas do
            if isCoordsTaken(coords, TDecalAreas[j].Coords, TDecalAreas[j].DespawnTime) then
                isTaken = true
                break
            end
        end

        if not isTaken then
            return coords
        end

        angle = angle + angleStep

        -- Increase radius every full circle
        if angle >= 360.0 then
            angle = 0.0
            radius = radius + 0.1
        end
    end

    return baseCoords
end

RegisterNetEvent('CR-GunshotWound_BloodTrails_Call', function(table)
    if advancedBloodTrails then
        for _,v in pairs(table) do
            Wait(0)
            TAwaitingDecals[#TAwaitingDecals+1] = v
        end
    else
        for _,v in pairs(table) do
            local coords = v.coords
            local amount = v.amount
            local width = 0.25 + (amount / 100) -- Change this formula to adjust the size of the decal
            local height = 0.25 + (amount / 100) -- Change this formula to adjust the size of the decal

            AddDecal(
                1110,
                coords[1], coords[2], coords[3], -- X,Y,Z
                0.0, 0.0, -1.0, -- UNKNOWN
                0.0, 1.0, 0.0, -- UNKNOWN
                width, height, -- WIDTH, HEIGHT
                0.3, 0.0, 0.0, 1.0, -- RGBA
                configRemovalTime, -- TIMEOUT
                0, 0, 0 -- UNKNOWN
            )
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        Wait(100)

        for index,v in pairs(TAwaitingDecals) do
            Wait(0)
            local coords = GetAvailableCoords(v.coords)
            local amount = v.amount
            local width = 0.25 + (amount / 100) -- Change this formula to adjust the size of the decal
            local height = 0.25 + (amount / 100) -- Change this formula to adjust the size of the decal

            AddDecal(
                1110,
                coords[1], coords[2], coords[3], -- X,Y,Z
                0.0, 0.0, -1.0, -- UNKNOWN
                0.0, 1.0, 0.0, -- UNKNOWN
                width, height, -- WIDTH, HEIGHT
                0.3, 0.0, 0.0, 1.0, -- RGBA
                configRemovalTime, -- TIMEOUT
                0, 0, 0 -- UNKNOWN
            )

            TDecalAreas[#TDecalAreas+1] = {
                Coords = coords,
                DespawnTime = GetGameTimer() + configRemovalTime
            }
            TAwaitingDecals[index] = nil

            --print(coords)
        end
    end
end)

--[[Citizen.CreateThread(function()
    while true do
        Wait(1000)
        print("Awaiting Decals Length: " .. #TAwaitingDecals)
    end
end)]]