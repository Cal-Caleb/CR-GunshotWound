--- Gets the nearest pedestrian entity to the reference entity.
---@param referenceEntity number The entity ID to use as reference.
---@return number|nil The entity ID of the nearest pedestrian, or nil if none found.
function GetNearestPed(referenceEntity)
    local pCoords = GetEntityCoords(referenceEntity)
    local minDist = Config.System.MinimumPedInteractionDistance
    local rPed = nil

    for _, sPed in pairs(GetGamePool('CPed')) do
        if sPed ~= referenceEntity then
            local sCoords = GetEntityCoords(sPed)
            local sDistance = #(pCoords - sCoords)

            if sDistance < minDist then
                minDist = sDistance
                rPed = sPed
            end
        end
    end

    return rPed
end

--- Gets the nearest pedestrian entity to the specified coordinates.
---@param ignoredPed number The entity ID to ignore (optional).
---@param referenceCoords vector3 Optional. The coordinates to use as reference.
---@return number|nil The entity ID of the nearest pedestrian, or nil if none found.
function GetNearestPedToCoords(ignoredPed, referenceCoords)
    local pCoords = referenceCoords or GetEntityCoords(ignoredPed)
    local minDist = Config.System.MinimumPedInteractionDistance
    local rPed = nil

    for _, sPed in pairs(GetGamePool('CPed')) do
        if sPed ~= ignoredPed then
            local sCoords = GetEntityCoords(sPed)
            local sDistance = #(pCoords - sCoords)

            if sDistance < minDist then
                minDist = sDistance
                rPed = sPed
            end
        end
    end

    return rPed
end

--- Retrieves the network ID of an entity.
---@param Entity number The entity ID.
---@return number|nil The network ID of the entity, or nil if not found.
function NetIDFromEntity(Entity)
    local r = NetworkGetNetworkIdFromEntity(Entity)
    if r == 0 then return nil else return r end
end

--- Retrieves the network ID of an entity.
---@param Entity number The entity ID.
---@return number|nil The network ID of the entity, or nil if not found.
function NetIdFromEntity(Entity)
    local r = NetworkGetNetworkIdFromEntity(Entity)
    if r == 0 then return nil else return r end
end

--- Retrieves the entity corresponding to a network ID.
---@param NetID number The network ID.
---@return number|nil The entity ID corresponding to the network ID, or nil if not found.
function NetEntityFromID(NetID)
    local r = NetworkGetEntityFromNetworkId(NetID)
    if r == 0 then return nil else return r end
end

--- Retrieves the entity corresponding to a network ID.
---@param NetID number The network ID.
---@return number|nil The entity ID corresponding to the network ID, or nil if not found.
function NetEntityFromId(NetID)
    local r = NetworkGetEntityFromNetworkId(NetID)
    if r == 0 then return nil else return r end
end

--- Gets the ground coordinates at the entity's position.
---@param entity number The entity ID.
---@return vector3 The ground coordinates at the entity's position.
function GetGroundCoordsAtEntity(entity)
    local EntityCoords = GetEntityCoords(entity)
    local r, GroundZ = GetGroundZFor_3dCoord(EntityCoords[1], EntityCoords[2], EntityCoords[3], false)

    if r then
        return vector3(EntityCoords[1], EntityCoords[2], GroundZ)
    else
        return EntityCoords
    end
end

--- Makes a pedestrian entity persistent in the network.
---@param ped number The entity ID of the pedestrian.
function SetPedPersistent(ped)
    local id = PedToNet(ped)

    SetNetworkIdExistsOnAllMachines(id, true)
    SetNetworkIdCanMigrate(id, true)
    SetEntityAsMissionEntity(ped, true, true)

    TriggerServerEvent("CR-GunshotWound_EntityPersistent", id)
end

--- Normalizes a vector.
---@param vec vector3 The vector to normalize.
---@return vector3 The normalized vector.
function NormalizeVector(vec)
    local length = math.sqrt(vec.x ^ 2 + vec.y ^ 2 + vec.z ^ 2)
    if length == 0 then
        return vec
    else
        return vector3(vec.x / length, vec.y / length, vec.z / length)
    end
end

--- Generates a string of random characters.
---@param AmountOfChars number The number of characters to generate.
---@return string The random string.
function GetRandomChars(AmountOfChars)
    local str = ""
    for i = 1, AmountOfChars do
        local randomCode = math.random(65, 90)

        str = str .. string.char(randomCode)
    end

    return str
end

--- Generates a string of random integers.
---@param AmountOfInts number The number of integers to generate.
---@return string The random string of integers.
function GetRandomInts(AmountOfInts)
    local str = ""
    for i = 1, AmountOfInts do
        str = str .. math.random(0, 9)
    end

    return str
end

--- Sets the state of an entity.
---@param entity number The entity ID.
---@param state string The state key.
---@param value any The state value.
function SetEntityState(entity, state, value)
    if not entity or not state then
        error("Invalid parameters provided to SetEntityState")
    end

    local entityState = Entity(entity).state.GSW or {}
    entityState[state] = value
    Entity(entity).state.GSW = entityState
end

--- Retrieves the state of an entity.
---@param entity number The entity ID.
---@param state string The state key.
---@return any The state value, or nil if not found.
function GetEntityState(entity, state)
    if not entity or not state then
        error("Invalid parameters provided to GetEntityState")
    end

    local entityState = Entity(entity).state.GSW
    return entityState and entityState[state]
end

--- Appends a value to the state of an entity.
---@param entity number The entity ID.
---@param state string The state key.
---@param appendValue any The value to append.
function AppendEntityState(entity, state, appendValue)
    if not entity or not state or not appendValue then
        error("Invalid parameters provided to AppendEntityState")
    end

    local entityState = Entity(entity).state.GSW or {}
    entityState[state] = entityState[state] or {}
    entityState[state][#entityState[state] + 1] = appendValue
    Entity(entity).state.GSW = entityState
end

--- Sets the table's count function to a slower version using pairs iterator.
---@param tabl table The table to modify.
function SetTableSlowCount(tabl)
    local slowCountMeta = {
        __len = function(tbl)
            local count = 0
            for _, _ in pairs(tbl) do
                count = count + 1
            end
            return count
        end
    }

    setmetatable(tabl, slowCountMeta)
end

--- Deep copy a table
---@param tabl table
---@return table
function DeepCopyTable(tabl)
    local dc_tabl = {}

    for i, v in pairs(tabl) do
        if type(v) == "table" then
            dc_tabl[i] = DeepCopyTable(v)
        else
            dc_tabl[i] = v
        end
    end

    return dc_tabl
end

function ContainsValue(tabl, value)
    for _, v in pairs(tabl) do
        if v == value then
            return true
        end
    end

    return false
end

function ArmorSearch(entity, requiresTable)
    local entityModel = GetEntityModel(entity)
    local eupSearch

    if entityModel == `mp_m_freemode_01` then
        eupSearch = requiresTable.EUP.Male
    elseif entityModel == `mp_f_freemode_01` then
        eupSearch = requiresTable.EUP.Female
    elseif ContainsValue(requiresTable.PED, entityModel) then
        return true
    end

    if eupSearch ~= nil then
        for componentId, eupIds in pairs(eupSearch) do
            local equipedEupId = GetPedDrawableVariation(entity, componentId)

            if ContainsValue(eupIds, equipedEupId) then
                return true
            end
        end
    end

    return false
end
