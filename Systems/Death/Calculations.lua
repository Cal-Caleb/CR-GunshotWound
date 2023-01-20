local __config = Config.Systems.DeathSys

function CalculateSeverities(p1, p2)
    local r1 = LookupBoneGroup(p1).WoundSeverity
    local r2 = LookupWeaponIndex(p2).WoundSeverityMultiplier
    return r1, r2
end

function GetRevivalChances(ped)
    local entState = Entity(ped).state
    local TimeOfDeath = entState.dsTOD
    local BloodLost = entState.eblBloodLevels or Config.Effects.Bleedout.StartingBloodAmount
    local Damages = entState.gsDamagesRecorded
    local totalSeverity = __config.BaseSeverity

    if TimeOfDeath == nil then
        UpdateState(ped, 'dsTOD', GetGameTimer())
        UpdateState(ped, 'dsRTOD', GetLocalTimeString())
        TimeOfDeath = GetGameTimer()
    end

    for _,t_d in pairs(Damages) do
        local BoneGroup = t_d.BG
        local WeaponGroup = t_d.WG
        local eSev1, eSev2 = CalculateSeverities(BoneGroup, WeaponGroup)

        totalSeverity = totalSeverity + (eSev1 + eSev2)

        if BoneGroup == 0 and LookupWeaponIndex(WeaponGroup).IsFatalHeadshot then
            totalSeverity = totalSeverity + __config.HeadshotAdditor
        end
    end

    local ffDamageSeverity = totalSeverity / 10
    local ffBloodSeverity = (Config.Effects.Bleedout.StartingBloodAmount - BloodLost) / 100
    local ffFinalSeverity = ffDamageSeverity + ffBloodSeverity

    local eeEndSurvivability = (__config.BaseSurvivability + entState.dsMedicalAddition) - ffFinalSeverity
    local oEnd = math.random(20,80)

    if oEnd >= eeEndSurvivability then
        return false
    else
        return true
    end
end