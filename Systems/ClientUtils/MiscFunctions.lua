---@diagnostic disable: err-nonstandard-symbol

---Gets the Nearested Ped to an Entity
---@diagnostic disable-next-line: undefined-doc-name
---@param referenceEntity Entity
---@param shouldBeDead ?boolean
---@diagnostic disable-next-line: undefined-doc-name
---@return Entity
function GetNearestPed(referenceEntity, shouldBeDead)
    local pCoords = GetEntityCoords(referenceEntity)
    local minDist = Config.Systems.MFunct.NPMinDist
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
    local minDist = Config.Systems.MFunct.NPMinDist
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

---Gets the Nearest Medical Vehicle (Standalone)
---@diagnostic disable-next-line: undefined-doc-name
---@param Object Entity
---@diagnostic disable-next-line: undefined-doc-name
---@return Entity Vehicle
function GetNearestMedicalVehicle(Object)
    local oCoords = GetEntityCoords(Object)

    local minDist = 10
    local rVehicle = nil

    for _,v in pairs(GetGamePool("CVehicle")) do
        Wait(0)
        local vehicleTable = RequestVehicle(GetEntityModel(v))
        if vehicleTable ~= nil then
            local sCoords = GetEntityCoords(v)
            local sDistance = #(oCoords - sCoords)

            if sDistance < minDist then
                minDist = sDistance
                rVehicle = v
            end
        end
    end

    return rVehicle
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

---Notifies the Client with Localized String
---@param IntMsg number
---@param Keys ?table
---@param Values ?table
function NLOCAL(IntMsg, Keys, Values)
    if Keys ~= nil and Values ~= nil then
        CF_NOTIFY(Localization(IntMsg, Keys, Values))
    else
        CF_NOTIFY(GetActiveLocalization()[IntMsg])
    end
end

---Get the Weapon Information from the Table Stored in the Sorting Dataset
---@param hash number Weapon Hash
---@return table|nil Data Nil or Contains Hash & Index
function GetWeaponInfo(hash)
    local h = hash
    local i = GDWeaponClasses[hash]
    if i == nil then
        return nil
    else
        local t = {
            Hash = h,
            Index = i
        }
        return t
    end
end

---Get the Weapon Information from the Table Stored in the Weapon Dataset
---@param hash number Weapon Hash
---@param info table|nil Weapon Info from GetWeaponInfo.
---@return table|nil Data Nil or Contains All The Weapon Data.
function GetWeaponData(hash, info)
    if info == nil then return nil end
    if info.Index == 0 then
        return GDWeaponG0[hash]
    elseif info.Index == 1 then
        return GDWeaponG1[hash]
    elseif info.Index == 2 then
        return GDWeaponG2[hash]
    elseif info.Index == 3 then
        return GDWeaponG3[hash]
    elseif info.Index == 4 then
        return GDWeaponG4[hash]
    elseif info.Index == 5 then
        return GDWeaponG5[hash]
    elseif info.Index == 6 then
        return GDWeaponG6[hash]
    elseif info.Index == 7 then
        return GDWeaponG7[hash]
    elseif info.Index == 8 then
        return GDWeaponG8[hash]
    elseif info.Index == 9 then
        return GDWeaponG9[hash]
    elseif info.Index == 10 then
        return GDWeaponG10[hash]
    elseif info.Index == 11 then
        return GDWeaponG11[hash]
    elseif info.Index == 12 then
        return GDWeaponG12[hash]
    elseif info.Index == 13 then
        return GDWeaponG13[hash]
    elseif info.Index == 14 then
        return GDWeaponG14[hash]
    elseif info.Index == 15 then
        return GDWeaponG15[hash]
    else
        return nil
    end
end

---Gets the Bone Data from the Table inside of Bones Dataset
---@param hitBone number Bone Index Number
---@return table|nil Data Nil if there is no bone, Bone Table and Hit Bone is there is.
function GetBoneData(hitBone)
    local table1 = GDBones[hitBone]
    if table1 == nil then
        return nil
    else
        local retTable = {
            BoneTable = table1,
            HitBone = hitBone,
        }
        return retTable
    end
end

---Gets the Armor Data from the Table inside of Armor Dataset
---@diagnostic disable-next-line: undefined-doc-name
---@param ped Entity Ped Entity
---@return table Data Body Armor and Helmet Armor Data
function GetArmorData(ped)
    local bodyarmorTable
    local helmetTable
    local ped_ARMOR = GetPedDrawableVariation(ped, 9)
    local ped_HELMET = GetPedPropIndex(ped, 0)

    -- GENDER CHECK
    if GetEntityModel(ped) == `mp_m_freemode_01` then
        bodyarmorTable = GDArmors.Male[ped_ARMOR]
        helmetTable = GDHelments.Male[ped_HELMET]
	elseif GetEntityModel(ped) == `mp_f_freemode_01` then
        bodyarmorTable = GDArmors.Female[ped_ARMOR]
        helmetTable = GDHelments.Female[ped_HELMET]
    end

    local ArmorTable = {
        Body = bodyarmorTable,
        Helmet = helmetTable
    }

    return ArmorTable
end

---Gets the Vehicle from the Standalone Dataset Vehicles
---@param VehicleHash number Vehicle Model Hash
---@return table Data Vehicle Data
function RequestVehicle(VehicleHash)
    return GDVehicles[VehicleHash]
end

---Gets Medical Item Data from the Standaloen Dataset Medical
---@param MedicalName string Medical Item Name
---@return table Data Medical Item Data
function RequestMedicalTable(MedicalName)
    return GDMedical[MedicalName]
end

---Unsure.
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@return table
function CreateMedicalTable(p1, p2, p3, p4)
    local rTable = {
        Model = p1,
        Model2 = p2,
        Name = p3,
        MedicalItems = p4,
    }

    return rTable
end

---Returns all Medical Items
---@return table MedicalItems
function RequestAllMedical()
    return GDMedical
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
    TriggerServerEvent('cr_GSW_9892719507210957_SETCULL', id, true)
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