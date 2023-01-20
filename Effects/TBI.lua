local __config = Config.Effects.TBI
local __logh = "Effect-TBI"

local function CalculateTBITime(wepData, boneGroup)
    local tbiDuration = wepData.TBI.Times[boneGroup]*1000

    Log:hm("Duration: " .. tbiDuration, __logh, 3)

    return tbiDuration
end

function DoTBIToPed(p1, p2, p3, HitId)
    local pedState = Entity(p1).state

    if pedState ~= nil and pedState.etTBI == false then
        UpdateState(p1, 'etTBI', true)

        CreateCRThread(function(Vars)
            if not DoesEntityExist(Vars.ped) then return "Entity no longer exists." end

            if Vars.Stages.CurrentStage == 1 then
                if GetGameTimer() >= Vars.Stages.StageDuration then
                    local odds = math.random(1,120)

                    if odds == 1 then
                        Vars.Stages.CurrentStage = 2
                        Vars.Stages.StageDuration = GetGameTimer() + __config.S2Delay
                    else
                        Vars.Stages.StageDuration = GetGameTimer() + __config.S1Delay
                    end
                end
            elseif Vars.Stages.CurrentStage == 2 then
                if GetGameTimer() >= Vars.Stages.StageDuration then

                    local anim = 'move_m@injured'
                    RequestAnimSet(anim)
                    repeat
                        Wait(0)
                    until(HasAnimSetLoaded(anim))
                    SetPedMovementClipset(Vars.ped, anim, 1.0)

                    if Vars.ped == PlayerPedId() then
                        ShakeGameplayCam('DRUNK_SHAKE', Vars.Stages.StageShakeAmount)
                        if Vars.Stages.StageShakeAmount <= 0.5 then
                            Vars.Stages.StageShakeAmount = Vars.Stages.StageShakeAmount + 0.05
                        else
                            Vars.Stages.CurrentStage = 3
                            Vars.Stages.StageDuration = GetGameTimer() + CalculateTBITime(Vars.data[1], Vars.data[2].BoneTable.BoneGroup)

                            if Vars.ped == PlayerPedId() then ShakeGameplayCam('DRUNK_SHAKE', 0.5) end
                        end
                    else
                        Vars.Stages.CurrentStage = 3
                        Vars.Stages.StageDuration = GetGameTimer() + CalculateTBITime(Vars.data[1], Vars.data[2].BoneTable.BoneGroup)

                        if Vars.ped == PlayerPedId() then ShakeGameplayCam('DRUNK_SHAKE', 0.5) end
                    end

                    if Vars.Stages.CurrentStage ~= 3 then
                        Vars.Stages.StageDuration = GetGameTimer() + __config.S2Delay
                    end
                end
            elseif Vars.Stages.CurrentStage == 3 then
                local fallOdds = math.random(1,3000)
                if fallOdds == 1 then
                    SetPedToRagdoll(Vars.ped, 1200, 1200, 0, 0, 0, 0)
                end
                local blackoutOdds = math.random(1,9000)
                if blackoutOdds == 1 then
                    DoBlackoutToPed(Vars.ped, Vars.data[1], Vars.data[2])
                    SetAudioSpecialEffectMode(2)
                end

                if GetGameTimer() >= Vars.Stages.StageDuration then
                    Vars.Stages.CurrentStage = 4
                    Vars.Stages.StageDuration = GetGameTimer() + __config.S3Delay
                end
            elseif Vars.Stages.CurrentStage == 4 then
                if GetGameTimer() >= Vars.Stages.StageDuration then
        
                    if Vars.ped == PlayerPedId() then
                        ShakeGameplayCam('DRUNK_SHAKE', Vars.Stages.StageShakeAmount)
        
                        if Vars.Stages.StageShakeAmount >= 0.15 then
                            Vars.Stages.StageShakeAmount = Vars.Stages.StageShakeAmount - 0.01
                        else
                            Vars.Stages.CurrentStage = 1
                            Vars.Stages.StageShakeAmount = 0.01
                            Vars.Stages.StageDuration = GetGameTimer() + __config.S1Delay
                        end
                    else
                        Vars.Stages.CurrentStage = 1
                        Vars.Stages.StageShakeAmount = 0.01
                        Vars.Stages.StageDuration = GetGameTimer() + __config.S1Delay
                    end

                    if Vars.Stages.CurrentStage ~= 4 then
                        Vars.Stages.StageDuration = GetGameTimer() + __config.S3Delay
                    end
                end
            end
        end,
        {
            ped = p1,
            data = {p2, p3},
            Stages = {
                CurrentStage = 1,
                StageShakeAmount = 0.01,
                StageDuration = GetGameTimer() + __config.S1Delay
            }
        },
        0, "Effect-TBI", {p1, 6, HitId})
    end
end
-----------------------------------------------------------------