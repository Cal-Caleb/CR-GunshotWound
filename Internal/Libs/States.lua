local EntityStates = {}


local function _state_default(entity)
    EntityStates[entity] = EntityStates[entity] or {}
end


function SetState(entity, var, val)
    _state_default(entity)

    EntityStates[entity][var] = val
end

function GetState(entity, var, default)
    _state_default(entity)

    return EntityStates[entity][var] or default
end

function IncrementState(entity, var)
    _state_default(entity)

    EntityStates[entity][var] = (EntityStates[entity][var] or 0) + 1
end

function GetStates(entity) return EntityStates[entity] end

--[[
    This whole file is 1 big to do.
]]