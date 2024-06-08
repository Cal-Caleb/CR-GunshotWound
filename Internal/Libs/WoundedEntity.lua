--- Table containing information about wounded entities
WoundedEntities = {}

--- Ensures that a wounded entity exists
---@param entity number The entity ID to check
---@return boolean Returns true if the entity was newly created, false if it already existed
function EnsureWoundedEntity(entity)
    if not DoesWoundedEntityExist(entity) then
        NewWoundedEntity(entity)
        return true
    end
    return false
end

--- Checks if a wounded entity exists
---@param entity number The entity ID to check
---@return boolean Returns true if the entity exists, false otherwise
function DoesWoundedEntityExist(entity)
    return WoundedEntities[entity] ~= nil
end

--- Creates a new wounded entity
---@param entity number The entity ID of the new wounded entity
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
        blood_level = CONFIG.EFFECTS.default_blood_level,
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

--- Adds a new wound to a wounded entity
---@param entity number The entity ID of the wounded entity
---@param woundData table The data representing the new wound
function NewEntityWound(entity, woundData)
    if not DoesWoundedEntityExist(entity) then
        warn("Attempt to add wound to WoundedEntity that does not exist")
        return
    end

    -- Start to trim woundData
    -- Ammo
    if woundData.Ammo ~= nil then
        woundData.__METADATA.damageMultiplier = woundData.__METADATA.damageMultiplier +
            (woundData.Ammo["damage_multiplier"] or 0)

        woundData.__METADATA.penetratingPowerMultiplier = woundData.__METADATA.penetratingPowerMultiplier +
            (woundData.Ammo["penetrating_power_multiplier"] or 0)

        woundData.Ammo = nil
    end

    -- Armor
    if woundData.Armor ~= nil then
        -- Blah blah, do stuff here

        woundData.__METADATA.isArmorProtected = true
        woundData.Armor = nil
    end

    -- Tick
    woundData.tick = function(data)
        --[[
            Execute all effect ticks
            Effect ticks return a table of what data to modify, and if to remove this wound
        ]]
    end


    WoundedEntities[entity].wounds[#WoundedEntities[entity].wounds + 1] = woundData
end
