-- CardiacArrest.lua
-- Terminal collapse requiring intervention; integrates with Blackout/Ragdoll.

local CAConfig = Config.Effects.CardiacArrest or {}

local function resolveBoneGroupId(bg)
    if type(bg) == "table" and bg.Id then return bg.Id end
    return bg
end

-- Public entry
-- @param ped entity
-- @param cause table? {Reason="Hypoxia"/"Shock"/"TBI", Extra=...}
-- @param boneGroup any
function DoCardiacArrestToPed(ped, cause, boneGroup)
    if not DoesEntityExist(ped) or IsEntityDead(ped) then return end
    if GetState(ped, "InCardiacArrest", false) then return end

    SetState(ped, "InCardiacArrest", true)
    local bgId = resolveBoneGroupId(boneGroup)
    local isPlayer = ped == PlayerPedId()

    -- Time to death unless revived (CPR/defib mechanic can clear the state)
    local arrestWindowMs = (CAConfig.TimeToDeathMS or 45000)
    local endAt = GetGameTimer() + arrestWindowMs

    -- Immediate collapse
    SetPedToRagdoll(ped, arrestWindowMs, arrestWindowMs, 0, true, true, true)
    if isPlayer and CAConfig.BlackoutPlayer then
        if type(SetScreenOverlay) == "function" then SetScreenOverlay(0,0,0,255, 1200) end
        if CAConfig.DisableControls then DisableAllControlActions(0) end
        if CAConfig.AuditoryMode then SetAudioSpecialEffectMode(CAConfig.AuditoryMode) end
    end

    -- Heartbeat sound hint (placeholder)
    if isPlayer and CAConfig.PlayTone then
        -- PlaySoundFrontend(-1, "HeartBeat", "HUD_FRONTEND_DEFAULT_SOUNDSET", true) -- if you add a custom sound
    end

    NewThread(0, function(vars)
        local p = vars.p
        local e = vars.e
        local isPl = vars.isPlayer

        -- Respirations stop; optionally tick hypoxia visuals while waiting
        while DoesEntityExist(p) and not IsEntityDead(p) do
            Wait(150)
            if GetGameTimer() >= e then break end
            -- tiny chance to twitch/spasm
            if math.random(1, 50) == 1 and not IsPedRagdoll(p) then
                SetPedToRagdoll(p, 1000, 1000, 0, true, true, true)
            end
        end

        -- Check if someone cleared arrest (server-side CPR / AED should unset the state)
        if GetState(p, "InCardiacArrest", false) then
            -- still in arrest -> death
            if DoesEntityExist(p) and not IsEntityDead(p) then
                SetEntityHealth(p, 0)
            end
            -- cleanup state is irrelevant after death
        end

        -- if revived properly, some other script should SetState(p, "InCardiacArrest", false)
        if isPl then
            EnableAllControlActions(0)
            SetAudioSpecialEffectMode(0)
        end
    end, { p = ped, e = endAt, isPlayer = isPlayer }, {
        ThreadEntity = ped,
        TerminateOnDespawn = true,
        TerminateOnDeath = true,
        UID = "E-CA-" .. tostring(ped)
    })
end

-- Example revival hook for your EMS system:
-- function ClearCardiacArrest(ped)
--     if GetState(ped, "InCardiacArrest", false) then
--         SetState(ped, "InCardiacArrest", false)
--         if ped == PlayerPedId() then
--            EnableAllControlActions(0)
--            SetAudioSpecialEffectMode(0)
--         end
--     end
-- end
