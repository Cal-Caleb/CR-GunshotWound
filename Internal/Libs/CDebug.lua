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
                local effects = GetEntityEffects(entity)

                if DoesEntityExist(entity) and IsEntityOnScreen(entity) then
                    local entityCoords = GetEntityCoords(entity)

                    if #(GetEntityCoords(PlayerPedId()) - entityCoords) < 25.0 then
                        drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + 1.0, entity)

                        if effects ~= nil then
                            local offset = 0.9

                            for effectName, effectDatas in pairs(effects) do
                                for effectId, effectData in pairs(effectDatas) do
                                    local timeLeft = ((GetGameTimer() - effectData.endTime) * -1) / 1000
                                    drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                                        effectId .. " > " .. effectName .. " > " .. timeLeft .. "secs")

                                    offset -= 0.1
                                end
                            end
                        end
                    end
                end
            end
        else
            Wait(1000)
        end
    end
end)

_DEBUG_OPTIONS["effects_debug"] = function()
    debug_TogEffectsOverlay()
end

-- DEBUG OVERLAY (BLEEDS)
local bleedsDebug = false
local function debug_TogBleedsOverlay()
    bleedsDebug = not bleedsDebug
end

Citizen.CreateThread(function()
    while true do
        if bleedsDebug then
            Wait(0)

            for _, entity in pairs(GetGamePool("CPed")) do
                local bleeds = GetBleedDataForEntity(entity)

                if DoesEntityExist(entity) and IsEntityOnScreen(entity) then
                    local entityCoords = GetEntityCoords(entity)

                    if #(GetEntityCoords(PlayerPedId()) - entityCoords) < 25.0 then
                        if bleeds ~= nil then
                            local offset = 0.9

                            for name, data in pairs(bleeds) do
                                if type(data) == "table" then
                                    for name2, data2 in pairs(data) do
                                        if type(data2) == "table" then
                                            local str = ""

                                            for name3, data3 in pairs(data2) do
                                                str = str .. " | " .. name3 .. " = " .. data3 .. " | "
                                            end

                                            drawText3D(entityCoords[1] + 1.0, entityCoords[2], entityCoords[3] + offset,
                                                name2 .. " > " .. tostring(data2))
                                        else
                                            drawText3D(entityCoords[1] + 1.0, entityCoords[2], entityCoords[3] + offset,
                                                name2 .. " > " .. tostring(data2))
                                        end

                                        offset -= 0.1
                                    end
                                else
                                    drawText3D(entityCoords[1] + 1.0, entityCoords[2], entityCoords[3] + offset,
                                        name .. " > " .. tostring(data))
                                end

                                offset -= 0.1
                            end
                        end
                    end
                end
            end
        else
            Wait(1000)
        end
    end
end)

_DEBUG_OPTIONS["bleeds_debug"] = function()
    debug_TogBleedsOverlay()
end

_DEBUG_OPTIONS["overlay_debug"] = function()
    debug_TogEffectsOverlay()
    debug_TogBleedsOverlay()
end
