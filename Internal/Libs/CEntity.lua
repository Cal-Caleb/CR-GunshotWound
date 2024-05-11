CEntities = {}

function EnsureCEntity(entity)
    if not DoesCEntityExist(entity) then
        NewCEntity(entity)

        return true
    end

    return false
end

function DoesCEntityExist(entity)
    if not CEntities[entity] then return false end
    return true
end

function NewCEntity(entity)
    if NetworkGetEntityOwner(entity) ~= PlayerId() then
        warn("Attempt to write new CEntity that the client does not own")
        return
    end

    if DoesCEntityExist(entity) then
        warn("Attempt to write new CEntity that already exists")
        return
    end

    CEntities[entity] = {
        blood_level = 0,
        wounds = {},
        pain_level = 0,
        treatments = {},
        vitals = {
            hr = 0,
            bp = { 0, 0 },
            rr = 0
        }
    }
end

function NewCEntityWound(entity, woundData)
    if not DoesCEntityExist(entity) then
        warn("Attempt to add wound to CEntity that does not exist")
        return
    end

    CEntities[entity].wounds[#CEntities[entity].wounds + 1] = woundData
end
