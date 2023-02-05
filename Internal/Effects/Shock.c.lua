local __config = Config.Effects.Shock

function DoShockToPed(ped, wepData, boneData, HitId)
    local pedState = Entity(ped).state

    if pedState ~= nil and pedState.etShock == false then
        UpdateState(ped, 'etShock', true)

        if ped == PlayerPedId() then
            AnimpostfxPlay('Dont_tazeme_bro', 0, true)
        end

        CreateCRThread(function(Vars)
            local o1 = math.random(1,3)
            if o1 == 1 then
                SetPedToRagdoll(Vars.ped, 500, 500, 0, true, true, true)
            end

            local o2 = math.random(1,10)
            if o2 == 1 then
                CreateCRThread(function(vars)
                    SetPedToRagdoll(vars.ped, 500, 500, 0, true, true, true)

                    if vars.ped == PlayerPedId() then
                        DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 255)
                        if __config.DisableControls then
                            DisableAllControlActions(0)
                        end
                        if __config.AuditoryEffects then
                            SetAudioSpecialEffectMode(2)
                        end
                    end

                    if GetGameTimer() >= vars.endtime then return "Max Duration Reached." end
                    if not DoesEntityExist(vars.ped) then return "Entity no longer exists." end
                end,
                {
                    ped = Vars.ped,
                    endtime = (GetGameTimer() + 30000)
                }, 0, "Effect-Shock-Passout", {Vars.ped, 5, HitId})
            end

            if GetGameTimer() >= Vars.endTime then
                ApplyDamageToPed(Vars.ped, 200, false)
                TriggerEntityDeath(Vars.ped)
            end

            if DoesEntityExist(Vars.ped) == false then return "Entity no longer exists." end
        end,
        {
            ped = ped,
            endTime = GetGameTimer() + 60000*3
        },
        (60000 / wepData.Shock.Intensity), "Effect-Shock", {ped, 5, HitId})
    end
end