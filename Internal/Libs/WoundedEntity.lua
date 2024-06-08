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
        woundData.__METADATA.damagePassthrough = woundData.__METADATA.damagePassthrough +
            (woundData.Ammo["damagePassthrough"] or 0)

        woundData.__METADATA.penetratingPowerMultiplier = woundData.__METADATA.penetratingPowerMultiplier +
            (woundData.Ammo["penetrating_power_multiplier"] or 0)

        woundData.Ammo = nil
    end

    -- Armor
    if woundData.Armor ~= nil then
        -- Blah blah, do stuff here
        local armorData = woundData.Armor
        local boneCovered = armorData.Covers[woundData.Bone.Group] ~= nil
        local hasRequired = ArmorSearch(entity)

        if boneCovered and hasRequired and armorData.PenetratingPowerRequired > (woundData.Damage.PenetratingPower * woundData.__METADATA.penetratingPowerMultiplier) then
            woundData.__METADATA.damagePassthrough = woundData.__METADATA.damagePassthrough +
                (armorData.damagePassthrough or 0)

            woundData.__METADATA.ragdollPassthrough = woundData.__METADATA.ragdollPassthrough +
                (armorData.ragdollPassthrough or 0)

            woundData.__METADATA.isArmorProtected = true
            woundData.Armor = nil
        end
    end

    -- Wound effects
    for effectIndex, effectData in pairs(woundData.Effects) do
        if effectData.enabled ~= true then
            woundData.Effects[effectIndex] = nil
        end
    end

    -- Tick
    woundData.tick = function(entityData, woundId)
        local entityWound = entityData.wounds[woundId]
        local entityDataChanges = {}
        local entityWoundChanges = {}

        for effectIndex, effectData in pairs(entityWound.Effects) do
            local dataChanges, woundChanges = effectData.tick_function(entityData, entityWound)

            if dataChanges ~= nil then
                for i, v in pairs(dataChanges) do
                    if entityDataChanges[i] ~= nil then
                        error("Attempt to overwrite entity data change index " .. tostring(i))
                    else
                        entityDataChanges[i] = v
                    end
                end
            end

            if woundChanges ~= nil then
                for i, v in pairs(woundChanges) do
                    if entityWoundChanges[i] ~= nil then
                        error("Attempt to overwrite entity wound change index " .. tostring(i))
                    else
                        entityWoundChanges[i] = v
                    end
                end
            end
        end

        return entityDataChanges, entityWoundChanges
    end


    WoundedEntities[entity].wounds[#WoundedEntities[entity].wounds + 1] = woundData
end
