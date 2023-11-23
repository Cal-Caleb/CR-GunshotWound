if EFTCFG_BONEFRACTURE.UNIVERSAL_OFF then return end

---Get the duration of the effect
---@param hitData table
---@return integer duration in ms
local function getDuration(hitData)
    if hitData == nil then return 0 end

    local times = hitData.WoundData.EffectSettings.BoneFracture.Times[hitData.BoneGroup]
    local w_Time = math.random(times[1], times[2]) * (68 * 1000)

    return w_Time
end

---------------------------------------------------------------------------

---Start Conditions for the Effect
---@param hitData table
local function startConditions(hitData)
    if not hitData.BoneData.BoneFracture then return false end

    local boneFractureWoundData = hitData.WoundData.EffectSettings.BoneFracture

    if boneFractureWoundData and boneFractureWoundData.Enabled and math.random(1, boneFractureWoundData.Odds) == 1 and IsPedHuman(hitData.Entity) then
        return true
    end

    return false
end

---On Start for the Effect
---@param ped number
---@param hitData table
---@param effectStorage table
---@return table
local function onStart(ped, hitData, effectStorage)
    if hitData.BoneData.BoneFracture.ShouldDoInjuredWalkstyle then
        local anim = 'move_m@injured'

        RequestAnimSet(anim)

        repeat
            Wait(0)
        until (HasAnimSetLoaded(anim) and not IsPedRagdoll(ped))

        SetPedMovementClipset(ped, anim, 1.0)
    end

    effectStorage.endTime = GetGameTimer() + getDuration(hitData)

    return effectStorage
end

---Per Frame Function for the Effect
---@param ped any
---@param hitData any
local function perFrame(ped, hitData, effectStorage)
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

    return effectStorage
end

---End Conditions Function for the Effect
---@param ped number
---@param hitData table
---@param effectStorage table
---@return string|boolean
local function endConditions(ped, hitData, effectStorage)
    if not DoesEntityExist(ped) then
        return "Entity no longer exists"
    end

    if IsEntityDead(ped) then
        return "Entity is dead"
    end

    return false
end

CEffects:new("BoneFracture", startConditions, perFrame)
    :setOnStart(onStart)
    :setEndConditions(endConditions)
    :setGetDuration(getDuration)
    :setFlags(CFlags:new():setOn(1, 2, 8))
    :setStorage({
        endTime = nil
    })
    :updateRegister()
