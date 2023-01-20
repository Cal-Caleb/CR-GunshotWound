local __config = Config.Systems.Hospitals

local function EstimateWorkTime(pPed, hhData)
    local hMulti = hhData.wTimeMultiplier
    local entState = Entity(pPed).state.gsDamagesRecorded
    local WoundsSeverity = 0

    for _,v in pairs(entState) do
        local bGroup = v.BG
        local wGroup = v.WG

        local boneSev = LookupBoneGroup(bGroup).WoundSeverity
        local wepSev = LookupWeaponIndex(wGroup).WoundSeverityMultiplier
        local eSev = (boneSev * wepSev) / 5
        WoundsSeverity = WoundsSeverity + eSev
    end

    return ((WoundsSeverity * 1000) * __config.GlobalWTMulti) * hMulti
end

function InitHospital(pPed, hData)
    local wTime = EstimateWorkTime(pPed, hData.HospitalData)
    local rTime = GetGameTimer() + wTime
    local hCoords = __config.HACoords
    -- PREP PED --
    FreezeEntityPosition(pPed, true)
    SetEntityInvincible(pPed, true)
    SetEntityVisible(pPed, false, 0)
    SetEntityCoords(pPed, hCoords[1], hCoords[2], hCoords[3])

    -- CLEAR EFFECTS --
    if pPed == PlayerPedId() then
        AnimpostfxStop('Dont_tazeme_bro')
        ShakeGameplayCam('DRUNK_SHAKE', 0.0)
    end
    HardKillEffects(pPed)
    FreshStateBag(pPed)
    ResetPedMovementClipset(pPed, 0.0)

    -- WAIT FOR WTIME TO END --
    repeat
        Wait(0)
        if pPed == PlayerPedId() then
            DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 255)
        end
    until(GetGameTimer() >= rTime)

    -- LEAVING --
    FreezeEntityPosition(pPed, false)
    SetEntityInvincible(pPed, false)
    SetEntityVisible(pPed, true, 0)
    SetEntityHealth(pPed, GetEntityMaxHealth(pPed))
    local eCoords = hData.HospitalData.ExitCoords
    local lCoords = vector3(eCoords[1], eCoords[2], eCoords[3])
    SetEntityCoords(pPed, lCoords)
    SetEntityHeading(pPed, eCoords[4])

    -- REMOVE MONEY / COPAY
    HospitalCopay(wTime)
end