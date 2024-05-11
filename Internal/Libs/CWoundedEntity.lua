WoundedEntities = {}

function EnsureWoundedEntity(entity)
    if not DoesWoundedEntityExist(entity) then
        NewWoundedEntity(entity)

        return true
    end

    return false
end

function DoesWoundedEntityExist(entity)
    if not WoundedEntities[entity] then return false end
    return true
end

function NewWoundedEntity(entity)
    if NetworkGetEntityOwner(entity) ~= PlayerId() then
        warn("Attempt to write new WoundedEntity that the client does not own")
        return
    end

    if DoesWoundedEntityExist(entity) then
        warn("Attempt to write new WoundedEntity that already exists")
        return
    end

    WoundedEntities[entity] = {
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

function NewWoundedEntityWound(entity, woundData)
    if not DoesWoundedEntityExist(entity) then
        warn("Attempt to add wound to WoundedEntity that does not exist")
        return
    end

    WoundedEntities[entity].wounds[#WoundedEntities[entity].wounds + 1] = woundData
end
