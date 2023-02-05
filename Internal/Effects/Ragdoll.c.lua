local __logh = "Effect-Ragdoll"

local function CalculateRagdollTime(wepData, boneGroup, armorData, armorActive)
    local weaponTime = wepData.Ragdoll.Times[boneGroup]*1000
    local armorMultiplier = armorData.RagdollTimeMultiplier

    if armorMultiplier == nil then
        armorMultiplier = 1.0
    end

    if armorActive == true then
        weaponTime = weaponTime * armorMultiplier
    end

    Log:hm("Duration: " .. weaponTime, __logh, 3)

    return weaponTime
end

function DoRagdollToPed(ped, wepData, boneData, armorData, armorActive, HitId)
    local t = CalculateRagdollTime(wepData, boneData.BoneTable.BoneGroup, armorData, armorActive)
    local rT = math.floor(t)

    SetPedToRagdoll(ped, rT, rT, 0, true, true, true)
end
-----------------------------------------------------------------