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

    print("Bone Fracture!")

    if ped == PlayerPedId() then
        local actions = boneData.BoneFracture.DisabledControls

        CreateCRThread(function(V)
            Wait(0)
            for _,v in pairs(V.actions) do
                DisableControlAction(0, v, true)
            end

            if GetGameTimer() >= V.endTime then return "Max Duration Reached." end
            if not DoesEntityExist(V.ped) then return "Entity no longer exists." end
        end,
        {
            ped = ped,
            actions = actions,
            endTime = GetGameTimer() + ConvertWeaponTime(damageData, boneGroup)
        },
        0, "Effect-BoneFracture", {ped, 2})
    else
        if boneData.BoneFracture.DropAIWeapon then
            SetCurrentPedWeapon(ped, `WEAPON_UNARMED`, true)
        end
    end
end
-----------------------------------------------------------------