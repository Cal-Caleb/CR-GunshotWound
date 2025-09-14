-- Hypothermia.lua
-- Simple exposure/hypothermia progression that worsens after shock/bleeding.

local HConfig = Config.Effects.Hypothermia or {}

local function getAmbientTempF()
    -- Replace with a real weather/temp read if you have one; otherwise a sane default.
    return HConfig.DefaultAmbientF or 50.0
end

-- Public entry: call when a victim has significant bleed/shock *or* in cold weather
-- @param ped entity
-- @param opts { baseMinutes=number, worsenWithShock=bool }
function TriggerHypothermia(ped, opts)
    if not DoesEntityExist(ped) or IsEntityDead(ped) then return end
    if GetState(ped, "HypoActive", false) then return end

    opts = opts or {}
    local isPlayer = ped == PlayerPedId()
    local minutesBase = opts.baseMinutes or (HConfig.BaseMinutes or 10)
    local ambient = getAmbientTempF()
    local coldFactor = math.max(0.0, (60 - ambient) / 60.0) -- colder = bigger factor
    local totalMs = math.floor(minutesBase * (1.0 + coldFactor) * 60 * 1000)
    local endAt = GetGameTimer() + totalMs

    SetState(ped, "HypoActive", true)

    NewThread(0, function(vars)
        local p = vars.p
        local e = vars.e
        local isPl = vars.isPlayer
        local stage = 1

        while DoesEntityExist(p) and not IsEntityDead(p) do
            Wait(1000)
            local now = GetGameTimer()
            if now >= e then break end

            -- stage progression
            local tLeft = e - now
            local ratio = tLeft / totalMs
            local moveRate = math.max(0.5, 1.0 - (1.0 - ratio) * 0.5) -- down to -50% move

            SetPedMoveRateOverride(p, moveRate)

            if isPl and HConfig.Timecycle then
                SetTimecycleModifier(HConfig.Timecycle.Name)
                SetTimecycleModifierStrength((HConfig.Timecycle.Intensity or 0.2) * (1.0 - ratio))
            end

            if math.random() < 0.05 then
                -- shiver micro-ragdoll
                if not IsPedRagdoll(p) and IsPedOnFoot(p) then
                    SetPedToRagdoll(p, 300, 300, 0, false, false, false)
                end
            end

            -- terminal escalation (rare) -> Cardiac arrest
            if math.random() < (HConfig.ArrestPerTick or 0.002) then
                if type(DoCardiacArrestToPed) == "function" then
                    DoCardiacArrestToPed(p, { Reason = "Hypothermia" })
                end
                break
            end
        end

        -- cleanup
        SetPedMoveRateOverride(p, 1.0)
        if isPl then ClearTimecycleModifier() end
        SetState(p, "HypoActive", false)
    end, { p = ped, e = endAt, isPlayer = isPlayer }, {
        ThreadEntity = ped,
        TerminateOnDeath = true,
        TerminateOnDespawn = true,
        UID = "E-Hypo-" .. tostring(ped)
    })
end
