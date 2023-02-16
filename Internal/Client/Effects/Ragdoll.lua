local function CalculateRagdollTime(damageData, boneGroup, armorData, woundName)
    local times = damageData.Times[boneGroup]
    local time = math.random(times[1], times[2])
    local armormulti = IsArmorActive_Ragdoll(armorData, boneGroup, woundName)

    print(armormulti)

    return time * armormulti
end

function DoRagdollToPed(ped, damageData, boneGroup, armorData, woundName)
    local t = CalculateRagdollTime(damageData, boneGroup, armorData, woundName)
    local rT = math.floor(t)

    SetPedToRagdoll(ped, rT, rT, 0, true, true, true)
    print("Ragdoll Time: " .. rT)
end
-----------------------------------------------------------------