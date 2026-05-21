--[[
    Centralized Player FX Manager
    Single authority for all player visual/audio effects.
    Prevents conflicts between systems by using priority-based stacking.

    Only applies visual/audio effects to the LOCAL PLAYER.
    NPC/animal effects are handled directly by their respective systems.
]]

local ActiveEffects = {
    walkstyle = nil,
    cameraShake = nil,
    screenOverlay = nil,
    timecycle = nil,
    animpostfx = nil,
    audioMode = 0,
    movementRate = 1.0,
    controlsDisabled = false,
    forceRagdoll = false,
}

-- Priority levels (higher = takes precedence)
local Priorities = {
    blood_loss = 10,
    pain = 20,
    consciousness = 30,
    shock = 15,
    fracture = 12,
    respiratory = 18,
    concussion = 16,
    treatment = 5,
}

-- Active effect requests from different systems
local EffectRequests = {}

--- Request an effect from a system
---@param system string System name (e.g., "blood_loss", "pain", "consciousness")
---@param effects table Effect values to apply
function GSW.RequestFX(system, effects)
    EffectRequests[system] = {
        priority = Priorities[system] or 0,
        effects = effects or {},
        time = GetGameTimer(),
    }
end

--- Clear all effects from a system
---@param system string
function GSW.ClearFX(system)
    EffectRequests[system] = nil
end

--- Clear ALL effects (death/respawn)
function GSW.ResetAllFX()
    EffectRequests = {}
    local ped = PlayerPedId()

    -- Stop all active effects
    if ActiveEffects.animpostfx then
        AnimpostfxStop(ActiveEffects.animpostfx)
    end
    if ActiveEffects.timecycle then
        ClearTimecycleModifier()
    end
    if ActiveEffects.audioMode ~= 0 then
        SetAudioSpecialEffectMode(0)
    end
    if ActiveEffects.walkstyle then
        ResetPedMovementClipset(ped, 0.25)
    end
    if ActiveEffects.movementRate ~= 1.0 then
        SetPedMoveRateOverride(ped, 1.0)
    end
    if ActiveEffects.controlsDisabled then
        EnableAllControlActions(0)
    end

    StopGameplayCamShaking(true)

    ActiveEffects = {
        walkstyle = nil,
        cameraShake = nil,
        screenOverlay = nil,
        timecycle = nil,
        animpostfx = nil,
        audioMode = 0,
        movementRate = 1.0,
        controlsDisabled = false,
        forceRagdoll = false,
    }
end

--- Resolve the highest priority value for each effect type
local function ResolveEffects()
    local resolved = {
        walkstyle = nil,
        camera_shake = nil,
        camera_shake_intensity = 0,
        screen_alpha = 0,
        timecycle = nil,
        timecycle_intensity = 0,
        animpostfx = nil,
        audio_mode = 0,
        movement_rate = 1.0,
        disable_controls = false,
        force_ragdoll = false,
        aim_penalty = 0,
    }

    -- Collect all active requests, resolve by priority for discrete effects
    -- and by worst-value for continuous effects
    for _, request in pairs(EffectRequests) do
        local fx = request.effects

        -- Movement rate: take the LOWEST (most restricted)
        if fx.movement_penalty and fx.movement_penalty < resolved.movement_rate then
            resolved.movement_rate = fx.movement_penalty
        end

        -- Screen darkness: take the HIGHEST alpha
        if fx.screen_alpha and fx.screen_alpha > resolved.screen_alpha then
            resolved.screen_alpha = fx.screen_alpha
        end

        -- Camera shake: take the HIGHEST intensity
        if fx.camera_shake_intensity and fx.camera_shake_intensity > resolved.camera_shake_intensity then
            resolved.camera_shake = fx.camera_shake or "HAND_SHAKE"
            resolved.camera_shake_intensity = fx.camera_shake_intensity
        end

        -- Timecycle: highest priority wins
        if fx.timecycle and (not resolved.timecycle or request.priority > (resolved._tc_priority or 0)) then
            resolved.timecycle = fx.timecycle
            resolved.timecycle_intensity = fx.timecycle_intensity or 0.5
            resolved._tc_priority = request.priority
        end

        -- Walkstyle: highest priority wins
        if fx.walkstyle and (not resolved.walkstyle or request.priority > (resolved._ws_priority or 0)) then
            resolved.walkstyle = fx.walkstyle
            resolved._ws_priority = request.priority
        end

        -- Audio muffle: take the highest mode
        if fx.audio_mode and fx.audio_mode > resolved.audio_mode then
            resolved.audio_mode = fx.audio_mode
        end

        -- Animpostfx: highest priority wins
        if fx.animpostfx and (not resolved.animpostfx or request.priority > (resolved._pfx_priority or 0)) then
            resolved.animpostfx = fx.animpostfx
            resolved._pfx_priority = request.priority
        end

        -- Discrete overrides
        if fx.disable_controls then resolved.disable_controls = true end
        if fx.force_ragdoll then resolved.force_ragdoll = true end

        -- Aim penalty: take highest
        if fx.aim_penalty and fx.aim_penalty > resolved.aim_penalty then
            resolved.aim_penalty = fx.aim_penalty
        end
    end

    return resolved
end

-- Main FX application loop - runs every frame for the local player
GSW.OnReady(function()
    -- Screen overlay thread (must run every frame)
    Citizen.CreateThread(function()
        while true do
            Wait(0)
            if ActiveEffects.screenOverlay and ActiveEffects.screenOverlay > 0 then
                DrawRect(0.5, 0.5, 1.0, 1.0, 0, 0, 0, ActiveEffects.screenOverlay)
            end
            if ActiveEffects.controlsDisabled then
                DisableAllControlActions(0)
            end
        end
    end)

    -- Effect resolution loop (runs at lower frequency)
    Citizen.CreateThread(function()
        while true do
            Wait(100)

            local ped = PlayerPedId()
            if not DoesEntityExist(ped) or IsEntityDead(ped) then
                goto continue
            end

            local resolved = ResolveEffects()

            -- Apply walkstyle
            if resolved.walkstyle ~= ActiveEffects.walkstyle then
                if resolved.walkstyle then
                    RequestAnimSet(resolved.walkstyle)
                    local attempts = 0
                    while not HasAnimSetLoaded(resolved.walkstyle) and attempts < 50 do
                        Wait(10)
                        attempts = attempts + 1
                    end
                    if HasAnimSetLoaded(resolved.walkstyle) and not IsPedRagdoll(ped) then
                        SetPedMovementClipset(ped, resolved.walkstyle, 0.25)
                    end
                else
                    ResetPedMovementClipset(ped, 0.25)
                end
                ActiveEffects.walkstyle = resolved.walkstyle
            end

            -- Apply camera shake
            if resolved.camera_shake_intensity > 0 then
                ShakeGameplayCam(resolved.camera_shake, resolved.camera_shake_intensity)
            elseif ActiveEffects.cameraShake then
                StopGameplayCamShaking(true)
            end
            ActiveEffects.cameraShake = resolved.camera_shake_intensity > 0 and resolved.camera_shake or nil

            -- Apply timecycle
            if resolved.timecycle ~= ActiveEffects.timecycle then
                if resolved.timecycle then
                    SetTimecycleModifier(resolved.timecycle)
                    SetTimecycleModifierStrength(resolved.timecycle_intensity)
                elseif ActiveEffects.timecycle then
                    ClearTimecycleModifier()
                end
                ActiveEffects.timecycle = resolved.timecycle
            elseif resolved.timecycle then
                SetTimecycleModifierStrength(resolved.timecycle_intensity)
            end

            -- Apply animpostfx
            if resolved.animpostfx ~= ActiveEffects.animpostfx then
                if ActiveEffects.animpostfx then
                    AnimpostfxStop(ActiveEffects.animpostfx)
                end
                if resolved.animpostfx then
                    AnimpostfxPlay(resolved.animpostfx, 0, true)
                end
                ActiveEffects.animpostfx = resolved.animpostfx
            end

            -- Apply audio mode
            if resolved.audio_mode ~= ActiveEffects.audioMode then
                SetAudioSpecialEffectMode(resolved.audio_mode)
                ActiveEffects.audioMode = resolved.audio_mode
            end

            -- Apply movement rate
            if resolved.movement_rate ~= ActiveEffects.movementRate then
                SetPedMoveRateOverride(ped, math.max(0.0, resolved.movement_rate))
                ActiveEffects.movementRate = resolved.movement_rate
            end

            -- Screen overlay
            ActiveEffects.screenOverlay = resolved.screen_alpha > 0 and math.floor(resolved.screen_alpha) or nil

            -- Controls
            ActiveEffects.controlsDisabled = resolved.disable_controls

            -- Force ragdoll
            if resolved.force_ragdoll and not IsPedRagdoll(ped) then
                SetPedToRagdoll(ped, 5000, 5000, 0, true, true, false)
            end

            ::continue::
        end
    end)
end)

-- Reset on death/respawn
AddEventHandler('playerSpawned', function()
    GSW.ResetAllFX()
end)
