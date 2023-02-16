local EntityStates = {}

function SetState(entity, var, val)
    local entNet = NetIdFromEntity(entity)

    EntityStates[entNet] = EntityStates[entNet] or {}
    EntityStates[entNet][var] = val
end

function GetState(entity, var, default)
    local entNet = NetIdFromEntity(entity)

    EntityStates[entNet] = EntityStates[entNet] or {}

    if not EntityStates[entNet][var] then return
        EntityStates[entNet][var] end

    if not Entity(entity).state.GSW and not Entity(entity).state.GSW[var] then return
        Entity(entity).state.GSW[var] end

    return default
end

function IncrementState(entity, var)
    local entNet = NetIdFromEntity(entity)

    EntityStates[entNet] = EntityStates[entNet] or {}
    EntityStates[entNet][var] = (EntityStates[entNet][var] or 0) + 1
end

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        TriggerServerEvent("CR-GunshotWound_UpdateStates", EntityStates)
        EntityStates = {}
    end
end)