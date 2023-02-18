local configRemovalTime = Config.BloodTrails.removal_time
local advancedBloodTrails = Config.System.Performance.UseAdvancedBloodTrails
local TAwaitingDecals = {}
local TDecalAreas = {}

local CRadius = {}
local CAngle = {}
local CNils = {}

local formatCoord = function(coord)
    return string.format("%.1f", coord)
end

local formatCoords = function(coords)
    return formatCoord(coords.x) .. formatCoord(coords.y) .. formatCoord(coords.z)
end

local function GetAvailableCoords(baseCoords)
    local coordsStr = formatCoords(baseCoords)

    local isCoordsTaken = function(coords, otherCoords, removalTime)
        local distance = #(coords - otherCoords)

        if GetGameTimer() > removalTime then
            CRadius[coordsStr] = nil
            CAngle[coordsStr] = nil
            return false
        end

        return distance < 0.05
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

    --print("Cache\nRadius: " .. (CRadius[coordsStr] or "N/A") .. "\nAngle: " .. (CAngle[coordsStr] or "N/A"))

    -- Start expanding circle
    local radius = CRadius[coordsStr] or 0.1
    local maxRadius = 0.5
    local angle = CAngle[coordsStr] or 0.0
    local angleStep = 5.0
    local steps = 0

    while radius <= maxRadius do
        steps = steps + 1

        if steps % 50 == 0 then Wait(0) end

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
            CRadius[coordsStr] = radius
            CAngle[coordsStr] = angle
            return coords
        end

        angle = angle + angleStep

        -- Increase radius every full circle
        if angle >= 360.0 then
            angle = 0.0
            radius = radius + 0.1
        end
    end

    return nil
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

local maxThreads = 5
Citizen.CreateThread(function()
    while true do
        Wait(100)

        if #TAwaitingDecals > 0 then
            print("Starting Decal Draw, Queue Length: " .. #TAwaitingDecals)

            local decalCount = #TAwaitingDecals
            local decalsPerThread = math.ceil(decalCount / maxThreads)

            print("Assigned " .. decalsPerThread .. " per thread.")

            for i = 1, maxThreads do
                Wait(0)
                local startIndex = (i - 1) * decalsPerThread + 1
                local endIndex = math.min(i * decalsPerThread, decalCount)

                if startIndex > endIndex then break end

                Citizen.CreateThread(CreateDecalThread(startIndex, endIndex))
            end

            print("Finished drawing decals")
        end
    end
end)

function CreateDecalThread(startIndex, endIndex)
    return function()
        for i = startIndex, endIndex do
            if i % 10 then Wait(0) end
            local v = TAwaitingDecals[i]

            if v ~= nil then
                local fmtCoords = formatCoords(v.coords)
                local coords = CNils[fmtCoords] or GetAvailableCoords(v.coords)

                if coords == nil then
                    CNils[fmtCoords] = v.coords
                    coords = v.coords
                end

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
                TAwaitingDecals[i] = nil
            end
        end
    end
end