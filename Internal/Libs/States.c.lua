local EntityStates = {}

function SetState(entity, var, val)
    EntityStates[entity][var] = val
end

function GetState(entity, var, default)
    return EntityStates[entity][var] or default
end