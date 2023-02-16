local configRemovalTime = Config.BloodTrails.removal_time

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
    local maxRadius = 20.0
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

local TAwaitingDecals = {}

RegisterNetEvent('CR-GunshotWound_BloodTrails_Call', function(table)
    TAwaitingDecals[#TAwaitingDecals+1] = table
end)

Citizen.CreateThread(function()
    while true do
        Wait(100)

        for index,tab in pairs(TAwaitingDecals) do
            for _,v in pairs(tab) do
                Wait(0)
                local coords = GetAvailableCoords(v.coords)
                local amount = v.amount
                local width = 0.1 + (amount / 100) -- Change this formula to adjust the size of the decal
                local height = 0.1 + (amount / 100) -- Change this formula to adjust the size of the decal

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
            end

            TAwaitingDecals[index] = nil
        end
    end
end)