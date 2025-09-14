-- Tinnitus.lua
-- Short-term auditory exclusion + ringing after blasts/close gunfire/TBI.

local TConfig = Config.Effects.Tinnitus or {}

local function resolveBoneGroupId(bg)
    if type(bg) == "table" and bg.Id then return bg.Id end
    return bg
end

-- @param ped        entity
-- @param woundCfg   table per-weapon tinnitus settings
-- @param boneGroup  any
-- @param opts       {proximityMul=number, isExplosion=bool}
function TriggerTinnitus(ped, woundCfg, boneGroup, opts)
    if not DoesEntityExist(ped) or IsEntityDead(ped) then return end
    opts = opts or {}

    local bgId = resolveBoneGroupId(boneGroup)
    local baseChance = 0.0
    local durMs = 0

    if woundCfg then
        baseChance = (woundCfg.Chance and (woundCfg.Chance[bgId] or woundCfg.Chance.Default)) or 0.0
        local d = woundCfg.DurationMS and (woundCfg.DurationMS[bgId] or woundCfg.DurationMS.Default)
        durMs = d or 6000
    end

    -- Explosions or close gunfire boost chance
    local proxMul = opts.proximityMul or 1.0
    if opts.isExplosion then proxMul = proxMul + (TConfig.ExplosionChanceBoost or 0.4) end

    if math.random() < (baseChance * proxMul) then
        local isPlayer = ped == PlayerPedId()
        local endAt = GetGameTimer() + durMs

        NewThread(0, function(vars)
            local p = vars.p
            local e = vars.e
            local isPl = vars.isPlayer

            if isPl then
                if TConfig.UseAudioMode then SetAudioSpecialEffectMode(TConfig.UseAudioMode) end
                if TConfig.PlayRing then
                    -- PlaySoundFrontend(-1, "HUD_MINI_GAME_SOUNDSET", "NAV_UP_DOWN", true) -- replace with your ring SFX
                end
            end

            while DoesEntityExist(p) and not IsEntityDead(p) do
                Wait(100)
                if GetGameTimer() >= e then break end
                -- occasional micro “dropouts” of sound
                if isPl and TConfig.AudioDropouts and math.random() < 0.06 then
                    SetAudioSpecialEffectMode(2) -- heavy muffle
                    Wait(250)
                    SetAudioSpecialEffectMode(TConfig.UseAudioMode or 1)
                end
            end

            if isPl then
                SetAudioSpecialEffectMode(0)
            end
        end, { p = ped, e = endAt, isPlayer = isPlayer }, {
            ThreadEntity = ped,
            TerminateOnDeath = true,
            TerminateOnDespawn = true,
            UID = "E-Tin-" .. tostring(ped)
        })
    end
end
