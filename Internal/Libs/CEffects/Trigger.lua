local activeEffects = {
    ---@type number
    nextId = 0,

    ---@type table
    data = {}
}

---------------------------------------------------------------------------
---------------------------------------------------------------------------

setmetatable(activeEffects.data, {
    __newindex = function(t, k, v)
        -- Increment nextId forward
        activeEffects.nextId = activeEffects.nextId + 1

        -- Update table with the Id
        v.id = activeEffects.nextId

        -- Set the data
        rawset(t, activeEffects.nextId, v)
    end
})

---------------------------------------------------------------------------
---------------------------------------------------------------------------

---Trigger an effect
---@param effectName string
---@param entityToEffect number
---@param hitData table
function TriggerEffect(effectName, entityToEffect, hitData)
    -- Lower effectName
    effectName = effectName:lower()

    -- Get registeredEffects
    local registeredEffects = GetRegisteredEffects()

    -- Verify the effect is registered, and exists.
    if registeredEffects[effectName] == nil then
        error("Attempting to trigger a effect that is not registered: " .. effectName)
    end

    -- Get Effect Data
    local effectData = registeredEffects[effectName]

    -- Try start conditions
    if not effectData.functions.startConditions(hitData) then
        return
    else
        CLog("blue", "Triggering Effect: " .. effectName .. " for entity: " .. entityToEffect)
    end

    -- Generate the active data
    local newEffectData = {
        ---@type string
        name = effectData.name,

        ---@type number
        entity = entityToEffect,

        ---@type function
        endConditions = effectData.functions.endConditions,
        onStart = effectData.functions.onStart,
        perFrame = effectData.functions.perFrame,
        onEnd = effectData.functions.onEnd,
        getDuration = effectData.functions.getDuration,

        ---@type table
        flagsSet = GetEffectFlagsSet(effectData.flags, effectName),
        storage = effectData.storage or {},
        dataFromHit = hitData
    }

    -- Handle the flags
    CLog("yellow", "Checking effect flags")
    -- Add Duration Flag
    if newEffectData.flagsSet.addDuration then
        local activeEffectId = GetActiveEffectIdByEntity(newEffectData.name, entityToEffect)

        if activeEffectId then
            local activeEffectData = activeEffects.data[activeEffectId]

            -- Check that duration has been set by the effect
            if activeEffectData.storage.endTime == nil then
                error("Effect: " ..
                    effectData.name .. " has 'addDuration' flag set, but does not have 'endTime' in storage.")
            end

            -- Check that the get duration function was set
            if activeEffectData.getDuration == nil then
                error("Effect: " .. effectData.name .. " has 'addDuration' flag, but no 'getDuration' function set.")
            end

            -- Update endTime
            activeEffects.data[activeEffectId].storage.endTime = activeEffectData.storage.endTime
                + effectData.getDuration(effectData.dataFromHit)

            -- Log
            CLog("yellow", "Effect: " .. effectData.name .. " has 'addDuration' flag, which was successful.")

            -- Early return
            return
        else
            CLog("yellow", "Effect: " ..
                effectData.name ..
                " has 'addDuration' flag, but no other " .. effectData.name .. ' effect was found on entity.')
        end
    end

    -- One-time activation
    if newEffectData.flagsSet.onlyCallOnce then
        -- Call the functions
        if newEffectData.onStart then
            newEffectData.onStart(newEffectData)
        end

        newEffectData.perFrame(newEffectData)

        if newEffectData.onEnd then
            newEffectData.onEnd(newEffectData)
        end

        -- Log
        CLog("yellow", "Effect: " .. effectData.name .. " has been called once, and terminated.")

        -- Early return
        return
    end

    -- Custom Merger
    if newEffectData.flagsSet.customCombine then
        local activeEffectId = GetActiveEffectIdByEntity(newEffectData.name, entityToEffect)

        if activeEffectId then
            if not newEffectData.storage.customCombiner or type(newEffectData.storage.customCombiner) ~= "function" then
                error("Flag 'customCombiner' set, but 'customCombiner' function is not in storage.")
            end

            local activeEffectData = activeEffects.data[activeEffectId]

            -- Call the Custom Combiner
            activeEffectData.storage.customCombiner(activeEffectData, newEffectData)

            -- Log
            CLog("yellow", "Effect: " .. effectData.name .. " has been called, and handed to a custom combiner.")

            -- Early return
            return
        end
    end

    -- Get effect id and Set the new effects data
    activeEffects.data[activeEffects.nextId] = newEffectData

    -- Call OnStart
    newEffectData.onStart(newEffectData)

    -- Log
    CLog("blue", "Triggered effect: " .. effectName .. ". ID: " .. activeEffects.nextId - 1)
end

---Get active effects
---@return table<number, table>
function GetActiveEffects()
    return activeEffects.data
end
