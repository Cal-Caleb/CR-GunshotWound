--- Gets the nearest pedestrian entity to the reference entity.
---@param referenceEntity number The entity ID to use as reference.
---@param shouldBeDead boolean Optional. Whether the pedestrian should be dead. Default is false.
---@return number|nil The entity ID of the nearest pedestrian, or nil if none found.
function GetNearestPed(referenceEntity, shouldBeDead)
    local pCoords = GetEntityCoords(referenceEntity)
    local minDist = Config.System.MinimumPedInteractionDistance
    local rPed = nil

    shouldBeDead = shouldBeDead or false

    for _, sPed in pairs(GetGamePool('CPed')) do
        if sPed ~= referenceEntity and ((shouldBeDead and IsEntityDead(sPed)) or not shouldBeDead) then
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
---@param shouldBeDead boolean Optional. Whether the pedestrian should be dead. Default is false.
---@return number|nil The entity ID of the nearest pedestrian, or nil if none found.
function GetNearestPedToCoords(ignoredPed, referenceCoords, shouldBeDead)
    local pCoords = referenceCoords or GetEntityCoords(ignoredPed)
    local minDist = Config.System.MinimumPedInteractionDistance
    local rPed = nil

    shouldBeDead = shouldBeDead or false

    for _, sPed in pairs(GetGamePool('CPed')) do
        if sPed ~= ignoredPed and ((shouldBeDead and IsEntityDead(sPed)) or not shouldBeDead) then
            local sCoords = GetEntityCoords(sPed)
            local sDistance = #(pCoords - sCoords)

            if sDistance < minDist then
                minDist = sDistance
                rPed = sPed
            end
        end
    end

    return rPed|nil
end

--- Retrieves the network ID of an entity.
---@param Entity number The entity ID.
---@return number|nil The network ID of the entity, or nil if not found.
function NetIDFromEntity(Entity)
    local r = NetworkGetNetworkIdFromEntity(Entity)
    if r == nil or r == 0 then return nil else return r end
end

--- Retrieves the network ID of an entity.
---@param Entity number The entity ID.
---@return number|nil The network ID of the entity, or nil if not found.
function NetIdFromEntity(Entity)
    local r = NetworkGetNetworkIdFromEntity(Entity)
    if r == nil or r == 0 then return nil else return r end
end

--- Retrieves the entity corresponding to a network ID.
---@param NetID number The network ID.
---@return number|nil The entity ID corresponding to the network ID, or nil if not found.
function NetEntityFromID(NetID)
    local r = NetworkGetEntityFromNetworkId(NetID)
    if r == nil or r == 0 then return nil else return r end
end

--- Retrieves the entity corresponding to a network ID.
---@param NetID number The network ID.
---@return number|nil The entity ID corresponding to the network ID, or nil if not found.
function NetEntityFromId(NetID)
    local r = NetworkGetEntityFromNetworkId(NetID)
    if r == nil or r == 0 then return nil else return r end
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

--- Sets the walk style of a pedestrian entity.
---@param entity number The entity ID.
---@param animationset string The name of the animation set.
function SetPedWalkStyle(entity, animationset)
    if GetPedMovementClipset(entity) == -650503762 then return end

    repeat
        Wait(0)
    until not IsPedRagdoll(entity)

    repeat
        Wait(0)
    until GetVehiclePedIsIn(entity, false) == 0

    RequestAnimSet(animationset)

    repeat
        Wait(0)
    until (HasAnimSetLoaded(animationset))

    SetPedMovementClipset(entity, animationset, 1.0)
end

--- Sets the player's screen shake effect if they are alive.
---@param entity number The entity ID of the player.
---@param intensity number The intensity of the screen shake effect.
function SetPlayerDrunkShake(entity, intensity)
    if entity == PlayerPedId() and not IsEntityDead(entity) then
        ShakeGameplayCam('DRUNK_SHAKE', intensity)
    end
end

--- Sets the chance for a pedestrian entity to go into ragdoll state.
---@param entity number The entity ID of the pedestrian.
---@param chance number The chance (1 in X) for the pedestrian to go into ragdoll state.
---@param timings table The range of ragdoll duration (min and max) in milliseconds.
function SetPedChancedRagdoll(entity, chance, timings)
    if math.random(1, chance) == 1 then
        local RTime = math.random(timings[1], timings[2])

        SetPedToRagdoll(entity, RTime, RTime, 0, true, true, true)
    end
end

local __cache_al = nil
--- Gets the active localization data.
---@return table The active localization data.
function GetActiveLocalization()
    if __cache_al == nil then
        __cache_al = Config.Systems.Localization[Config.Systems.Localization.Active]
    end

    return __cache_al
end

--- Localizes a string using the active localization data.
---@param String string The string to localize.
---@param Keys table The keys to replace in the string.
---@param Values table The values to replace with.
---@return string The localized string.
function Localize(String, Keys, Values)
    local wString = String

    for i = 1, #Keys do
        local cKey = "{" .. Keys[i] .. "}"
        local cValue = Values[i]
        local toReplace

        if type(cValue) == "string" then
            toReplace = cValue
        elseif type(cValue) == "number" then
            toReplace = GetActiveLocalization()[Values[i]]
        end

        wString = string.gsub(wString, cKey, toReplace)
    end

    return wString
end

--- Localizes a string using the active localization data.
---@param Key string The string key to localize.
---@param Keys table The keys to replace in the string.
---@param Values table The values to replace with.
---@return string The localized string.
function Localization(Key, Keys, Values)
    local str = GetActiveLocalization()[Key]

    if #Keys > 0 then
        str = Localize(str, Keys, Values)
    end

    return str
end

local ColorCodes = {
    ["red"] = "^1",
    ["green"] = "^2",
    ["yellow"] = "^3",
    ["blue"] = "^5",
    ["purple"] = "^6",
    ["white"] = "^7",
    ["dark_blue"] = "^4",
    ["dark_red"] = "^8",
    ["dark_purple"] = "^9"
}

--- Retrieves a colored message to the console.
---@param str string The message string.
---@param color string The color of the message.
function ColoredSLog(str, color)
    local clrstr = color:lower():gsub(" ", "_")
    local apndstr = ColorCodes[clrstr] or ""
    SLog(apndstr .. str)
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

local OSTime = 0
--- Retrieves the OS time in seconds.
---@return number The OS time in seconds.
function GetOSTime()
    return OSTime
end

--- Sets the OS time in seconds.
---@param Time number The time to set in seconds.
function SetOSTime(Time)
    OSTime = Time
end

--- Retrieves the count of a table with a non-incrementing indexer.
---@param tab table The table to count.
---@return number The count of the table.
---@deprecated
function GetNITableCount(tab)
    local i = 0
    for _, _ in pairs(tab) do i = i + 1 end
    return i
end

--- Retrieves armor data for a given entity.
---@param Entity number The entity ID.
---@return table The armor data.
function GetArmorData(Entity)
    local returnTable = {}

    for i, _ in pairs(BoneGroups) do
        returnTable[i] = {}

        for i2, _ in pairs(Wounds) do
            returnTable[i][i2] = { 1.0, 1.0 }
        end
    end

    local entityModel = GetEntityModel(Entity)
    local isEntityFreemode = false
    local isEntityMale = true

    if entityModel == `mp_f_freemode_01` then isEntityMale = false end
    if entityModel == `mp_m_freemode_01` or entityModel == `mp_f_freemode_01` then isEntityFreemode = true end

    if isEntityFreemode then
        for componenetId, componentData in pairs(Armors.Drawables) do
            local entityDrawable = GetPedDrawableVariation(Entity, componenetId)
            local dataTable

            if isEntityMale then dataTable = componentData.Male else dataTable = componentData.Female end

            local armorData = dataTable[entityDrawable]

            if armorData ~= nil then
                armorData = armorData.ProtectsAgainst
                for boneGroup, protectionTable in pairs(armorData) do
                    if protectionTable ~= nil then
                        for woundName, value in pairs(protectionTable) do
                            if value and value[1] > returnTable[boneGroup][woundName][1] then
                                returnTable[boneGroup][woundName] = value
                                SLog("Found Armor for Bone Group #" ..
                                    tostring(boneGroup) ..
                                    ", and Wound " .. tostring(woundName) .. ". Divider: " .. tostring(value[1]))
                            end
                        end
                    end
                end
            end
        end

        for propId, propData in pairs(Armors.Props) do
            local entityProp = GetPedPropIndex(Entity, propId)
            local dataTable

            if isEntityMale then dataTable = propData.Male else dataTable = propData.Female end

            local armorData = dataTable[entityProp]

            if armorData ~= nil then
                armorData = armorData.ProtectsAgainst
                for boneGroup, protectionTable in pairs(armorData) do
                    if protectionTable ~= nil then
                        for woundName, value in pairs(protectionTable) do
                            if value and value[1] > returnTable[boneGroup][woundName][1] then
                                returnTable[boneGroup][woundName] = value
                                SLog("Found Armor for Bone Group #" ..
                                    tostring(boneGroup) ..
                                    ", and Wound " .. tostring(woundName) .. ". Divider: " .. tostring(value[1]))
                            end
                        end
                    end
                end
            end
        end
    end

    local pedArmorData = Armors.Peds[entityModel]

    if pedArmorData ~= nil then
        pedArmorData = pedArmorData.ProtectsAgainst
        for boneGroup, protectionTable in pairs(pedArmorData) do
            if protectionTable ~= nil then
                for woundName, value in pairs(protectionTable) do
                    if value and value[1] > returnTable[boneGroup][woundName][1] then
                        returnTable[boneGroup][woundName] = value
                        SLog("Found Armor for Bone Group #" ..
                            tostring(boneGroup) ..
                            ", and Wound " .. tostring(woundName) .. ". Divider: " .. tostring(value[1]))
                    end
                end
            end
        end
    end

    return returnTable
end

--- Checks if armor is active for a specific bone group and wound type.
---@param ArmorData table The armor data.
---@param BoneGroup number The bone group ID.
---@param WoundName string The name of the wound.
---@return number|boolean The armor damage multiplier if active, otherwise false.
function IsArmorActive(ArmorData, BoneGroup, WoundName)
    if ArmorData and ArmorData[BoneGroup] and ArmorData[BoneGroup][WoundName] then
        return ArmorData[BoneGroup][WoundName][1]
    else
        return false
    end
end

--- Checks if armor is active for a specific bone group and wound type.
---@param ArmorData table The armor data.
---@param BoneGroup number The bone group ID.
---@param WoundName string The name of the wound.
---@return number|boolean The armor ragdoll effect multiplier if active, otherwise false.
function IsArmorActive_Ragdoll(ArmorData, BoneGroup, WoundName)
    if ArmorData and ArmorData[BoneGroup] and ArmorData[BoneGroup][WoundName] then
        return ArmorData[BoneGroup][WoundName][2]
    else
        return false
    end
end

--- Retrieves ammo data for a given shooter entity and weapon hash.
---@param shooterEntity number The entity ID of the shooter.
---@param damageHash number The damage hash of the weapon.
---@return table The ammo data.
function GetAmmoData(shooterEntity, damageHash)
    return Ammos[GetPedAmmoTypeFromWeapon(shooterEntity, damageHash)]
end

local currentScreenOverlay = nil
--- Sets a screen overlay effect.
---@param r number The red component of the color.
---@param g number The green component of the color.
---@param b number The blue component of the color.
---@param a number The alpha component of the color.
---@param duration number The duration of the effect in milliseconds.
function SetScreenOverlay(r, g, b, a, duration)
    if currentScreenOverlay ~= nil then
        local currentRGB = currentScreenOverlay.RGB
        if r > currentRGB[1] and g > currentRGB[2] and b > currentRGB[3] and a > currentRGB[4] then
            return
        end
    end

    currentScreenOverlay = {
        RGB = vector4(r, g, b, a),
        EndTime = GetGameTimer() + duration
    }
end

Citizen.CreateThread(function()
    while true do
        Wait(0)

        if currentScreenOverlay ~= nil then
            local RGB = currentScreenOverlay.RGB
            local endTime = currentScreenOverlay.EndTime

            if GetGameTimer() >= endTime then
                currentScreenOverlay = nil
            else
                DrawRect(0.0, 0.0, 5.0, 5.0, RGB[1], RGB[2], RGB[3], RGB[4])
            end
        end
    end
end)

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
