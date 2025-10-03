---@diagnostic disable: err-nonstandard-symbol

---Gets the Nearested Ped to an Entity
---@diagnostic disable-next-line: undefined-doc-name
---@param referenceEntity Entity
---@param shouldBeDead ?boolean
---@diagnostic disable-next-line: undefined-doc-name
---@return Entity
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

---Gets the Nearested Ped to an Entity
---@diagnostic disable-next-line: undefined-doc-name
---@param ignoredPed Entity
---@diagnostic disable-next-line: undefined-doc-name
---@param referenceCoords ?vector3
---@param shouldBeDead ?boolean
---@diagnostic disable-next-line: undefined-doc-name
---@return Entity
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

    return rPed
end

---@diagnostic disable-next-line: undefined-doc-name
---@param Entity Entity
---@return integer|nil NetworkID
function NetIDFromEntity(Entity)
    local r = NetworkGetNetworkIdFromEntity(Entity)
    if r == nil or r == 0 then return nil else return r end
end

---Get the Network Id From an Entity.
---@diagnostic disable-next-line: undefined-doc-name
---@param Entity Entity
---@return integer|nil NetworkID
function NetIdFromEntity(Entity)
    local r = NetworkGetNetworkIdFromEntity(Entity)
    if r == nil or r == 0 then return nil else return r end
end

---Get the Entity from an Network ID.
---@param NetID integer
---@diagnostic disable-next-line: undefined-doc-name
---@return Entity|nil Entity
function NetEntityFromID(NetID)
    local r = NetworkGetEntityFromNetworkId(NetID)
    if r == nil or r == 0 then return nil else return r end
end

---Get the Entity from an Network ID.
---@param NetID integer
---@diagnostic disable-next-line: undefined-doc-name
---@return Entity|nil Entity
function NetEntityFromId(NetID)
    local r = NetworkGetEntityFromNetworkId(NetID)
    if r == nil or r == 0 then return nil else return r end
end

---Get Ground Coords at a Entitys Location
---@diagnostic disable-next-line: undefined-doc-name
---@param entity Entity
---@diagnostic disable-next-line: undefined-doc-name
---@return vector3 Position
function GetGroundCoordsAtEntity(entity)
    local EntityCoords = GetEntityCoords(entity)
    local r, GroundZ = GetGroundZFor_3dCoord(EntityCoords[1], EntityCoords[2], EntityCoords[3], false)

    if r then
        return vector3(EntityCoords[1], EntityCoords[2], GroundZ)
    else
        return EntityCoords
    end
end

---Set Entities Walkstyle
---@diagnostic disable-next-line: undefined-doc-name
---@param entity Entity
---@param animationset string
function SetPedWalkStyle(entity, animationset)
    if GetPedMovementClipset(entity) == -650503762 then return end

    repeat
        Wait(0)
    until not IsPedRagdoll(entity)

    repeat
        Wait(0)
    until GetVehiclePedIsIn(entity) == 0

    RequestAnimSet(animationset)

    repeat
        Wait(0)
    until (HasAnimSetLoaded(animationset))

    SetPedMovementClipset(entity, animationset, 1.0)
end

---Set Player Drunk Screenshake Intensity
---@diagnostic disable-next-line: undefined-doc-name
---@param entity Entity
---@param intensity number
function SetPlayerDrunkShake(entity, intensity)
    if entity == PlayerPedId() and not IsEntityDead(entity) then
        ShakeGameplayCam('DRUNK_SHAKE', intensity)
    end
end

---Set Ped to Chanced Ragdoll with Variable Timings.
---@diagnostic disable-next-line: undefined-doc-name
---@param entity Entity
---@param chance number
---@param timings table
function SetPedChancedRagdoll(entity, chance, timings)
    if math.random(1, chance) == 1 then
        local RTime = math.random(timings[1], timings[2])

        SetPedToRagdoll(entity, RTime, RTime, 0, true, true, true)
    end
end

local __cache_al = nil
function GetActiveLocalization()
    if __cache_al == nil then
        __cache_al = Config.Systems.Localization[Config.Systems.Localization.Active]
    end

    return __cache_al
end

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

---Get Localization String
---@param Key integer Localization Number
---@param Keys table Localization Keys
---@param Values table Localization Values
---@return string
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

---Prints a Colored Message to the console.
---Colors:
---Red, Green, Yellow, Blue, Purple, White
---Dark blue, Dark Red, Dark Purple
---@param str string
---@param color string
function ColoredPrint(str, color)
    local clrstr = color:lower():gsub(" ", "_")
    local apndstr = ColorCodes[clrstr] or ""
    print(apndstr .. str)
end

---Set Entity to be Persistent throughout the Map
---@diagnostic disable-next-line: undefined-doc-name
---@param ped Entity The Entity to Set Persistent
function SetPedPersistent(ped)
    local id = PedToNet(ped)

    SetNetworkIdExistsOnAllMachines(id, true)
    SetNetworkIdCanMigrate(id, true)
    SetEntityAsMissionEntity(ped, true, true)

    TriggerServerEvent("CR-GunshotWound_EntityPersistent", id)
end

local OSTime = 0
---Get the OS Time in Seconds
---@return number Time in Seconds
function GetOSTime()
    return OSTime
end

---Set the OS Time in Seconds
---@param Time number in Seconds
function SetOSTime(Time)
    OSTime = Time
end

---Get the Count of a Table with a Non-Incrementing Indexer
---@param tab table
---@return number
function GetNITableCount(tab)
    local i = 0
    for _, _ in pairs(tab) do i = i + 1 end
    return i
end

function GetArmorData(Entity)
    local returnTable = {}
    local entityModel = GetEntityModel(Entity)
    local isEntityFreemode = false
    local isEntityMale = true
    local isAnyArmourApplied = false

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
                            if not returnTable[boneGroup] then returnTable[boneGroup] = {} end
                            if not returnTable[boneGroup][woundName] then returnTable[boneGroup][woundName] = {} end
                            if value and value[1] > (returnTable[boneGroup][woundName][1] or 0) then
                                returnTable[boneGroup][woundName] = value
                                isAnyArmourApplied = true
                                --print("1Found Armor for Bone Group #" .. tostring(boneGroup) .. ", and Wound " .. tostring(woundName) .. ". Divider: " .. tostring(value[1]))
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
                            if not returnTable[boneGroup] then returnTable[boneGroup] = {} end
                            if not returnTable[boneGroup][woundName] then returnTable[boneGroup][woundName] = {} end
                            if value and value[1] > (returnTable[boneGroup][woundName][1] or 0) then
                                returnTable[boneGroup][woundName] = value
                                isAnyArmourApplied = true
                                --print("2Found Armor for Bone Group #" .. tostring(boneGroup) .. ", and Wound " .. tostring(woundName) .. ". Divider: " .. tostring(value[1]))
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
                    if not returnTable[boneGroup] then returnTable[boneGroup] = {} end
                    if not returnTable[boneGroup][woundName] then returnTable[boneGroup][woundName] = {} end
                    if value and value[1] > (returnTable[boneGroup][woundName][1] or 0) then
                        returnTable[boneGroup][woundName] = value
                        isAnyArmourApplied = true
                        --print("3Found Armor for Bone Group #" .. tostring(boneGroup) .. ", and Wound " .. tostring(woundName) .. ". Divider: " .. tostring(value[1]))
                    end
                end
            end
        end
    end

    if isAnyArmourApplied == false and GetPedArmour(Entity) > 0 then
        local ArmorData = ConcealoedArmorGroup.ProtectsAgainst

        for boneGroup, protectionTable in pairs(ArmorData) do
            if protectionTable ~= nil then
                for woundName, value in pairs(protectionTable) do
                    if not returnTable[boneGroup] then returnTable[boneGroup] = {} end
                    if not returnTable[boneGroup][woundName] then returnTable[boneGroup][woundName] = {} end
                    if value and value[1] > (returnTable[boneGroup][woundName][1] or 0) then
                        returnTable[boneGroup][woundName] = value
                        --isAnyArmourApplied = true
                        --print("3Found Armor for Bone Group #" .. tostring(boneGroup) .. ", and Wound " .. tostring(woundName) .. ". Divider: " .. tostring(value[1]))
                    end
                end
            end
        end
    end

    return returnTable
end

function IsArmorActive(Entity, ArmorData, BoneGroup, WoundName)
    if ArmorData and ArmorData[BoneGroup] and ArmorData[BoneGroup][WoundName] then
        if GetPedArmour(Entity) > 0 then
            return ArmorData[BoneGroup][WoundName]
        else
            return false
        end
    else
        return false
    end
end

function IsArmorActive_Ragdoll(Entity, ArmorData, BoneGroup, WoundName)
    if ArmorData and ArmorData[BoneGroup] and ArmorData[BoneGroup][WoundName] then
        if GetPedArmour(Entity) > 0 then
            return ArmorData[BoneGroup][WoundName][2]
        else
            return false
        end
    else
        return false
    end
end

function GetAmmoData(shooterEntity, damageHash)
    return Ammos[GetPedAmmoTypeFromWeapon(shooterEntity, damageHash)]
end

local currentScreenOverlay = nil

function SetScreenOverlay(r, g, b, a, duration)
    if currentScreenOverlay ~= nil then
        local currentRGB = currentScreenOverlay.RGB
        if r > currentRGB.x and g > currentRGB.y and b > currentRGB.z and a > currentRGB.w then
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
                DrawRect(0.5, 0.5, 1.0, 1.0, RGB.x, RGB.y, RGB.z, RGB.w)
            end
        end
    end
end)


function NormalizeVector(vec)
    local length = math.sqrt(vec.x ^ 2 + vec.y ^ 2 + vec.z ^ 2)
    if length == 0 then
        return vec
    else
        return vector3(vec.x / length, vec.y / length, vec.z / length)
    end
end

function GetRandomChars(AmountOfChars)
    local str = ""
    for i = 1, AmountOfChars do
        local randomCode = math.random(65, 90)

        str = str .. string.char(randomCode)
    end

    return str
end

function GetRandomInts(AmountOfInts)
    local str = ""
    for i = 1, AmountOfInts do
        str = str .. math.random(0, 9)
    end

    return str
end
