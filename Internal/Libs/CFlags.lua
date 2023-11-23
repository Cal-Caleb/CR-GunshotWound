CFlags = {}

---Generate a new CFlags Object
---@return table flag_object
function CFlags:new()
    local flagObj = {
        ---@type number
        flag = 0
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
            self.flag = self.flag | flag
        end
    else
        for _, flag in ipairs({ ... }) do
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
        self.flag = self.flag | flag
    end

    return self
end

---Set flags off
---@param ... number flags
---@return table flag_object
function CFlags:setOff(...)
    for _, flag in ipairs({ ... }) do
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
