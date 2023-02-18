local function CalculateRagdollTime(damageData, boneGroup, armorData, woundName)
    local times = damageData.Times[boneGroup] or {1000, 1000}
    local time = math.random((times[1] or 1000), (times[2] or 1000))
    local armormulti = IsArmorActive_Ragdoll(armorData, boneGroup, woundName)

    return time * armormulti
end

function DoRagdollToPed(ped, damageData, boneGroup, armorData, woundName)
    local t = CalculateRagdollTime(damageData, boneGroup, armorData, woundName)
    local rT = math.floor(t)

    SetPedToRagdoll(ped, rT, rT, 0, true, true, true)
end
-----------------------------------------------------------------