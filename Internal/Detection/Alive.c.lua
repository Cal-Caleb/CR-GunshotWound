local __config = Config.Systems.DetHand
local __loghdr = "Executor"

local __cache_WeaponInfo = nil
local __cache_WeaponData = nil
local __cache_r_WeaponHash = nil
local __cache_BoneData = nil
local __cache_r_Bone = nil

---Gets the Distance between 2 entities using vector math.
---@diagnostic disable-next-line: undefined-doc-name
---@param p1 Entity Entity #1
---@diagnostic disable-next-line: undefined-doc-name
---@param p2 Entity Entity #2
---@param p3 boolean Include Z
---@return integer distance
local function GetDistanceBetweenEntities(p1, p2, p3)

    local coords1 = GetEntityCoords(p1)
    local coords2 = GetEntityCoords(p2)
    local distance = #(coords1 - coords2)

    return distance
end

---Gets the Appropiate System Handler for a Hit
---0 = Invalid
---1 = Player
---2 = AI
---@diagnostic disable-next-line: undefined-doc-name
---@param p1 Entity Entity
---@return integer Handler
local function GetAppropiateSystemHandler(p1)
    local isAPlayer = IsPedAPlayer(p1)
    local plrPed = PlayerPedId()
    local retVal = 0

    if isAPlayer == 1 then
        if p1 == plrPed then
            retVal = 1
        end
    else
        if NetworkGetEntityOwner(p1) == PlayerId() and p1 ~= plrPed and IsEntityAPed(p1) == 1 then
            retVal = 2
        end
    end

    return retVal
end

---Initiate a Hit on a Entity
---@diagnostic disable-next-line: undefined-doc-name
---@param victimPed Entity Entity Hit
---@param weaponUsed integer Weapon Hash that was used
---@param shootingDistance integer Distance between the shooter and the victim
---@param usePlayerHandler integer System Handler ID
---@param iFound boolean If impact coords were found
---@diagnostic disable-next-line: undefined-doc-name
---@param localizedHitCoords vector3 Impact coords
---@param hitBone integer Bone index that was hit
---@param victimState table Statebag of the victim
function InitHit(victimPed, weaponUsed, shootingDistance, usePlayerHandler, iFound, localizedHitCoords, hitBone, victimState)
    if weaponUsed == -842959696 then
        Log:hm("Corrupted Weapon Hash Utilized.", __loghdr, 1)
        return
    end

    -- Check if Weapon is Nil, or Player Handler is Invalid. --
    if usePlayerHandler == 0 or weaponUsed == 0 then
        Log:hm("Ped belongs to another player.", __loghdr, 2)
        return
    end

    -- Check State Bags --
    if victimState.gsIsSet == nil or victimState.gsIsSet == false then
        FreshStateBag(victimPed)
    end

    -- Fetch and Setup Variables --
    local registryData = {
        Ped = victimPed,
        Distance = shootingDistance
    }
    local weaponInfo
    local weaponData
    local boneData
    local armorData = GetArmorData(victimPed)
    -- For Hit Debug
    local wi_used_cache = false
    local wd_used_cache = false
    local bd_used_cache = false

    if __cache_r_WeaponHash == nil or __cache_r_WeaponHash ~= weaponUsed then
        weaponInfo = GetWeaponInfo(weaponUsed)
        weaponData = GetWeaponData(weaponUsed, weaponInfo)

        __cache_r_WeaponHash = weaponUsed
        __cache_WeaponInfo = weaponInfo
        __cache_WeaponData = weaponData
    else
        weaponInfo = __cache_WeaponInfo
        weaponData = __cache_WeaponData

        wi_used_cache = true
        wd_used_cache = true
    end

    if __cache_r_Bone == nil or __cache_r_Bone ~= hitBone then
        boneData = GetBoneData(hitBone)

        __cache_r_Bone = hitBone
        __cache_BoneData = boneData
    else
        boneData = __cache_BoneData

        bd_used_cache = true
    end

    -- Check Datasets arent Nil --
    if weaponInfo == nil or weaponData == nil or boneData == nil then
        if weaponInfo == nil then
            Log:hm("Weapon Info for Hash " .. weaponUsed .. " does not exist.", __loghdr, 0)
        end
        if weaponData == nil then
            Log:hm("Weapon Data for Hash " .. weaponUsed .. " does not exist.", __loghdr, 0)
        end
        if boneData == nil then
            Log:hm("Bone Data for Hash " .. hitBone .. " does not exist.", __loghdr, 0)
        end
        return
    end

    -- Check if Impact Coords were found
    -- And Check if Weapons Index Has a Impact Coord Requirement
    if not iFound and __config.WeaponIndexerGroup[weaponInfo.Index].ShouldHaveImpact then
        localizedHitCoords = vector3(0.0, 0.0, -0.06)
    end

    -- Check Against Overflow --
    if(((weaponInfo.Index == 11 or weaponInfo.Index == 12 or weaponInfo.Index == 15) and math.random(1, 10) == 1) or (weaponInfo.Index ~= 15 and weaponInfo.Index ~= 12 and weaponInfo.Index ~= 11)) then
        -- Init Hit
        local HitId = Hit:New()

        -- Update Hit with Current Data
        if usePlayerHandler == 1 then
            Hit:Update(HitId, "Victim_Player", true)
        else
            Hit:Update(HitId, "Victim_Player", false)
        end
        Hit:UpdateMultiple(HitId, {
            ["Victim_Entity"] = victimPed,
            ["Victim_Statebag"] = victimState,
            ["Weapon_UsedHash"] = weaponUsed,
            ["Weapon_Distance"] = shootingDistance,
            ["Impact_Found"] = iFound,
            ["Impact_Coords"] = localizedHitCoords,
            ["Impact_Bone"] = hitBone,
            ["Data_WeaponInfo"] = weaponInfo,
            ["Data_WeaponData"] = weaponData,
            ["Data_BoneData"] = boneData,
            ["Data_ArmorData"] = armorData,
            ["Used_Cache_WeaponInfo"] = wi_used_cache,
            ["Used_Cache_WeaponData"] = wd_used_cache,
            ["Used_Cache_BoneData"] = bd_used_cache,
        })

        Networking:Hit({
            ["HitID"] = HitId,
            ["Victim_Entity"] = victimPed or -255,
            ["Victim_Statebag"] = victimState or -255,
            ["Weapon_UsedHash"] = weaponUsed or -255,
            ["Weapon_Distance"] = shootingDistance or -255,
            ["Impact_Found"] = iFound or -255,
            ["Impact_Coords"] = localizedHitCoords or -255,
            ["Impact_Bone"] = hitBone or -255,
            ["Data_WeaponInfo"] = weaponInfo or -255,
            ["Data_WeaponData"] = weaponData or -255,
            ["Data_BoneData"] = boneData or -255,
            ["Data_ArmorData"] = armorData or -255,
            ["Used_Cache_WeaponInfo"] = wi_used_cache or -255,
            ["Used_Cache_WeaponData"] = wd_used_cache or -255,
            ["Used_Cache_BoneData"] = bd_used_cache or -255,
        })

        -- Init Handler with Data
        InitHandler(registryData, weaponInfo, weaponData, boneData, localizedHitCoords, armorData, HitId)
    else
        Log:hm("Terminated Hit due to Net Overflow", __loghdr, 1)

        Networking:NetworkOverflow(weaponInfo)
    end
end

function ExternalExecHit(victim, shooter, weapon)
    local victimPed = victim
    local shooterPed = shooter
    local weaponUsed = weapon
    local shootingDistance = GetDistanceBetweenEntities(shooterPed, victimPed, true)
    local usePlayerHandler = GetAppropiateSystemHandler(victimPed)
    local iFound, impactCoords = GetPedLastWeaponImpactCoord(shooterPed)
    local localizedHitCoords = GetOffsetFromEntityGivenWorldCoords(victimPed, impactCoords[1], impactCoords[2], impactCoords[3])
    local _, hitBone = GetPedLastDamageBone(victimPed)
    local victimState = Entity(victimPed).state

    InitHit(victimPed, weaponUsed, shootingDistance, usePlayerHandler, iFound, localizedHitCoords, hitBone, victimState)
end

AddEventHandler('gameEventTriggered', function (name, args)
    if name == 'CEventNetworkEntityDamage' then
        local victimPed
        local shooterPed
        local weaponUsed

        if GetGameBuildNumber() >= 2189 then
            victimPed = args[1]
            shooterPed = args[2]
            weaponUsed = args[7]
        else
            victimPed = args[1]
            shooterPed = args[2]
            weaponUsed = args[5]
        end
        ExternalExecHit(victimPed, shooterPed, weaponUsed)
    end
end)