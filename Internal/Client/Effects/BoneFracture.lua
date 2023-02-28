---@diagnostic disable: err-nonstandard-symbol

local function ConvertWeaponTime(woundData, boneGroup)
    local times = woundData.Times[boneGroup]
    local w_Time = math.random(times[1], times[2]) * (68 * 1000)

    return w_Time
end

function DoBoneFractureToPed(ped, damageData, boneData, boneGroup)
    if not boneData.BoneFracture then return end

    if boneData.BoneFracture.ShouldDoInjuredWalkstyle then
        local anim = 'move_m@injured'
        RequestAnimSet(anim)
        repeat
            Wait(0)
        until(HasAnimSetLoaded(anim) and not IsPedRagdoll(ped))
        SetPedMovementClipset(ped, anim, 1.0)
    end

    if ped == PlayerPedId() then
        local actions = boneData.BoneFracture.DisabledControls

        NewThread(0, function(vars)
            Wait(0)
            local tactions = vars.tactions

            for _,v in pairs(tactions) do
                DisableControlAction(0, v, true)
            end
        end, {
            tactions = actions,
        }, {
            ThreadEntity = ped,
            TerminateOnDeath = true,
            EndAt = GetGameTimer() + ConvertWeaponTime(damageData, boneGroup),

            UID = "E3"
        })
    else
        if boneData.BoneFracture.DropAIWeapon then
            SetCurrentPedWeapon(ped, `WEAPON_UNARMED`, true)
        end
    end
end
-----------------------------------------------------------------