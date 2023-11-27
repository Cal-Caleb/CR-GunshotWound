CEffects = {}

---------------------------------------------------------------------------
---------------------------------------------------------------------------

local registeredEffects = {}

---------------------------------------------------------------------------
---------------------------------------------------------------------------

---Get the registeredEffects table from CEffects/Class.lua
---@return table
function GetRegisteredEffects()
    return registeredEffects
end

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
