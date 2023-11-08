local EFFECT_REGISTRY = {}
local EFFECT_ENTITIES = {}

---Post an error starting with "Attempt to Register an Effect"
---@param errorMsg string
local function atrError(errorMsg)
    error("Attempt to register an effect " .. errorMsg)
end

---Post an error starting with "Attempt to Register an Effect without a"
---@param errorMsg string
local function atrwError(errorMsg)
    atrError("without a " .. errorMsg)
end

---Validation of the RegisterEffect function Paramters
---@param effectName string
---@param durationFunct function
---@param validationFunct function
---@param perFrameFunct function
---@param endConditionsFunct function
---@return boolean
local function registerEffect_ParamValidation(effectName, durationFunct, validationFunct, onStartFunct, perFrameFunct,
                                              endConditionsFunct)
    -- Base Nil Validation
    if effectName == nil then
        atrwError("name.")
        return false
    end

    if durationFunct == nil then
        atrwError("duration function.")
        return false
    end

    if validationFunct == nil then
        atrwError("validation function.")
        return false
    end

    if onStartFunct == nil then
        atrwError("on-start function.")
        return false
    end

    if perFrameFunct == nil then
        atrwError("per-frame function.")
        return false
    end

    if endConditionsFunct == nil then
        atrwError("end-conditions function.")
        return false
    end

    -- Type Validation
    if type(effectName) ~= "string" then
        atrwError("name.")
        return false
    end

    if type(durationFunct) ~= "function" then
        atrwError("duration function.")
        return false
    end

    if type(validationFunct) ~= "function" then
        atrwError("validation function.")
        return false
    end

    if type(onStartFunct) ~= "function" then
        atrwError("per-frame function.")
        return false
    end

    if type(perFrameFunct) ~= "function" then
        atrwError("per-frame function.")
        return false
    end

    if type(endConditionsFunct) ~= "function" then
        atrwError("end-conditions function.")
        return false
    end

    return true
end

---Register a effect
---@param effectName string
---@param durationFunct function
---@param validationFunct function
---@param perFrameFunct function
---@param endConditionsFunct function
function RegisterEffect(effectName, durationFunct, validationFunct, onStartFunct, perFrameFunct, endConditionsFunct)
    -- Validate all Paramters
    local paramtersValidated = registerEffect_ParamValidation(effectName, durationFunct, validationFunct,
        onStartFunct, perFrameFunct,
        endConditionsFunct)
    if not paramtersValidated then return end

    -- Duplication check
    if EFFECT_REGISTRY[effectName] ~= nil then
        atrError("that already exists.")
        return
    end

    -- Validation Check
    local validationFunctReturn = validationFunct()
    if validationFunctReturn ~= true then
        error(validationFunctReturn)
        return
    end

    -- Push to the Registry
    EFFECT_REGISTRY[effectName] = {
        DurationFunction = durationFunct,
        OnStartFunction = onStartFunct,
        PerFrameFunction = perFrameFunct,
        EndConditionsFunction = endConditionsFunct
    }

    NLog("Successfully registered effect: " .. effectName)
end

---Trigger a effect
---@param effectName any
---@param entityToEffect any
function TriggerEffect(effectName, entityToEffect, hitData)
    -- Registered Validation
    if EFFECT_REGISTRY[effectName] == nil then
        error("Attempting to trigger a effect that is not registered: " .. effectName)
        return
    end

    -- Defaulting Table
    EFFECT_ENTITIES[entityToEffect] = EFFECT_ENTITIES[entityToEffect] or {}

    -- Get Effect Data
    local effectData = EFFECT_REGISTRY[effectName]

    -- Push to the Entities
    EFFECT_ENTITIES[entityToEffect][effectName] = EFFECT_ENTITIES[entityToEffect][effectName] or {}
    EFFECT_ENTITIES[entityToEffect][effectName][#EFFECT_ENTITIES[entityToEffect][effectName] + 1] = {
        endTime = GetGameTimer() + (effectData.DurationFunction(hitData) or 30000),
        hitData = hitData,
    }
    EFFECT_REGISTRY[effectName].OnStartFunction(entityToEffect, hitData)

    -- Log
    NLog("Triggered Effect: " ..
        tostring(effectName) ..
        " on Entity: " ..
        tostring(entityToEffect) ..
        " until " .. tostring(EFFECT_ENTITIES[entityToEffect][effectName].endTime) .. "secs")
end

function GetEntityEffects(entity)
    return EFFECT_ENTITIES[entity]
end

Citizen.CreateThread(function()
    while true do
        Wait(0)

        if #EFFECT_ENTITIES > 0 then
            for entity, effects in pairs(EFFECT_ENTITIES) do
                if #effects > 0 then
                    for effectName, effectDatas in pairs(effects) do
                        if #effectDatas > 0 then
                            for effectId, effectData in pairs(effectDatas) do
                                if GetGameTimer() >= effectData.endTime or EFFECT_REGISTRY[effectName].EndConditionsFunction(entity, effectData.hitData) == true then
                                    effectDatas[effectId] = nil
                                else
                                    EFFECT_REGISTRY[effectName].PerFrameFunction(entity, effectData.hitData)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end)
