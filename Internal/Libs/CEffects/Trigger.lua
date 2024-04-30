local activeEffects = {
    ---@type number
    nextId = 0,

    ---@type table
    data = {}
}
local previouslyActiveEffects = {}
local oneTimeActivations = {}
local generatedNumbers = {}

---------------------------------------------------------------------------
---------------------------------------------------------------------------

local function generateRandomUniqueNumber()
    local number

    repeat
        number = math.random(1, 999999)
    until number ~= nil and generatedNumbers[number] == nil

    generatedNumbers[number] = true

    return number
end

local function shallowCopy(original)
    local copy = {}
    for key, value in pairs(original) do
        copy[key] = value
    end
    return copy
end

local function deepCopy(original)
    local function copyTable(originalTable)
        local copiedTable = {}
        for key, value in pairs(originalTable) do
            if type(value) == "table" then
                copiedTable[key] = copyTable(value)
            else
                copiedTable[key] = value
            end
        end
        return copiedTable
    end

    return copyTable(original)
end

---------------------------------------------------------------------------
---------------------------------------------------------------------------

setmetatable(activeEffects.data, {
    __newindex = function(t, k, v)
        local storageUID = generateRandomUniqueNumber()

        -- Increment nextId forward
        activeEffects.nextId = activeEffects.nextId + 1

        -- Update table with the Id
        v.id = activeEffects.nextId
        v.storageUID = storageUID

        -- This is for debugging
        v.storage.__UID__ = storageUID
        v.storage.__LUS__ = "Default"

        -- Set the data
        rawset(t, activeEffects.nextId, v)

        -- Log
        SLog("Placed effect " .. v.name .. " at id: " .. activeEffects.nextId)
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

    -- Verify the entity
    if entityToEffect == nil or not DoesEntityExist(entityToEffect) then
        error("Attempted to trigger a effect on a non-exsistent entity.")
    end

    -- Get Effect Data
    local effectData = deepCopy(registeredEffects[effectName])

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

        ---@type boolean
        isPlayer = entityToEffect == PlayerPedId(),
        perFrameReady = false,

        ---@type function
        endConditions = effectData.functions.endConditions,
        onStart = effectData.functions.onStart,
        perFrame = effectData.functions.perFrame,
        onEnd = effectData.functions.onEnd,
        getDuration = effectData.functions.getDuration,

        ---@type function
        callOnStart = function(self)
            if not self.onStart then return end

            local storageReturn = self.onStart(self)
            SLog("Called onStart for effect: " ..
                self.name .. " (" .. (self.id or -1) .. ")")

            self.perFrameReady = true

            if not self.id or not activeEffects.data[self.id] then return end

            if (storageReturn or self.flagsSet.allowNilStorage) then
                activeEffects.data[self.id].storage = storageReturn
                activeEffects.data[self.id].storage.__LUS__ = "OnStart for " .. self.name
            end
        end,
        callPerFrame = function(self)
            if not self.perFrame then return end

            local storageReturn = self.perFrame(self)

            if not self.id or not activeEffects.data[self.id] then return end

            if storageReturn or self.flagsSet.allowNilStorage then
                activeEffects.data[self.id].storage = storageReturn
                activeEffects.data[self.id].storage.__LUS__ = "PerFrame for " .. self.name
            end
        end,
        callOnEnd = function(self)
            if not self.onEnd then return end

            local storageReturn = self.onEnd(self)

            if not self.id or not activeEffects.data[self.id] then return end
            SLog("Called onEnd for effect: " ..
                self.name .. " (" .. (self.id or -1) .. ")")

            if storageReturn or self.flagsSet.allowNilStorage then
                activeEffects.data[self.id].storage = storageReturn
                activeEffects.data[self.id].storage.__LUS__ = "OnEnd for " .. self.name
            end
        end,

        ---@type table
        flagsSet = GetEffectFlagsSet(CFlags:new(effectData.flags.flag or 0), effectName),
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
                warn("Effect: " ..
                    effectData.name .. " has 'addDuration' flag set, but does not have 'endTime' in storage.")
                goto addDuration_skip
            end

            -- Check that the get duration function was set
            if effectData.getDuration == nil then
                error("Effect: " .. effectData.name .. " has 'addDuration' flag, but no 'getDuration' function set.")
            end

            -- Update endTime
            activeEffects.data[activeEffectId].storage.endTime = activeEffectData.storage.endTime
                + effectData.getDuration(effectData.dataFromHit)
            activeEffects.data[activeEffectId].storage.__LUS__ = "DurationAdd for " ..
                activeEffectData.name .. "/" .. newEffectData.name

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
    ::addDuration_skip::

    -- One-time activation
    if newEffectData.flagsSet.onlyCallOnce then
        -- Call the functions
        newEffectData.callOnStart(newEffectData)
        newEffectData.callPerFrame(newEffectData)
        newEffectData.callOnEnd(newEffectData)

        -- Log
        CLog("yellow", "Effect: " .. effectData.name .. " has been called once, and terminated.")
        oneTimeActivations[#oneTimeActivations + 1] = newEffectData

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
            local modifiedEffectData = activeEffectData.storage.customCombiner(activeEffectData, newEffectData)

            if modifiedEffectData then
                -- Set
                activeEffects.data[activeEffectId] = modifiedEffectData
                activeEffects.data[activeEffectId].storage.__LUS__ = "CustomCombiner for " ..
                    activeEffectData.name .. "/" .. newEffectData.name

                -- Log
                CLog("yellow", "Effect: " .. effectData.name .. " has been called, and handed to a custom combiner.")

                -- Early return
                return
            else
                warn("Attempted to utilize custom combiner for effect #:" ..
                    activeEffectId .. ", but the combiner returned a nil value.\nTerminating the hit, as a precaution")
                return
            end
        end
    end

    -- No More than 1
    if newEffectData.flagsSet.noMoreThanOne then
        local activeEffectId = GetActiveEffectIdByEntity(newEffectData.name, entityToEffect)

        if activeEffectId then
            SLog("Attempted to trigger effect: " ..
                newEffectData.name .. ", but noMoreThanOne flag is set on, and located an instance")

            return
        end
    end

    -- Get effect id and Set the new effects data
    activeEffects.data[0] = newEffectData

    -- Call OnStart
    newEffectData.callOnStart(newEffectData)

    -- Log
    CLog("blue", "Triggered effect: " .. effectName .. ". ID: " .. activeEffects.nextId - 1)
end

---Get active effects
---@return table<number, table>
function GetActiveEffects()
    return activeEffects.data
end

function GetOneTimeActivations()
    return oneTimeActivations
end

function GetPreviouslyActiveEffects()
    return previouslyActiveEffects
end

------------------
-- These functions are a test to see if this is going to work
function GetActiveEffectIdByEntity(effectName, entity)
    for effectId, effectData in pairs(activeEffects.data) do
        if effectData.name == effectName and effectData.entity == entity then
            return effectId
        end
    end

    return nil
end

function TerminateEffectById(effectId, terminationReason)
    local effectData = activeEffects.data[effectId]

    if effectData then
        effectData.callOnEnd(effectData)
        previouslyActiveEffects[effectId] = activeEffects.data[effectId]
        previouslyActiveEffects[effectId].__TERMREAS__ = terminationReason
        activeEffects.data[effectId] = nil

        CLog("red", "Terminated Effect #" .. effectId .. " for: " .. terminationReason)
    else
        warn("Attempted to terminate effect id: " .. effectId .. ", which does not exist.")
    end
end

function GetNextEffectId()
    return activeEffects.nextId
end

function GetEffectOnEntity(effectName, entity)
    local effectId = GetActiveEffectIdByEntity(effectName, entity)

    if effectId then
        return activeEffects.data[effectId]
    else
        return nil
    end
end

function GetAllEffectsOnEntity(entity)
    local effects = {}

    for _, effectData in pairs(activeEffects.data) do
        if effectData.entity == entity then
            effects[#effects + 1] = effectData
        end
    end

    return effects
end
