if EFTCFG_TBI.UNIVERSAL_OFF then return end

local function CalculateTBITime(wepData, boneGroup)
    local tbiDuration = wepData.Times[boneGroup]*1000

    return tbiDuration
end

local function startConditions(hitData)
    if IsEntityDead(hitData.Entity) then return false end

    local tbiWoundData = hitData.WoundData.EffectSettings.TBI

    if tbiWoundData and tbiWoundData.Enabled and (not Config.Effects.TBI.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, tbiWoundData.Odds) == 1 then
        return true
    end

    return false
end

function DoTBIToPed(p1, p2, p3)
    if GetState(p1, "IsTBI", false) == false then
        SetState(p1, "IsTBI", true)

        NewThread(0, function(vars)
            local ped = vars.ped
            local data = vars.data
            local Stages = vars.Stages
            local isPlayer = vars.isPlayer

            if Stages.CurrentStage == 1 then
                if GetGameTimer() >= Stages.StageDuration then
                    local odds = math.random(1,120)

                    if odds == 1 then
                        Stages.CurrentStage = 2
                        Stages.StageDuration = GetGameTimer() + __config.S2Delay
                    else
                        Stages.StageDuration = GetGameTimer() + __config.S1Delay
                    end
                end
            elseif Stages.CurrentStage == 2 then
                if GetGameTimer() >= Stages.StageDuration then

                    local anim = 'move_m@injured'
                    RequestAnimSet(anim)
                    repeat
                        Wait(0)
                    until(HasAnimSetLoaded(anim))
                    SetPedMovementClipset(ped, anim, 1.0)

                    if isPlayer then
                        ShakeGameplayCam('DRUNK_SHAKE', Stages.StageShakeAmount)
                        if Stages.StageShakeAmount <= 0.5 then
                            Stages.StageShakeAmount = Stages.StageShakeAmount + 0.05
                        else
                            Stages.CurrentStage = 3
                            Stages.StageDuration = GetGameTimer() + CalculateTBITime(data[1], data[2])

                            if isPlayer then ShakeGameplayCam('DRUNK_SHAKE', 0.5) end
                        end
                    else
                        Stages.CurrentStage = 3
                        Stages.StageDuration = GetGameTimer() + CalculateTBITime(data[1], data[2])

                        if isPlayer then ShakeGameplayCam('DRUNK_SHAKE', 0.5) end
                    end

                    if Stages.CurrentStage ~= 3 then
                        Stages.StageDuration = GetGameTimer() + __config.S2Delay
                    end
                end
            elseif Stages.CurrentStage == 3 then
                local fallOdds = math.random(1,3000)
                if fallOdds == 1 then
                    SetPedToRagdoll(ped, 10000, 10000, 0, 0, 0, 0)
                end
                local blackoutOdds = math.random(1,9000)
                if blackoutOdds == 1 then
                    DoBlackoutToPed(ped, data[1], data[2])
                    SetAudioSpecialEffectMode(2)
                end

                if GetGameTimer() >= Stages.StageDuration then
                    Stages.CurrentStage = 4
                    Stages.StageDuration = GetGameTimer() + __config.S3Delay
                end
            elseif Stages.CurrentStage == 4 then

                if GetGameTimer() >= Stages.StageDuration then
                    if isPlayer then
                        ShakeGameplayCam('DRUNK_SHAKE', Stages.StageShakeAmount)

                        if Stages.StageShakeAmount >= 0.15 then
                            Stages.StageShakeAmount = Stages.StageShakeAmount - 0.01
                        else
                            Stages.CurrentStage = 1
                            Stages.StageShakeAmount = 0.01
                            Stages.StageDuration = GetGameTimer() + __config.S1Delay
                        end
                    else
                        Stages.CurrentStage = 1
                        Stages.StageShakeAmount = 0.01
                        Stages.StageDuration = GetGameTimer() + __config.S1Delay
                    end

                    if Stages.CurrentStage ~= 4 then
                        Stages.StageDuration = GetGameTimer() + __config.S3Delay
                    end
                end
            end
        end, {
            ped = p1,
            data = {p2, p3},
            Stages = {
                CurrentStage = 1,
                StageShakeAmount = 0.01,
                StageDuration = GetGameTimer() + __config.S1Delay
            },
            isPlayer = p1 == PlayerPedId()
        }, {
            ThreadEntity = p1,
            TerminateOnDespawn = true,

            UID = "E7"
        })
    end
end
-----------------------------------------------------------------