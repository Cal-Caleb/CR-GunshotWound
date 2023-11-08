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

-- EFFECTS
_DEBUG_OPTIONS["trigger_effect"] = function(effectName, entity)
    TriggerEffect(effectName:upper(), tonumber(entity or PlayerPedId()), nil)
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
                local bleedData = GetBleedDataForEntity(entity)
                local effects = GetEntityEffects(entity)

                if DoesEntityExist(entity) and IsEntityOnScreen(entity) then
                    local entityCoords = GetEntityCoords(entity)

                    if #(GetEntityCoords(PlayerPedId()) - entityCoords) < 25.0 then
                        local offset = 1.0
                        drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, entity)
                        offset -= 0.075

                        if effects ~= nil then
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, "> EFFECTS:")
                            offset -= 0.075

                            for effectName, _ in pairs(effects) do
                                drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, effectName)
                                offset -= 0.075
                            end
                        end

                        if bleedData ~= nil then
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, "> BLEED DATA:")
                            offset -= 0.075

                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                                "Blood Amount: " .. bleedData.blood_levels)
                            offset -= 0.075
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                                "# Of Bleeds: " .. #bleedData.active_bleeds)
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

_DEBUG_OPTIONS["debug_overlay"] = function()
    debug_TogEffectsOverlay()
end
