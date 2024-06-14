WEntity = {
    trackedEntities = {},

    ---Ensures that a WEntity exists
    ---@param entity number
    ---@return boolean
    EnsureWEntity = function(entity)
        --[[
            returns true if the WEntity already existed, and false if it didnt exist.
        ]]

        if not WEntity.DoesWEntityExist(entity) then
            WEntity.New(entity)

            return false
        end

        return true
    end,

    ---Does WEntity Exist
    ---@param entity number
    ---@return boolean
    DoesWEntityExist = function(entity)
        if WEntity.trackedEntities[entity] then return true else return false end
    end,

    ---Create a new WEntity
    ---@param entity number
    New = function(entity)
        if Utils.DoesPlayerOwnEntity(entity) then
            warn("Attempt to write new WoundedEntity that the client does not own")
            return
        end

        if WEntity.DoesWoundedEntityExist(entity) then
            warn("Attempt to write new WoundedEntity that already exists")
            return
        end

        WEntity.trackedEntities[entity] = {
            data = {
                wounds = {},
                treatments = {},

                -- TODO: Default vitals
                vitals = {
                    hr = 0,
                    bp = { 0, 0 },
                    rr = 0,
                    sp02 = 0.0,
                    -- kinda not vitals but for org
                    painLevel = 0.0,          -- 0.0 - 1.0
                    consciousnessLevel = 0.0, -- 0.0 - 1.0
                    bloodLevel = 0,
                }
            },
            functs = {
                ---Register a new wound
                ---@param self self
                ---@param woundData table
                NewWound = function(self, woundData)
                    table.insert(self.data.wounds, Utils.ProcessWoundData(self.metadata.entity, woundData))
                end
            },
            metadata = {
                entity = entity
            }
        }
    end,

    ---Get a WEntity
    ---@param entity number
    ---@return table?
    Get = function(entity)
        return WEntity.trackedEntities[entity]
    end,

    ---Overwrite a WEntity
    ---@param entity number
    ---@param overwriteData table
    Set = function(entity, overwriteData)
        if Utils.DoesPlayerOwnEntity(entity) then
            warn("Attempt to write new WoundedEntity that the client does not own")
            return
        end

        WEntity.trackedEntities[entity] = overwriteData
    end
}
