if not Config?.main?.debug then return end

local function drawText3D(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    local px, py, pz = table.unpack(GetGameplayCamCoords())

    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(true)
    SetTextEntry("STRING")
    SetTextCentre(true)
    AddTextComponentString(text)
    SetTextColour(255, 255, 255, 215)
    DrawText(_x, _y)

    local factor = (string.len(text)) / 370
    DrawRect(_x, _y + 0.0125, 0.015 + factor, 0.03, 0, 0, 0, 150)
end

local function displayDataAboveEntity(entity, data)
    local entityCoords = GetEntityCoords(entity)
    local x, y, z = table.unpack(entityCoords)
    z = z + 1.2 -- Adjust this value to position the text above the entity's head

    for i, v in ipairs(data) do
        drawText3D(x, y, z + (i * 0.15), v)
    end
end

Citizen.CreateThread(function()
    for _, entity in pairs(Utils.GetPlayerOwnedPeds()) do
        displayDataAboveEntity(entity, CEntity.Get(entity))
    end
end)
