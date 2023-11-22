CEffects = {}

local registeredEffects = {}
local activeEffects = {
    ---@type number
    nextId = 0,

    ---@type table
    data = {}
}

setmetatable(activeEffects.data, {
    __newindex = function(t, k, v)
        activeEffects.nextId += 1

        rawset(t, k, v)
    end
})

---Generate a new effect object
---@param effectName string
---@param funct function per frame the effect is running
---@return table Effect_Obj
function CEffects:new(effectName, funct)
    local effectObj = {
        ---@type string
        name = effectName:lower(),

        ---@type table
        functions = {
            startConditions = nil,
            endConditions = nil,

            duration = nil,

            onStart = nil,
            perFrame = funct,
            onEnd = nil,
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

---Set the start conditions funct
---@param funct function
---@return table Effect_Obj
function CEffects:setStartConditions(funct)
    -- Validate
    if funct == nil then
        error("Attempted to set start conditions for effect to nil")
    end

    -- Set
    self.functions.startConditions = funct

    -- Return
    return self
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

---Set the duration funct
---@param funct function
---@return table Effect_Obj
function CEffects:setDuration(funct)
    -- Validate
    if funct == nil then
        error("Attempted to set end conditions for effect to nil")
    end

    -- Set
    self.functions.duration = funct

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
function CEffects:register()
    -- Update registered effects
    registeredEffects[self.name] = self

    -- Log
    SLog("Updated register for effect: " .. self.name)
end

---Trigger an effect
---@param effectName string
---@param entityToEffect number
---@param hitData table
function TriggerEffect(effectName, entityToEffect, hitData)
    -- Verify the effect is registered, and exists.
    if registeredEffects[effectName:lower()] == nil then
        error("Attempting to trigger a effect that is not registered: " .. effectName)
    end

    -- Get Effect Data
    local effectData = registeredEffects[effectName:lower()]

    -- Generate the active data
    local activeEffectData = {
        ---@type string
        name = effectData.name,

        ---@type number
        endTime = GetGameTimer() + (effectData.functions.duration(hitData) or 30000),

        ---@type function
        endConditions = effectData.functions.endConditions,
        onStart = effectData.functions.OnStart,
        perFrame = effectData.functions.perFrame,
        onEnd = effectData.functions.onEnd,

        ---@type table
        flagsSet = {
            -- TODO: Setup all flags
        },
        storage = effectData.storage or {}
    }

    -- Set the new effects data
    activeEffects.data[activeEffects.nextId] = activeEffectData

    -- Call OnStart
    if activeEffectData.onStart then
        activeEffectData.onStart(entityToEffect, hitData)
        SLog("Triggering onStart for effect: " .. effectName:lower() .. ", " .. activeEffects.nextId - 1)
    end

    SLog("Triggered effect: " .. effectName:lower() .. ". ID: " .. activeEffects.nextId - 1)
end
