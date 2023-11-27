if EFTCFG_SHOCK.UNIVERSAL_OFF then return end

local function startConditions(hitData)
    if IsEntityDead(hitData.Entity) then return false end

    local shockWoundData = hitData.WoundData.EffectSettings.Shock

    if shockWoundData and shockWoundData.Enabled and math.random(1, shockWoundData.Odds) == 1 and not hitData.ArmorActive then
        return true
    end

    return false
end

function DoShockToPed(ped, wepData)
    if GetState(ped, "InShock", false) == false then
        SetState(ped, "InShock", true)

        if ped == PlayerPedId() then
            AnimpostfxPlay('Dont_tazeme_bro', 0, true)
        end

        NewThread((60000 / wepData.Intensity), function(vars)
            local ped1 = vars.ped1
            local endTime = vars.endTime

            if not DoesEntityExist(ped1) then return "Self term for non exist" end

            local o1 = math.random(1, 3)
            if o1 == 1 then
                SetPedToRagdoll(ped1, 10000, 10000, 0, true, true, true)
            end

            local o2 = math.random(1, 10)
            if o2 == 1 then
                NewThread(0, function(vars2)
                    local ped2 = vars2.ped2
                    local isPlayer = vars2.isPlayer
                    local disableControls = vars2.disableControls
                    local auditoryEffects = vars2.auditoryEffects

                    SetPedToRagdoll(ped2, 10000, 10000, 0, true, true, true)

                    if isPlayer then
                        SetScreenOverlay(0, 0, 0, 255, 1000)

                        if disableControls then
                            DisableAllControlActions(0)
                        end

                        if auditoryEffects then
                            SetAudioSpecialEffectMode(2)
                        end
                    end
                end, {
                    ped2 = ped1,
                    isPlayer = ped1 == PlayerPedId(),
                    disableControls = __config.DisableControls,
                    auditoryEFfects = __config.AuditoryEffects
                }, {
                    ThreadEntity = ped,
                    TerminateOnDespawn = true,
                    EndAt = GetGameTimer() + 30000,

                    UID = "E6-2"
                })
            end

            if GetGameTimer() >= endTime then
                ApplyDamageToPed(ped1, 200, false)
            end
        end, {
            ped1 = ped,
            endTime = GetGameTimer() + 60000 * 3
        }, {
            ThreadEntity = ped,
            TerminateOnDespawn = true,

            UID = "E6-1"
        })
    end
end
