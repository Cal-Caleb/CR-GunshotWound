CEffects = {}

---------------------------------------------------------------------------
---------------------------------------------------------------------------

--TODO: Either the something is completly broken. Either its effectId, or its effectStorage. Idk which.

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
    else
        CLog("blue", "Effect " .. self.name .. " endConditions set to " .. tostring(funct) .. " (" .. type(funct) .. ")")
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
    else
        CLog("blue", "Effect " .. self.name .. " onStart set to " .. tostring(funct) .. " (" .. type(funct) .. ")")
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
    else
        CLog("blue", "Effect " .. self.name .. " onEnd set to " .. tostring(funct) .. " (" .. type(funct) .. ")")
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
    else
        CLog("blue", "Effect " .. self.name .. " getDuration set to " .. tostring(funct) .. " (" .. type(funct) .. ")")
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
    else
        CLog("blue",
            "Effect " ..
            self.name .. " defaultStorage set to " .. tostring(storageObject) .. " (" .. type(storageObject) .. ")")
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
    else
        CLog("blue", "Effect " .. self.name .. " flags set to " .. effectFlags:getHash())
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
    CLog("blue", "Updated register for effect: " .. self.name)
end

---------------------------------------------------------------------------
---------------------------------------------------------------------------

---Call the OnStart function of an effect
---@param effectData table
local function callOnStart(effectData)
    if effectData.onStart ~= nil then
        effectData.onStart(effectData.entity, effectData.dataFromHit, effectData.storage, effectData.id)

        CLog("green", "Called onStart for effect: " .. effectData.name)
    end
end

---Call the PerFrame function of an effect
---@param effectData table
local function callPerFrame(effectData)
    if effectData.perFrame ~= nil then
        effectData.perFrame(effectData.entity, effectData.dataFromHit, effectData.storage, effectData.id)
    else
        error("Effect: " .. effectData.name .. " doesnt have a perFrame funct??")
    end
end

---Call the OnEnd function of a effect
---@param effectData table
local function callOnEnd(effectData)
    if effectData.onEnd ~= nil then
        effectData.onEnd(effectData.entity, effectData.dataFromHit, effectData.storage, effectData.id)

        CLog("green", "Called onEnd for effect: " .. effectData.name)
    end
end

---Check the endConditions of a effect
---@param effectData table
---@return string|boolean
local function checkEndConditions(effectData)
    -- Check if endConditions function is even set
    if effectData.endConditions ~= nil then
        -- Get and return the value of endConditions returned
        return effectData.endConditions(effectData.entity, effectData.dataFromHit, effectData.storage)
    else
        warn("Effect: " ..
            effectData.name ..
            " does not have end conditions. This is dangerous, and can lead to the effect being permament.")
        return false
    end
end

---Validate flags that require other flags
---@param flags table
---@param effectName string
local function validateFlags(flags, effectName)
    -- End on Duration without Has Duration
    if flags.endOnDurationReach and not flags.hasDuration then
        error("Effect: " ..
            effectName .. " has Flag 'end on duration reach' set true, but flag 'has duration' set false.")
    end

    -- Add Duration without Has Duration
    if flags.addDuration and not flags.hasDuration then
        error("Effect: " ..
            effectName .. " has Flag 'add duration' set true, but flag 'has duration' set false.")
    end

    -- Has Duration and Call Once
    if flags.addDuration and flags.onlyCallOnce then
        error("Effect: " ..
            effectName .. " has Flag 'addDuration' and flag 'onlyCallOnce' both set true, despite being incompatible.")
    end

    -- Custom Combine and Add Duration
    if flags.customCombine and flags.addDuration then
        error("Effect: " ..
            effectName .. " has Flag 'customCombine' and flag 'addDuration' both set true, despite being incompatible.")
    end
end

---Checks for which flags are set to on
---@param effectDataFlags table
---@param effectName string
---@return table<string, boolean> flags
local function checkFlags(effectDataFlags, effectName)
    local flags = {}

    -- Does the effect have a duration number within storage?
    --  Note that it is a requirement for this duration to be called "endTime".
    flags.hasDuration = effectDataFlags:isOn(1) or false
    flags.endOnDurationReach = effectDataFlags:isOn(2) or false

    -- For effects such as damage, where the effect will only be called once.
    flags.onlyCallOnce = effectDataFlags:isOn(4) or false

    -- Couldn't fully write this out due to length, but basically if another of this
    --  effect is active, it'll simply add to that effects duration,
    --  rather than create a new effect instance.
    flags.addDuration = effectDataFlags:isOn(8) or false

    -- If another instance of this effect is active on entity, than it'll
    --  call the function "customCombiner" within effectStorage.
    flags.customCombine = effectDataFlags:isOn(16) or false

    -- Log
    CLog("blue", "-> Effect flags: ")
    for flagName, flagValue in pairs(flags) do
        if flagValue == true then
            SLog("-->" .. flagName)
        end
    end

    -- Validate the flags
    validateFlags(flags, effectName)

    -- Return
    return flags
end

local function handleFlags(effectData)
    local shouldTerminate = false

    -- Add Duration Flag
    if effectData.flagsSet.addDuration then
        local activeEffectId = GetIdOfEffectOnEntity(effectData.name, effectData.entity)

        -- GetIdOfEffectOnEntity will return the effectId if it locates the effect.
        if type(activeEffectId) == "number" and activeEffects.data[activeEffectId] then
            local currentEffectData = activeEffects.data[activeEffectId]

            -- Check that duration has been set by the effect
            if currentEffectData.storage.endTime == nil then
                error("Effect: " ..
                    effectData.name .. " has 'addDuration' flag set, but does not have 'endTime' in storage.")
            end

            -- Check that the get duration function was set
            if currentEffectData.duration == nil then
                error("Effect: " .. effectData.name .. " has 'addDuration' flag, but no 'getDuration' function set.")
            end

            -- Update endTime
            activeEffects.data[activeEffectId].storage.endTime = currentEffectData.storage.endTime
                + effectData.duration(effectData.dataFromHit)

            -- Log
            CLog("yellow", "Effect: " .. effectData.name .. " has 'addDuration' flag, which was successful.")

            -- Set Should Terminate
            shouldTerminate = true
        else
            CLog("yellow", "Effect: " ..
                effectData.name ..
                " has 'addDuration' flag, but no other " .. effectData.name .. ' effect was found on entity.')
        end
    end

    -- One-time activation
    if effectData.flagsSet.onlyCallOnce then
        -- Call the functions
        callOnStart(effectData)
        callPerFrame(effectData)
        callOnEnd(effectData)

        -- Log
        CLog("yellow", "Effect: " .. effectData.name .. " has been called once, and terminated.")

        -- Set Should Terminate
        shouldTerminate = true
    end

    -- Custom Merger
    if effectData.flagsSet.customCombine then
        -- Check that the effect isnt already active
        local activeEffectId = GetIdOfEffectOnEntity(effectData.name, effectData.entity)

        if type(activeEffectId) == "number" and activeEffects.data[activeEffectId] then
            -- Check that storage is set correctly
            if type(effectData.storage.customCombiner) == "function" then
                -- Call the Custom Combiner
                effectData.storage.customCombiner(activeEffects.data[activeEffectId], effectData)

                -- Log
                CLog("yellow", "Effect: " .. effectData.name .. " has been called, and handed to a custom combiner.")

                -- Set Should Terminate
                shouldTerminate = true
            else
                error("Flag 'customCombiner' set, but 'customCombiner' function is not in storage.")
            end
        end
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
        CLog("blue", "Triggering Effect: " .. effectName .. " for entity: " .. entityToEffect)
    end

    -- Generate the active data
    local activeEffectData = {
        ---@type string
        name = effectData.name,

        ---@type number
        entity = entityToEffect,

        ---@type function
        endConditions = effectData.functions.endConditions,
        onStart = effectData.functions.onStart,
        perFrame = effectData.functions.perFrame,
        onEnd = effectData.functions.onEnd,
        duration = effectData.functions.getDuration,

        ---@type table
        flagsSet = checkFlags(effectData.flags, effectName),
        storage = effectData.storage or {},
        dataFromHit = hitData
    }

    -- Handle the flags
    if handleFlags(activeEffectData) then
        CLog("yellow", "flags cancelled the priamry handler for this effect.")
        return
    end

    -- Get effect id and Set the new effects data
    activeEffects.data[activeEffects.nextId] = activeEffectData

    -- Call OnStart
    callOnStart(activeEffectData)

    -- Log
    CLog("blue", "Triggered effect: " .. effectName .. ". ID: " .. activeEffects.nextId - 1)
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
function GetIdOfEffectOnEntity(effectName, entity)
    if effectName == nil or entity == nil then
        error(
            "Attempted to get the Id of a entity or effect that does not exist.")
    end

    for effectId, effectData in pairs(activeEffects.data) do
        if effectData.name == effectName and effectData.entity == entity then
            return effectId
        end
    end

    return false
end

---Get all effects that are active on a entity
---@param entity number
---@return table
function GetAllEffectsOnEntity(entity)
    if entity == nil then
        error(
            "Attempted to get the effects of a entity that does not exist.")
    end

    local effects = {}

    for _, effectData in pairs(activeEffects.data) do
        if effectData.entity == entity then
            effects[#effects + 1] = effectData
        end
    end

    return effects
end

---Returns the first instance of the effect on entity
---@param effectName string
---@param entity number
---@return table|nil
function GetEffectOnEntity(effectName, entity)
    if effectName == nil or entity == nil then
        error(
            "Attempted to get the effect of a entity or effect that does not exist.")
    end

    for _, effectData in pairs(activeEffects.data) do
        if effectData.name == effectName and effectData.entity == entity then
            return effectData
        end
    end

    return nil
end

---Get effect by effect id
---@param effectId number
---@return table|nil
function GetEffectById(effectId)
    return activeEffects.data[effectId]
end

---Get all the active effects
---@return table
function GetAllEffects()
    return activeEffects.data
end

---Get the next effect id
---@return number
function GetNextEffectId()
    return activeEffects.nextId
end

---Terminate a effect by id
---@param effectId number
---@param reason string
function TerminateEffectById(effectId, reason)
    -- Call for a onEnd
    callOnEnd(activeEffects.data[effectId])

    -- Nillify the current data
    activeEffects.data[effectId] = nil

    -- Log
    CLog("dark_red", "Terminated Effect #: " .. effectId .. ", reason: " .. reason)
end

---Update Storage for an Effect
---@param effectId number
---@param newStorage table
function UpdateStorageForEffectId(effectId, newStorage)
    if effectId == nil then return end
    if activeEffects.data[effectId] == nil then return end

    activeEffects.data[effectId].storage = newStorage

    CLog("dark_blue", "Hard set storage update for effect id: " .. effectId)
end

---Update Storage Value for an Effect
---@param effectId number
---@param key string|number
---@param value any
function UpdateStorageValueForEffectId(effectId, key, value)
    if effectId == nil then return end
    if activeEffects.data[effectId] == nil then return end
    if key == nil then return end

    activeEffects.data[effectId].storage[key] = value

    CLog("dark_blue", "Set " .. key .. " to: " .. tostring(value) .. " within storage for effect id: " .. effectId)
end

---Update Storage Value for an Effect (for k,v pairs)
---@param effectId number
---@param key string|number
---@param value any
function UpdateEffectStorageTableWithNew(effectId, key, value)
    if effectId == nil then return end
    if activeEffects.data[effectId] == nil then return end
    if key == nil then return end

    activeEffects.data[effectId].storage[key][#activeEffects.data[effectId].storage[key] + 1] = value

    CLog("dark_blue", "Added " .. tostring(value) .. " to key: " .. key .. " within storage for effect id: " .. effectId)
end

---------------------------------------------------------------------------
---------------------------------------------------------------------------

Citizen.CreateThread(function()
    while true do
        Wait(0)

        for effectId, effectData in pairs(activeEffects.data) do
            -- Handle the End Conditions
            local endConditionsValue = checkEndConditions(effectData)

            if type(endConditionsValue) == "string" then
                -- Log that conditions have been met
                CLog("dark_red", "Effect #: " ..
                    effectId .. " has been terminated by end conditions, with message: " .. endConditionsValue)

                -- Terminate
                TerminateEffectById(effectId, "see above termination log.")

                -- And skip to the next effect
                goto skip
            end

            -- Duration termination check
            if effectData.flagsSet.endOnDurationReach then
                if effectData.storage.endTime == nil then
                    -- warn, as the flag is on, but no data is stored?
                    warn("Effect: " ..
                        effectData.name ..
                        " has flag 'endOnDurationReach' on, but never set endTime? Terminated as a precaution.")

                    -- Terminate
                    TerminateEffectById(effectId, "precautionary, see warn.")

                    -- And skip to the next effect
                    goto skip
                end

                if GetGameTimer() >= effectData.storage.endTime then
                    -- Log the termination
                    CLog("dark_red",
                        "Terminating effect #: " .. effectId .. " due to flag 'endOnDurationReach', and time expiring.")

                    -- Terminate
                    TerminateEffectById(effectId, "duration reached")

                    -- And skip to the next effect
                    goto skip
                end
            end

            -- Handle the perFrame call
            callPerFrame(effectData)

            -- Skip goto so we can skip to the next effect
            ::skip::
        end
    end
end)
