---Generate a Flag Operations Object
---@return table
function CFlags()
    local defaultFlags = 0
    local anySet = false

    return {
        ---Set Flag (Flag = true)
        ---@param flag number
        set = function(_, flag)
            defaultFlags = defaultFlags | flag
            anySet = true
        end,

        ---Unset Flag (Flag = false)
        ---@param flag number
        unset = function(_, flag)
            defaultFlags = defaultFlags & ~flag
            anySet = true
        end,

        ---Toggle Flag (Flag = !Flag)
        ---@param flag number
        toggle = function(_, flag)
            defaultFlags = defaultFlags ~ flag
            anySet = true
        end,

        ---Is Flag Set (Does Flag = true)
        ---@param flag number
        isSet = function(_, flag)
            return (defaultFlags & flag) == flag
        end,

        ---Is any flag set
        isAnySet = function()
            return anySet
        end
    }
end
