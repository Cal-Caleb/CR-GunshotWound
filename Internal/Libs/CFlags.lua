---Generate a Flag Operations Object
---@return table
function CFlagsObject()
    local defaultFlags = 0

    return {
        ---Set Flag (Flag = true)
        ---@param flag number
        set = function(flag)
            defaultFlags = defaultFlags | flag
        end,

        ---Unset Flag (Flag = false)
        ---@param flag number
        unset = function(flag)
            defaultFlags = defaultFlags & ~flag
        end,

        ---Toggle Flag (Flag = !Flag)
        ---@param flag number
        toggle = function(flag)
            defaultFlags = defaultFlags ~ flag
        end,

        ---Is Flag Set (Does Flag = true)
        ---@param flag number
        isSet = function(flag)
            return (defaultFlags & flag) == flag
        end
    }
end
