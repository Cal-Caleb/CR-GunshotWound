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

    for _,sPed in pairs(GetGamePool('CPed')) do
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

    for _,sPed in pairs(GetGamePool('CPed')) do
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

---Gets the UTC Time as a String.
---@return string
function GetLocalTimeString()
    local year, month, day, hour, minute, second = GetLocalTime()

    if hour < 10 then
        hour = '0' .. hour
    end
    if minute < 10 then
        minute = '0' .. minute
    end

    local st = day .. '/' .. month .. '/' .. year .. ' @ ' .. hour .. ':' .. minute .. ' UTC'
    return st
end

---Get Bone Index Information from Config
---@param boneGroup number
---@return table
function LookupBoneGroup(boneGroup)
    return Config.Systems.DetHand.BoneIndexerGroup[boneGroup]
end

---Get Weapon Index Information from Config
---@param weaponIndex number
---@return table
function LookupWeaponIndex(weaponIndex)
    return Config.Systems.DetHand.WeaponIndexerGroup[weaponIndex]
end

---Calls all Clients to kill Particle FX
---@param ParticlesTable table
function StopNetworkParticleFxLooped(ParticlesTable)
    return
    --TriggerServerEvent("GSW:SyncPTFXKill", ParticlesTable)
end

---Kill Particle FXs
---@param ParticlesTable table
function SNPFXL_SYNC(ParticlesTable)
    --[[if ParticlesTable == nil then return end
    for _,v in pairs(ParticlesTable) do
        StopParticleFxLooped(v, 0)
    end]]
end

---@diagnostic disable-next-line: undefined-doc-name
---@param Entity Entity
---@return integer NetworkID
function NetIDFromEntity(Entity)
    return NetworkGetNetworkIdFromEntity(Entity)
end

---Get the Network Id From an Entity.
---@diagnostic disable-next-line: undefined-doc-name
---@param Entity Entity
---@return integer NetworkID
function NetIdFromEntity(Entity)
    return NetworkGetNetworkIdFromEntity(Entity)
end

---Get the Entity from an Network ID.
---@param NetID integer
---@diagnostic disable-next-line: undefined-doc-name
---@return Entity Entity
function NetEntityFromID(NetID)
    return NetworkGetEntityFromNetworkId(NetID)
end

---Get the Entity from an Network ID.
---@param NetID integer
---@diagnostic disable-next-line: undefined-doc-name
---@return Entity Entity
function NetEntityFromId(NetID)
    return NetworkGetEntityFromNetworkId(NetID)
end

---Get Ground Coords at a Entitys Location
---@diagnostic disable-next-line: undefined-doc-name
---@param entity Entity
---@diagnostic disable-next-line: undefined-doc-name
---@return vector3 Position
function GetGroundCoordsAtEntity(entity)
    local EntityCoords = GetEntityCoords(entity)
    local r,GroundZ = GetGroundZFor_3dCoord(EntityCoords[1], EntityCoords[2], EntityCoords[3], false)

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
    RequestAnimSet(animationset)

    repeat
        Wait(0)
    until(HasAnimSetLoaded(animationset))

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

    for i=1, #Keys do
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
    for _,_ in pairs(tab) do i = i + 1 end
    return i
end




function GetArmorData(Entity)
    local returnTable = {}

    for i,_ in pairs(BoneGroups) do
        returnTable[i] = {}

        for i2,_ in pairs(Wounds) do
            returnTable[i][i2] = {1.0, 1.0}
        end
    end

    local entityModel = GetEntityModel(Entity)
    local isEntityMale = true

    if entityModel == `mp_f_freemode_01` then isEntityMale = false end

    for componenetId,componentData in pairs(Armors.Drawables) do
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
                            --print("Found Armor for Bone Group #" .. tostring(boneGroup) .. ", and Wound " .. tostring(woundName) .. ". Divider: " .. tostring(value))
                        end
                    end
                end
            end
        end
    end

    for propId,propData in pairs(Armors.Props) do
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
                            --print("Found Armor for Bone Group #" .. tostring(boneGroup) .. ", and Wound " .. tostring(woundName) .. ". Divider: " .. tostring(value))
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
                        --print("Found Armor for Bone Group #" .. tostring(boneGroup) .. ", and Wound " .. tostring(woundName) .. ". Divider: " .. tostring(value))
                    end
                end
            end
        end
    end

    return returnTable
end

function IsArmorActive(ArmorData, BoneGroup, WoundName)
    if ArmorData and ArmorData[BoneGroup] and ArmorData[BoneGroup][WoundName] then
        return ArmorData[BoneGroup][WoundName][1]
    else
        return false
    end
end

function IsArmorActive_Ragdoll(ArmorData, BoneGroup, WoundName)
    if ArmorData and ArmorData[BoneGroup] and ArmorData[BoneGroup][WoundName] then
        return ArmorData[BoneGroup][WoundName][2]
    else
        return false
    end
end