local function CalculateRagdollTime(ped, damageData, boneGroup, armorData, woundName, armorActive)
    local times = damageData.Times[boneGroup] or {1000, 1000}
    local time = math.random((times[1] or 1000), (times[2] or 1200))
    local armormulti = armorActive[2]

    return time * armormulti
end

function DoRagdollToPed(ped, damageData, boneGroup, armorData, woundName, armorActive)
	if armorActive == false then armorActive = {1.0, 1.0} end
    local t = CalculateRagdollTime(ped, damageData, boneGroup, armorData, woundName, armorActive)
    local rT = math.floor(t)

    SetPedToRagdoll(ped, rT, rT, 0, true, true, true)
end
-----------------------------------------------------------------