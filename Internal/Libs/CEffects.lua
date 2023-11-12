local EFFECT_REGISTRY = {}
local EFFECT_ENTITIES = {}

---Register a effect
---@param effectName string
---@param durationFunct function
---@param configTable table
---@param onStartFunct function | nil
---@param perFrameFunct function
---@param endConditionsFunct function
---@param effectFlags table | nil
function RegisterEffect(effectName, durationFunct, configTable, validationFunct, onStartFunct, perFrameFunct,
                        endConditionsFunct, effectFlags)
    -- Duplication check
    if EFFECT_REGISTRY[effectName] ~= nil then
        error("Attempt to register duplicate effect: " .. effectName)
    end

    -- Configuration File Check
    if configTable == nil then
        error("No configuration table for effect: " .. effectName)
    end

    -- Validation Check
    local validationFunctReturn = validationFunct()
    if validationFunctReturn ~= true then
        error(validationFunctReturn)
    end

    -- Push to the Registry
    EFFECT_REGISTRY[effectName] = {
        GetDuration = durationFunct,
        OnStart = onStartFunct,
        PerFrame = perFrameFunct,
        EndCond = endConditionsFunct,
        Flags = effectFlags | CFlagsObject()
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
    if EFFECT_ENTITIES[entityToEffect][effectName] ~= nil and effectData.Flags:isSet(1) then
        EFFECT_ENTITIES[entityToEffect][effectName].endTime += (effectData.GetDuration(hitData) or 30000)

        NLog("Triggered Effect: " ..
            tostring(effectName) ..
            " on Entity: " ..
            tostring(entityToEffect) ..
            " by adding " .. tostring(EFFECT_ENTITIES[entityToEffect][effectName].endTime) .. "secs to the current effect time")
    else
        EFFECT_ENTITIES[entityToEffect][effectName][#EFFECT_ENTITIES[entityToEffect][effectName] + 1] = {
            endTime = GetGameTimer() + (effectData.GetDuration(hitData) or 30000),
            hitData = hitData,
        }

        -- Call OnStart
        EFFECT_REGISTRY[effectName].OnStart(entityToEffect, hitData)

        -- Log
        NLog("Triggered Effect: " ..
            tostring(effectName) ..
            " on Entity: " ..
            tostring(entityToEffect) ..
            " until " .. tostring(EFFECT_ENTITIES[entityToEffect][effectName].endTime) .. "secs")
    end
end

function GetEntityEffects(entity)
    return EFFECT_ENTITIES[entity]
end

Citizen.CreateThread(function()
    while true do
        Wait(0)

        for entity, effects in pairs(EFFECT_ENTITIES) do
            for effectName, effectDatas in pairs(effects) do
                for effectId, effectData in pairs(effectDatas) do
                    if GetGameTimer() >= effectData.endTime or EFFECT_REGISTRY[effectName].EndCond(entity, effectData.hitData) == true then
                        effectDatas[effectId] = nil
                    else
                        EFFECT_REGISTRY[effectName].PerFrame(entity, effectData.hitData)
                    end
                end
            end
        end
    end
end)
