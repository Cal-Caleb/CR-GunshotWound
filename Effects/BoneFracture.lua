local __logh = "Effect-BoneFracture"

local function ConvertWeaponTime(wepData, boneGroup)
    local rw_time = wepData.BoneFracture.Times[boneGroup]
    local w_time = rw_time * 3600000

    Log:hm("Duration: " .. w_time, __logh, 3)

    return w_time
end

function DoBoneFractureToPed(ped, wepData, boneGroup, HitId)
    if ped == PlayerPedId() then
        local actions = {}

        if boneGroup == 6 then
            table.insert(actions, 12)
            table.insert(actions, 13)
            table.insert(actions, 14)
            table.insert(actions, 15)
            table.insert(actions, 16)
            table.insert(actions, 17)
            table.insert(actions, 25)
            table.insert(actions, 37)
            table.insert(actions, 38)
            table.insert(actions, 45)
            table.insert(actions, 50)
            table.insert(actions, 47)
            table.insert(actions, 68)
            table.insert(actions, 91)
            table.insert(actions, 157)
            table.insert(actions, 158)
            table.insert(actions, 159)
            table.insert(actions, 160)
            table.insert(actions, 161)
            table.insert(actions, 162)
            table.insert(actions, 163)
            table.insert(actions, 164)
            table.insert(actions, 165)
            table.insert(actions, 261)
            table.insert(actions, 262)
        end

        if boneGroup == 8 or boneGroup == 9 then
            table.insert(actions, 21)
            table.insert(actions, 22)

            local anim = 'move_m@injured'
            RequestAnimSet(anim)
            repeat
                Wait(0)
            until(HasAnimSetLoaded(anim))
            SetPedMovementClipset(ped, anim, 1.0)
        end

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
            endTime = GetGameTimer() + ConvertWeaponTime(wepData, boneGroup)
        },
        0, "Effect-BoneFracture", {ped, 2, HitId})
    else
        -- AI
        return
    end
end
-----------------------------------------------------------------