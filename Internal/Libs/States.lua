local EntityStates = {}

function SetState(entity, var, val)
    local entNet = NetIdFromEntity(entity)
    if entNet == nil then error("Attempted to StateState() on a non-exsistent Entity") end

    EntityStates[entNet] = EntityStates[entNet] or {}
    EntityStates[entNet][var] = val
end

function GetState(entity, var, default)
    local entNet = NetIdFromEntity(entity)
    local returnVal = default
    if entNet == nil then error("Attempted to GetState() on a non-exsistent Entity") end

    EntityStates[entNet] = EntityStates[entNet] or {}

    if EntityStates[entNet][var] ~= nil then
        returnVal = EntityStates[entNet][var] end

    if Entity(entity).state.GSW ~= nil and Entity(entity).state.GSW[var] ~= nil then
        returnVal = Entity(entity).state.GSW[var] end

    if returnVal == nil then return
        default end

    return returnVal
end

function IncrementState(entity, var)
    local entNet = NetIdFromEntity(entity)
    if entNet == nil then error("Attempted to IncrementState() on a non-exsistent Entity") end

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