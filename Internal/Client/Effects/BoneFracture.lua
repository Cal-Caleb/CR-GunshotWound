if EFTCFG_BONEFRACTURE.UNIVERSAL_OFF then return end

local function getDuration(hitData)
    if hitData == nil then return end

    local times = hitData.WoundData.EffectSettings.BoneFracture.Times[hitData.BoneGroup]
    local w_Time = math.random(times[1], times[2]) * (68 * 1000)

    return w_Time
end

local function vertificationFunct()
    -- Configuration Vertification
    if EFTCFG_BONEFRACTURE == nil then
        return "Configuration for Effect does not exist."
    else
        return true
    end
end

local function onStart(ped, hitData)
    if not hitData.BoneData.BoneFracture then return end
    if hitData.BoneData.BoneFracture.ShouldDoInjuredWalkstyle then
        local anim = 'move_m@injured'
        RequestAnimSet(anim)
        repeat
            Wait(0)
        until (HasAnimSetLoaded(anim) and not IsPedRagdoll(ped))
        SetPedMovementClipset(ped, anim, 1.0)
    end
end

local function perFrame(ped, hitData)
    if not hitData.BoneData.BoneFracture then return end
    if ped == PlayerPedId() then
        local actions = hitData.BoneData.BoneFracture.DisabledControls

        for _, v in pairs(actions) do
            DisableControlAction(0, v, true)
        end
    else
        if hitData.BoneData.BoneFracture.ShouldAIDropWeapon then
            SetCurrentPedWeapon(ped, `WEAPON_UNARMED`, true)
        end
    end
end

local function endConditions(ped, hitData)
    if not DoesEntityExist(ped) then
        return true
    end

    if IsEntityDead(ped) then
        return true
    end

    if not hitData.BoneData.BoneFracture then
        return true
    end

    return false
end

RegisterEffect("BONE_FRACTURE", getDuration, vertificationFunct, onStart, perFrame, endConditions)
