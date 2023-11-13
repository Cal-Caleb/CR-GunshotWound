GLOBAL_PLAYER_FLAG = true
local _DEBUG_OPTIONS = {}
local _LOGS = {}

function NLog(msg)
    _LOGS[#_LOGS + 1] = msg
end

local function debug_help()
    print("Options:")
    for option, _ in pairs(_DEBUG_OPTIONS) do
        print("-> " .. option)
    end
end

RegisterCommand("gswdebug", function(_, args, _)
    if args[1] == nil or _DEBUG_OPTIONS[args[1]] == nil then
        debug_help()
        return
    end

    local funct = _DEBUG_OPTIONS[args[1]:lower()]
    funct(args[2], args[3])
end, false)

-- LOGS
_DEBUG_OPTIONS["nlogs"] = function()
    for _, log in pairs(_LOGS) do
        print(log)
    end
end

-- INV
_DEBUG_OPTIONS["offme"] = function()
    GLOBAL_PLAYER_FLAG = false
end

-- DEBUG OVERLAY (EFFECTS)
local effectsDebug = false
local function debug_TogEffectsOverlay()
    effectsDebug = not effectsDebug
end

local function drawText3D(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    local scale = 0.4

    if onScreen then
        SetTextScale(scale, scale)
        SetTextFont(4)
        SetTextProportional(true)
        SetTextColour(255, 255, 255, 255)
        SetTextDropshadow(0, 0, 0, 0, 255)
        SetTextEdge(2, 0, 0, 0, 150)
        SetTextDropShadow()
        SetTextOutline()
        SetTextEntry("STRING")
        SetTextCentre(true)
        AddTextComponentString(text)
        DrawText(_x, _y)
    end
end

Citizen.CreateThread(function()
    while true do
        if effectsDebug then
            Wait(0)

            for _, entity in pairs(GetGamePool("CPed")) do
                if DoesEntityExist(entity) and IsEntityOnScreen(entity) then
                    local entityCoords = GetEntityCoords(entity)

                    if #(GetEntityCoords(PlayerPedId()) - entityCoords) < 25.0 then
                        local bleeds = GetBleedDataForEntity(entity)
                        local effects = GetEntityEffects(entity)
                        local offset = 1.0

                        drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                            entity .. " (" .. GetEntityHealth(entity) - 100 .. ")")
                        offset -= 0.075

                        -- Debug out the effects data
                        if effects ~= nil then
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, "> EFFECTS:")
                            offset -= 0.075

                            for effectName, effectData in pairs(effects) do
                                local text = effectName

                                if effectData.endTime ~= nil then
                                    if effectData.endTime == -1 then
                                        text = text .. " - " .. "INF"
                                    else
                                        text = text .. " - " .. ((effectData.endTime - GetGameTimer()) / 1000) .. "s"
                                    end
                                end

                                drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, text)
                                offset -= 0.075
                            end
                        end

                        -- Debug out the bleedout data
                        if bleeds ~= nil then
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, "> BLEED DATA:")
                            offset -= 0.075

                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                                "Blood Amount: " .. bleeds.blood_levels)
                            offset -= 0.075
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                                "# Of Bleeds: " .. #bleeds.active_bleeds)
                            offset -= 0.075
                        end
                    end
                end
            end
        else
            Wait(1000)
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        if effectsDebug then
            Wait(0)

            local effectEntities = GetEffectEntities()
            local offset = 0.025

            SetTextFont(0)
            SetTextProportional(true)
            SetTextScale(0.35, 0.35)
            SetTextColour(255, 255, 255, 255)
            SetTextDropshadow(0, 0, 0, 0, 255)
            SetTextEdge(2, 0, 0, 0, 150)
            SetTextDropShadow()
            SetTextOutline()
            SetTextEntry("STRING")
            AddTextComponentString("Entities In Registry: " .. GetNITableCount(effectEntities))
            DrawText(0.1, 0.0)

            for entity, effects in pairs(effectEntities) do
                SetTextFont(0)
                SetTextProportional(true)
                SetTextScale(0.35, 0.35)
                SetTextColour(255, 255, 255, 255)
                SetTextDropshadow(0, 0, 0, 0, 255)
                SetTextEdge(2, 0, 0, 0, 150)
                SetTextDropShadow()
                SetTextOutline()
                SetTextEntry("STRING")
                AddTextComponentString("Entity (" .. entity .. ") # of Effects: " .. GetNITableCount(effects))
                DrawText(0.1, 0.0 + offset)

                offset += 0.025
            end
        else
            Wait(1000)
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        if effectsDebug then
            Wait(0)

            local offset = 0.025

            for i = 1, 30 do
                SetTextFont(0)
                SetTextProportional(true)
                SetTextScale(0.35, 0.35)
                SetTextColour(255, 255, 255, 255)
                SetTextDropshadow(0, 0, 0, 0, 255)
                SetTextEdge(2, 0, 0, 0, 150)
                SetTextDropShadow()
                SetTextOutline()
                SetTextEntry("STRING")
                AddTextComponentString(_LOGS[#_LOGS - i] or "")
                DrawText(0.2, -0.025 + offset)

                offset = offset + 0.025
            end
        else
            Wait(1000)
        end
    end
end)

_DEBUG_OPTIONS["debug_overlay"] = function()
    debug_TogEffectsOverlay()
end
