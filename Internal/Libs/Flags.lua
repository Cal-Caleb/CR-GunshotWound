--[[
    TODO: Modify flag system so its based on bit
    Example: isSet(bitNum) instead of having to do the power of 2 calculation yourself, its is 1st bit set, or is 2nd bit set

    Also, add handler for CMetaFlag, and update its syntax / handling
]]

CFlags = {}

---Check that the number is a power of 2
---@param num number
---@return boolean
local function isPowerOf2(num)
    return num > 0 and (num & (num - 1)) == 0
end

---Check that the flag is valid
---@param flag number
local function flagCheck(flag)
    if not isPowerOf2(flag) then
        error("Flag #: " .. flag .. " is not a power of 2.")
    end
end

---Generate a new CFlags Object
---@param defaultFlag number|nil Optionally Specify a default flag num
---@return table flag_object
function CFlags:new(defaultFlag)
    local flagObj = {
        ---@type number
        flag = defaultFlag or 0
    }

    setmetatable(flagObj, self)
    self.__index = self

    return flagObj
end

---Boolean set for Flags
---@param bool boolean set flag to this
---@param ... number flag_num
---@return table flag_object
function CFlags:set(bool, ...)
    -- If statement is here so its not reiterated multiple times
    if bool then
        for _, flag in ipairs({ ... }) do
            flagCheck(flag)

            self.flag = self.flag | flag
        end
    else
        for _, flag in ipairs({ ... }) do
            flagCheck(flag)

            self.flag = self.flag & ~flag
        end
    end

    return self
end

---Set flags on
---@param ... number flags
---@return table flag_object
function CFlags:setOn(...)
    for _, flag in ipairs({ ... }) do
        flagCheck(flag)

        self.flag = self.flag | flag
    end

    return self
end

---Set flags off
---@param ... number flags
---@return table flag_object
function CFlags:setOff(...)
    for _, flag in ipairs({ ... }) do
        flagCheck(flag)

        self.flag = self.flag & ~flag
    end

    return self
end

---Check if a flag is on
---@param flagNum number
---@return boolean isOn
function CFlags:isOn(flagNum)
    return (self.flag & flagNum) == flagNum
end

---Check if a flag is set
---@param flagNum number
---@return boolean isOn
function CFlags:isSet(flagNum)
    return (self.flag & flagNum) == flagNum
end

---Get the current flag hash
---@return number
function CFlags:getHash()
    return self.flag
end
