local trackedEntities = {}
local effectEntityData = {}

---Ensures WEntity exists
---@param entity number
local function ensureWEntity(entity)
    if not trackedEntities[entity] then
        trackedEntities[entity] = {
            wounds = {},
            treatments = {},
            effectData = effectEntityData
        }
    end
end

WEntity = {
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
    AppendEntityData = function(index, defaultValue)
        effectEntityData[index] = defaultValue

        for _, entityData in pairs(trackedEntities) do
            entityData.effectData[index] = defaultValue
        end
    end
}
