-- Pain.lua
-- Generalized pain response that stacks with multiple wounds and slowly subsides.

local PConfig = Config.Effects.Pain or {}

local function resolveBoneGroupId(bg)
    if type(bg) == "table" and bg.Id then return bg.Id end
    return bg
end

-- per-entity pain buckets
local PainState = {} -- [ped] = { level=0..100, nextTick=0 }

local function addPain(ped, amount)
    local ps = PainState[ped]
    if not ps then
        ps = { level = 0, nextTick = 0 }
        PainState[ped] = ps
    end
    ps.level = math.max(0, math.min(100, ps.level + amount))
end

local function decayPain(ped)
    local ps = PainState[ped]
    if not ps then return end
    ps.level = math.max(0, ps.level - (PConfig.DecayPerTick or 1))
end

local function applyPainEffects(ped, level)
    if not DoesEntityExist(ped) or IsEntityDead(ped) then return end
    local isPlayer = ped == PlayerPedId()

    -- Movement rate penalty scales with pain
    local moveRate = 1.0 - math.min(0.4, level / 250.0) -- up to -0.4 at 100 pain
    SetPedMoveRateOverride(ped, moveRate)

    -- Random flinch/stumble
    if math.random() < (level / 400.0) and IsPedOnFoot(ped) and not IsPedRagdoll(ped) then
        SetPedToRagdoll(ped, 350, 350, 0, false, false, false)
    end

    -- Player visual/camera shake (subtle)
    if isPlayer and PConfig.PlayerShake then
        ShakeGameplayCam("VIBRATE_SHAKE", math.min(0.2, level / 300.0))
    end

    -- Optional: timecycle or vignette at high pain
    if isPlayer and PConfig.Timecycle and level >= (PConfig.TCThreshold or 65) then
        SetTimecycleModifier(PConfig.Timecycle.Name)
        SetTimecycleModifierStrength(PConfig.Timecycle.Intensity or 0.25)
    elseif isPlayer then
        ClearTimecycleModifier()
    end
end

-- Public entry: called whenever a wound occurs
-- @param ped entity
-- @param woundCfg table per-weapon cfg portion for pain
-- @param boneGroup any
function ApplyPainFromWound(ped, woundCfg, boneGroup)
    if not DoesEntityExist(ped) or IsEntityDead(ped) then return end
    local bgId = resolveBoneGroupId(boneGroup)
    local add = 0

    if woundCfg and woundCfg.PainAdd and (woundCfg.PainAdd[bgId] or woundCfg.PainAdd.Default) then
        add = woundCfg.PainAdd[bgId] or woundCfg.PainAdd.Default
    else
        add = 8
    end

    addPain(ped, add)

    -- start/ensure a controller thread
    if not GetState(ped, "PainLoopActive", false) then
        SetState(ped, "PainLoopActive", true)
        NewThread(0, function(vars)
            local p = vars.p
            while DoesEntityExist(p) and not IsEntityDead(p) do
                Wait(PConfig.TickMS or 1000)
                local ps = PainState[p]
                if not ps or ps.level <= 0 then
                    break
                end
                applyPainEffects(p, ps.level)
                decayPain(p)
            end
            -- cleanup
            SetPedMoveRateOverride(p, 1.0)
            if p == PlayerPedId() then ClearTimecycleModifier() end
            SetState(p, "PainLoopActive", false)
            PainState[p] = nil
        end, { p = ped }, {
            ThreadEntity = ped,
            TerminateOnDeath = true,
            TerminateOnDespawn = true,
            UID = "E-Pain-" .. tostring(ped)
        })
    end
end
