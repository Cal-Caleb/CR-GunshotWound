-- Respiratory.lua
-- Simulates pneumothorax/hemothorax & overall respiratory compromise.
-- Integrates with Bleedout (low O2 worsens) and can escalate to Cardiac Arrest.

local RConfig = Config.Effects.Respiratory or {}

local function resolveBoneGroupId(bg)
    if type(bg) == "table" and bg.Id then return bg.Id end
    return bg
end

local function chooseChance(tbl, boneGroupId)
    if not tbl then return 0 end
    return (tbl[boneGroupId] or tbl.Default or 0)
end

local function chooseRange(tbl, boneGroupId)
    if not tbl then return { 0, 0 } end
    return tbl[boneGroupId] or tbl.Default or { 0, 0 }
end

local function seconds(ms) return ms end
local function minutes(min) return min * 60 * 1000 end

--- TriggerRespiratoryCompromise
-- @param ped      entity
-- @param woundCfg table  (per-weapon per-bone settings)
-- @param boneGroup any   (number id or BoneGroup table)
-- @param options  table? { isPenetrating = bool, isExplosive = bool }
function TriggerRespiratoryCompromise(ped, woundCfg, boneGroup, options)
    if not DoesEntityExist(ped) or IsEntityDead(ped) then return end
    options = options or {}

    local bgId = resolveBoneGroupId(boneGroup)

    -- Determine if we should create a chest injury (pneumo/hemo) for this bone group
    local chance = chooseChance(woundCfg and woundCfg.PneumothoraxChance, bgId)
    if chance > 0 and math.random() <= chance then
        -- Calculate duration/severity
        local durRange = chooseRange(woundCfg.DurationSeconds, bgId) -- {minS, maxS}
        local duration = math.random(durRange[1] or 30, durRange[2] or 90)
        local endAt = GetGameTimer() + seconds(duration * 1000)

        -- Movement penalty & stamina drain
        local movePenalty = (woundCfg.MoveRate or {})[bgId] or (woundCfg.MoveRate and woundCfg.MoveRate.Default) or 0.85
        local gaspPeriod = (woundCfg.GaspEveryMS and woundCfg.GaspEveryMS[bgId]) or
        (woundCfg.GaspEveryMS and woundCfg.GaspEveryMS.Default) or 3000
        local escalateToArrest = (woundCfg.EscalateArrestChance or {})[bgId] or
        (woundCfg.EscalateArrestChance and woundCfg.EscalateArrestChance.Default) or 0.05

        -- Mark state so multiple hits stack instead of restarting threads
        local active = GetState(ped, "RespCompActive", 0)
        SetState(ped, "RespCompActive", active + 1)

        -- Optional: timecycle/visual effect for the *player only*
        local isPlayer = ped == PlayerPedId()
        local timecycleName = (RConfig.Timecycle and RConfig.Timecycle.Name) or nil
        local timecycleStrength = (RConfig.Timecycle and RConfig.Timecycle.Intensity) or 0.35

        NewThread(0, function(vars)
            local p = vars.ped
            local e = vars.endAt
            local isPl = vars.isPlayer
            local gasper = vars.gaspEvery
            local nextGasp = GetGameTimer() + gasper
            local mvPenalty = vars.movePenalty
            local appliedTC = false

            -- Apply movement rate penalty during effect
            if mvPenalty and mvPenalty > 0 then SetPedMoveRateOverride(p, mvPenalty) end

            if isPl and timecycleName then
                SetTimecycleModifier(timecycleName)
                SetTimecycleModifierStrength(timecycleStrength)
                appliedTC = true
            end

            while DoesEntityExist(p) and not IsEntityDead(p) do
                Wait(50)

                local now = GetGameTimer()
                if now >= e then break end

                -- Periodic gasp/cough behavior for all peds
                if now >= nextGasp then
                    nextGasp = now + gasper
                    -- A small stumble chance while gasping
                    if not IsPedRagdoll(p) and IsPedOnFoot(p) and math.random(1, 5) == 1 then
                        -- micro stumble: brief task or play pain anim
                        -- Using a simple shake for players, tiny ragdoll tap for AI
                        if isPl then
                            ShakeGameplayCam("VIBRATE_SHAKE", 0.1)
                        else
                            SetPedToRagdoll(p, 350, 350, 0, false, false, false)
                        end
                    end
                end

                -- Low O2 escalation when running: sprinting/aggressive movement increases risk
                if IsPedSprinting(p) and math.random() < (RConfig.SprintAggravation or 0.02) then
                    -- briefly intensify: reduce move a bit more
                    SetPedMoveRateOverride(p, math.max(0.6, (mvPenalty or 0.85) - 0.1))
                else
                    if mvPenalty then SetPedMoveRateOverride(p, mvPenalty) end
                end

                -- Rare escalation to Cardiac Arrest while active (especially if they’re also bleeding)
                if math.random() < escalateToArrest then
                    if type(DoCardiacArrestToPed) == "function" then
                        DoCardiacArrestToPed(p, { Reason = "Hypoxia" }, bgId)
                    end
                    break
                end
            end

            -- cleanup for this instance
            if isPl and appliedTC then
                ClearTimecycleModifier()
            end
            SetPedMoveRateOverride(p, 1.0)

            -- decrement active stack
            local a = GetState(p, "RespCompActive", 1)
            SetState(p, "RespCompActive", math.max(0, a - 1))
        end, {
            ped = ped,
            endAt = endAt,
            isPlayer = isPlayer,
            movePenalty = movePenalty,
            gaspEvery = gaspPeriod
        }, {
            ThreadEntity = ped,
            TerminateOnDeath = true,
            TerminateOnDespawn = true,
            UID = "E-Resp-" .. tostring(ped) .. "-" .. tostring(GetGameTimer())
        })
    end
end
