if not Config.QBCore then
function MedType0(ped, boneID)
    local pState = Entity(ped).state
    local mAmount = pState.miMorphineUses

    if mAmount >= 5 then
        if pState.miMorphineOverdose == true then return end
        UpdateState(ped, 'miMorphineOverdose', true)
    else
        UpdateState(ped, 'miMorphineUses', mAmount + 1)
        SetIndividualHardkill(ped, 0)
        SetIndividualHardkill(ped, 2)
        SetIndividualHardkill(ped, 5)
    end
end

Citizen.CreateThread(function()
    while true do
        Wait(2000)
        if Entity(PlayerPedId()).state.miMorphineOverdose == true then
            print('Morphine Overdose')
            local p = PlayerPedId()
            local bTime = GetGameTimer() + (math.random(1,4) * 60000)
            print('Time till Blackout: ' .. bTime)
            repeat
                Wait(10)
                if IsEntityDead(p) then return end
            until(GetGameTimer() >= bTime)

            local kTime = GetGameTimer() + (math.random(2,3) * 60000)
            print('Time till Kill: ' .. kTime)
            repeat
                Wait(0)
                DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 255)
                DisableAllControlActions(0)
                SetAudioSpecialEffectMode(2)
            until(GetGameTimer() >= kTime)

            ApplyDamageToPed(p, 200, false)
        end
    end
end)
end