local EFFECT_REGISTRY = {}
local EFFECT_ENTITIES = {}

---Register a effect
---@param effectName string
---@param durationFunct function
---@param configTable table
---@param onStartFunct function | nil
---@param perFrameFunct function
---@param onEndFunct function | nil
---@param endConditionsFunct function
---@param effectFlags table | nil
function RegisterEffect(effectName, durationFunct, configTable, validationFunct, onStartFunct, perFrameFunct, onEndFunct,
                        endConditionsFunct, effectFlags)
    -- Duplication check
    if EFFECT_REGISTRY[effectName] ~= nil then
        error("Attempt to register duplicate effect: " .. effectName)
    end

    -- Configuration File Check
    if configTable == nil then
        error("No configuration table for effect: " .. effectName)
    end
    if configTable.UNIVERSAL_OFF ~= nil and configTable.UNIVERSAL_OFF == true then
        return
    end

    -- Validation Check
    if validationFunct ~= nil then
        local validationFunctReturn = validationFunct()
        if validationFunctReturn ~= true then
            error(validationFunctReturn)
        end
    end

    -- Push to the Registry
    EFFECT_REGISTRY[effectName] = {
        GetDuration = durationFunct,
        OnStart = onStartFunct,
        PerFrame = perFrameFunct,
        OnEnd = onEndFunct,
        EndCond = endConditionsFunct,
        Flags = effectFlags or CFlags()
    }

    NLog("Successfully registered effect: " .. effectName)
end

---Trigger a effect
---@param effectName string
---@param entityToEffect number
---@param hitData table
function TriggerEffect(effectName, entityToEffect, hitData)
    -- Registered Validation
    if EFFECT_REGISTRY[effectName] == nil then
        error("Attempting to trigger a effect that is not registered: " .. effectName)
    end

    -- Defaulting Table
    EFFECT_ENTITIES[entityToEffect] = EFFECT_ENTITIES[entityToEffect] or {}

    -- Get Effect Data
    local effectData = EFFECT_REGISTRY[effectName]

    -- -- Push to the Entities
    -- Default effect data, for current effect, for current entity
    EFFECT_ENTITIES[entityToEffect][effectName] = EFFECT_ENTITIES[entityToEffect][effectName] or {}

    -- Set data for this effect onto the entity
    if EFFECT_ENTITIES[entityToEffect][effectName] ~= nil and effectData.Flags:isAnySet() then
        if effectData.Flags:isSet(1) then -- Flag 1, If already active than add to end time
            EFFECT_ENTITIES[entityToEffect][effectName].endTime += (effectData.GetDuration(hitData) or 30000)

            NLog("Triggered Effect: " ..
                tostring(effectName) ..
                " on Entity: " ..
                tostring(entityToEffect) ..
                " by adding " ..
                tostring(EFFECT_ENTITIES[entityToEffect][effectName].endTime) .. "secs to the current effect time")
            return
        elseif effectData.Flags:isSet(2) then -- Flag 2, If already active than cancel
            NLog("Unable to trigger effect: " .. effectName .. ". Flag 2 is set, and effect is already active.")
            return
        end
    end

    -- Push Data
    if effectData.GetDuration(hitData) == -1 then
        EFFECT_ENTITIES[entityToEffect][effectName] = {
            endTime = -1,
            hitData = hitData,
        }
    else
        EFFECT_ENTITIES[entityToEffect][effectName] = {
            endTime = GetGameTimer() + (effectData.GetDuration(hitData) or 30000),
            hitData = hitData,
        }
    end

    -- Call OnStart
    if EFFECT_ENTITIES[entityToEffect][effectName] ~= nil and effectData.OnStart ~= nil then
        effectData.OnStart(entityToEffect, hitData)
    end
end

function GetEntityEffects(entity)
    return EFFECT_ENTITIES[entity]
end

Citizen.CreateThread(function()
    while true do
        Wait(0)

        for entity, effects in pairs(EFFECT_ENTITIES) do
            for effectName, effectData in pairs(effects) do
                if effectData.endTime ~= -1 and GetGameTimer() >= effectData.endTime then
                    EFFECT_ENTITIES[entity][effectName] = nil
                    NLog("Terminated effect: " .. effectName .. " due to timeout")
                elseif EFFECT_REGISTRY[effectName].EndCond(entity, effectData.hitData) == true then
                    EFFECT_ENTITIES[entity][effectName] = nil
                    NLog("Terminated effect: " .. effectName .. " due to end conditions")
                else
                    EFFECT_REGISTRY[effectName].PerFrame(entity, effectData.hitData)

                    goto not_ending_effect
                end

                -- Effect is Ending, call onEnd if onEnd is registered
                if EFFECT_REGISTRY[effectName].OnEnd ~= nil then
                    EFFECT_REGISTRY[effectName].OnEnd(entity, effectData.hitData)
                end

                ::not_ending_effect::
            end
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        Wait(0)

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
        AddTextComponentString("Entities In Registry: " .. GetNITableCount(EFFECT_ENTITIES))
        DrawText(0.1, 0.0)

        for entity, effects in pairs(EFFECT_ENTITIES) do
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
    end
end)
