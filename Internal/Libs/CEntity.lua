local trackedEntities = {}
local effectEntityData = {}
local extraEntityData = {}

---Ensures WEntity exists
---@param entity number
local function ensureWEntity(entity)
    if not trackedEntities[entity] then
        trackedEntities[entity] = {
            wounds = {},
            treatments = {},
            effectData = Utils.TableDeepCopy(effectEntityData),
            activeEffects = {},
            -- Metadata
            isPlayer = Utils.IsEntityPlayer(entity)
        }

        for i, v in pairs(Utils.TableDeepCopy(extraEntityData)) do
            trackedEntities[entity][i] = v
        end
    end
end

CEntity = {
    ---Get WEntity
    ---@param entity number
    ---@return table
    Get = function(entity)
        ensureWEntity(entity)

        return trackedEntities[entity]
    end,
    ---Get WEntity vitals
    ---@param entity number
    ---@return table
    GetVitals = function(entity)
        ensureWEntity(entity)

        return trackedEntities[entity].vitals
    end,
    ---Get WEntity wounds
    ---@param entity number
    ---@return table
    GetWounds = function(entity)
        ensureWEntity(entity)

        return trackedEntities[entity].wounds
    end,
    ---Get WEntity treatments
    ---@param entity number
    ---@return table
    GetTreatments = function(entity)
        ensureWEntity(entity)

        return trackedEntities[entity].treatments
    end,

    ---Add WEntity wound
    ---@param entity number
    ---@param woundData table
    ---@return table
    AddWound = function(entity, woundData)
        ensureWEntity(entity)

        table.insert(trackedEntities[entity].wounds, Utils.ProcessWoundData(entity, woundData))

        print(json.encode(trackedEntities))

        return trackedEntities[entity].wounds
    end,

    ---Appends data to entityData
    ---@param index string
    ---@param defaultValue any
    AppendData = function(index, defaultValue)
        extraEntityData[index] = defaultValue

        for _, entityData in pairs(trackedEntities) do
            entityData[index] = defaultValue
        end
    end,

    AddEffectData = function(entity, effectName, effectData)
        trackedEntities[entity].effectData[effectName] = effectData
    end,

    AddEffectActive = function(entity, effectName)
        trackedEntities[entity].activeEffects[effectName] = (trackedEntities[entity].activeEffects[effectName] or 0) + 1
    end,

    RemoveEffectActive = function(entity, effectName)
        if not trackedEntities[entity].activeEffects[effectName] then
            warn("Attempt to Remove Effect Active, effect was not active.")
        end
        trackedEntities[entity].activeEffects[effectName] = trackedEntities[entity].activeEffects[effectName] - 1
    end
}
