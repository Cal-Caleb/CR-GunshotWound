--#region WEntityFuncts
local WEntityFuncts = {}

---Instance method to register a new wound
---@param self table
---@param woundData table
function WEntityFuncts:NewWound(woundData)
    table.insert(self.wounds, Utils.ProcessWoundData(self.entity, woundData))
end

---Instance method to get entity vitals
---@return table
function WEntityFuncts:GetVitals()
    return self.vitals
end

---Instance method to update entity vitals
---@param self table
---@param newVitals table
function WEntityFuncts:SetVitals(newVitals)
    self.vitals = newVitals
end

--#endregion

--#region WEntity
WEntity = {}
WEntity.__index = WEntity
WEntity.trackedEntities = {}

---WEntity Constructor
---@param entity number
---@return table?
function WEntity.New(entity)
    local self = setmetatable({}, WEntity)

    if Utils.DoesPlayerOwnEntity(entity) then
        warn("Attempt to write new WoundedEntity that the client does not own")
        return nil
    end

    self.entity = entity
    self.wounds = {}
    self.treatments = {}
    self.vitals = {
        hr = 0,
        bp = { 0, 0 },
        rr = 0,
        sp02 = 0.0,               -- 0.0 - 1.0
        painLevel = 0.0,          -- 0.0 - 1.0
        consciousnessLevel = 0.0, -- 0.0 - 1.0
        bloodLevel = 0
    }

    setmetatable(self, { __index = WEntityFuncts })
    WEntity.trackedEntities[entity] = self
    return self
end

---Ensure WEntity exists
---@param entity number
---@return boolean, table?
function WEntity.Ensure(entity)
    if not WEntity.Exists(entity) then
        local wEntity = WEntity.New(entity)

        return false, wEntity
    end
    return true, WEntity.Get(entity)
end

---Does WEntity exist
---@param entity number
---@return boolean
function WEntity.Exists(entity)
    return WEntity.trackedEntities[entity] ~= nil
end

---Get WEntity Object
---@param entity number
---@return table
function WEntity.Get(entity)
    return WEntity.trackedEntities[entity]
end

--#endregion
