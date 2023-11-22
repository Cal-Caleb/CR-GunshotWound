CEffects = {}

---------------------------------------------------------------------------
---------------------------------------------------------------------------

local registeredEffects = {}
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
        activeEffects.nextId += 1

        rawset(t, k, v)
    end
})

---------------------------------------------------------------------------
---------------------------------------------------------------------------

---Generate a new effect object
---@param effectName string
---@param startConditions function conditions for the effect to start
---@param perFrame function per frame the effect is running
---@return table Effect_Obj
function CEffects:new(effectName, startConditions, perFrame)
    local effectObj = {
        ---@type string
        name = effectName:lower(),

        ---@type table
        functions = {
            startConditions = startConditions,
            endConditions = nil,

            onStart = nil,
            perFrame = perFrame,
            onEnd = nil,

            getDuration = nil,
        },

        ---@type table
        storage = nil,

        ---@type table
        flags = nil
    }

    setmetatable(effectObj, self)
    self.__index = self

    return effectObj
end

---Set the end conditions funct
---@param funct function
---@return table Effect_Obj
function CEffects:setEndConditions(funct)
    -- Validate
    if funct == nil then
        error("Attempted to set end conditions for effect to nil")
    end

    -- Set
    self.functions.endConditions = funct

    -- Return
    return self
end

---Set the onStart funct
---@param funct function
---@return table Effect_Obj
function CEffects:setOnStart(funct)
    -- Validate
    if funct == nil then
        error("Attempted to set end conditions for effect to nil")
    end

    -- Set
    self.functions.onStart = funct

    -- Return
    return self
end

---Set the onEnd funct
---@param funct function
---@return table Effect_Obj
function CEffects:setOnEnd(funct)
    -- Validate
    if funct == nil then
        error("Attempted to set end conditions for effect to nil")
    end

    -- Set
    self.functions.onEnd = funct

    -- Return
    return self
end

---Set the getDuration funct
---@param funct function
---@return table Effect_Obj
function CEffects:setGetDuration(funct)
    -- Validate
    if funct == nil then
        error("Attempted to set get duration for effect to nil")
    end

    -- Set
    self.functions.getDuration = funct

    -- Return
    return self
end

---Set effect default storage object
---@param storageObject table
---@return table Effect_Obj
function CEffects:setStorage(storageObject)
    -- Validate
    if storageObject == nil then
        error("Attempted to set end conditions for effect to nil")
    end

    -- Set
    self.storage = storageObject

    -- Return
    return self
end

---Set the effect flags
---@param effectFlags table
---@return table Effect_Obj
function CEffects:setFlags(effectFlags)
    -- Validate
    if effectFlags == nil then
        error("Attempted to set end conditions for effect to nil")
    end

    -- Set
    self.flags = effectFlags

    -- Return
    return self
end

---Update the registration for an effect
function CEffects:updateRegister()
    -- Update registered effects
    registeredEffects[self.name] = self

    -- Log
    SLog("Updated register for effect: " .. self.name)
end

---------------------------------------------------------------------------
---------------------------------------------------------------------------

---Validate flags that require other flags
---@param flags table
local function validateFlags(flags)
    -- End on Duration without Has Duration
    if flags.endOnDurationReach and not flags.hasDuration then
        error("Flag 'end on duration reach' set true, but flag 'has duration' set false.")
    end

    -- Add Duration without Has Duration
    if flags.addDuration and not flags.hasDuration then
        error("Flag 'add duration' set true, but flag 'has duration' set false.")
    end

    -- Has Duration and Call Once
    if flags.addDuration and flags.onlyCallOnce then
        error("Flag 'addDuration' and flag 'onlyCallOnce' both set true, despite being incompatible.")
    end
end

---Checks for which flags are set to on
---@param effectDataFlags table
---@return table<string, boolean> flags
local function checkFlags(effectDataFlags)
    local flags = {}

    -- Does the effect have a duration number within storage?
    --  Note that it is a requirement for this duration to be called "endTime".
    flags.hasDuration = effectDataFlags:isOn(1) or false
    flags.endOnDurationReach = effectDataFlags:isOn(2) or false

    -- For effects such as damage, where the effect will only be called once.
    flags.onlyCallOnce = effectDataFlags:isOn(3) or false

    -- Couldn't fully write this out due to length, but basically if another of this
    --  effect is active, it'll simply add to that effects duration,
    --  rather than create a new effect instance.
    flags.addDuration = effectDataFlags:isOn(4) or false

    -- Log
    SLog("-> Effect flags: ")
    for flagName, flagValue in pairs(flags) do
        SLog("  Flag: " .. flagName .. " = " .. tostring(flagValue))
    end

    -- Validate the flags
    validateFlags(flags)

    -- Return
    return flags
end

local function handleFlags(flags, effectName, entityToEffect, effectData, hitData)
    local shouldTerminate = false

    -- Add Duration Flag
    if flags.addDuration then
        local activeEffectId = GetEffectActiveOnEntity(effectName, entityToEffect)

        -- GetEffectActiveOnEntity will return the effectId if it locates the effect.
        if type(activeEffectId) == "number" then
            local currentEffectData = activeEffects.data[activeEffectId]
            local getDurationFunct  = registeredEffects[effectName].functions.getDuration

            -- Check that duration has been set by the effect
            if currentEffectData.storage.endTime == nil then
                error("Effect: " .. effectName .. " has 'addDuration' flag set, but does not have 'endTime' in storage.")
            end

            -- Check that the get duration function was set
            if getDurationFunct == nil then
                error("Effect: " .. effectName .. " has 'addDuration' flag, but no 'getDuration' function set.")
            end

            -- Update endTime
            activeEffects.data[activeEffectId] += effectData.functions.getDuration(hitData)

            -- Log
            SLog("Effect: " .. effectName .. " has 'addDuration' flag, which was successful.")

            -- Set Should Terminate
            shouldTerminate = true
        else
            SLog("Effect: " ..
                effectName .. " has 'addDuration' flag, but no other " .. effectName .. ' effect was found on entity.')
        end
    end

    -- One-time activation
    if flags.onlyCallOnce then
        -- Call the functions
        if type(effectData.functions.onStart) == "function" then
            effectData.functions.onStart(entityToEffect, hitData, effectData.storage)
        end

        if type(effectData.functions.perFrame) == "function" then
            effectData.functions.perFrame(entityToEffect, hitData, effectData.storage)
        else
            error("Effect: " .. effectName .. " doesnt have a perFrame funct??")
        end

        if type(effectData.functions.onEnd) == "function" then
            effectData.functions.onEnd(entityToEffect, hitData, effectData.storage)
        end

        -- Log
        SLog("Effect: " .. effectName .. " has been called once, and terminated.")

        -- Set Should Terminate
        shouldTerminate = true
    end

    -- Return shouldTerminate
    return shouldTerminate
end

---------------------------------------------------------------------------
---------------------------------------------------------------------------

---Trigger an effect
---@param effectName string
---@param entityToEffect number
---@param hitData table
function TriggerEffect(effectName, entityToEffect, hitData)
    -- Lower effectName
    effectName = effectName:lower()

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
        SLog("Triggering Effect: " .. effectName)
    end

    -- Generate the active data
    local activeEffectData = {
        ---@type string
        name = effectData.name,

        ---@type number
        entity = entityToEffect,

        ---@type function
        endConditions = effectData.functions.endConditions,
        onStart = effectData.functions.OnStart,
        perFrame = effectData.functions.perFrame,
        onEnd = effectData.functions.onEnd,

        ---@type table
        flagsSet = checkFlags(effectData.flags),
        storage = effectData.storage or {},
        dataFromHit = hitData
    }

    -- Handle the flags
    if handleFlags(activeEffectData.flagsSet, effectName, entityToEffect, effectData, hitData) then
        return
    end

    -- Set the new effects data
    activeEffects.data[activeEffects.nextId] = activeEffectData

    -- Call OnStart
    if activeEffectData.onStart then
        activeEffectData.onStart(entityToEffect, hitData, activeEffectData.storage)
        SLog("Triggering onStart for effect: " .. effectName .. ", " .. activeEffects.nextId - 1)
    end

    SLog("Triggered effect: " .. effectName .. ". ID: " .. activeEffects.nextId - 1)
end

---Get the names of registered effects
---@return table<number, string> effect_names
function GetRegisteredEffects()
    local effectNames = {}

    for effectName, _ in pairs(registeredEffects) do
        effectNames[#effectNames + 1] = effectName
    end

    return effectNames
end

---Get the effectId of the effect on entity, or false if it is not active
---@param effectName string
---@param entity number
---@return number|boolean EffectId Will return false if that effect isnt active on the entity
function GetEffectActiveOnEntity(effectName, entity)
    for effectId, effectData in pairs(activeEffects.data) do
        if effectData.name == effectName and effectData.entity == entity then
            return effectId
        end
    end

    return false
end
