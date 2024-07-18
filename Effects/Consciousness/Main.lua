local EffectConfig = {}

local function updateEntityConciousnessLevel(entityConciousnessData)
    local level = entityConciousnessData.level
    local goal = entityConciousnessData.goal
    local accl = entityConciousnessData.accl

    if level ~= goal then
        local delta = (goal > level) and accl or -accl
        level = level + delta
        if (delta > 0 and level > goal) or (delta < 0 and level < goal) then
            level = goal
        end
    end

    return math.min(math.max(level, 0.0), 1.0)
end

Effect_Consciousness = {
    OnDamageEvent = function(entityHandle, entityData, damageEventData)
        if not EffectConfig.enabled then return false, nil end
        local triggerEffect, duration = false, entityData.effectData["Conciousness"].duration or 0

        for woundId, woundData in pairs(damageEventData.Wounds) do
            local ucWoundData = woundData["Unconsciousness"]

            if ucWoundData ~= nil then
                triggerEffect = true
                duration = duration + math.random(ucWoundData.duration[1], ucWoundData.duration[2])
            end
        end

        if triggerEffect == true then
            return true, {
                max_alpha = EffectConfig.max_alpha,                -- Move this to a which is lesser, Server Effect Config or Client Effect Config
                disabled_controls = EffectConfig.disable_controls, -- Move this to a, if client has config, than client, else server
                duration = duration,                               -- Move this to a calculation
            }
        else
            return false, nil
        end
    end,

    OnEntityUpate = function(entityHandle, entityData, effectData, gameTimer)
        local entityConciousnessData = entityData.conciousness

        -- Update consciousness level
        local conciousnessLevel = updateEntityConciousnessLevel(entityConciousnessData)

        if conciousnessLevel <= 0.0 then
            conciousnessLevel = 0.0

            if entityData.isPlayer then
                -- In the future can add a animation here
                DrawRect(0.0, 0.0, 5.0, 5.0, 0, 0, 0, effectData.max_alpha)
                Utils.DisableControlsTable(effectData.disabled_controls)

                if EffectConfig.auditory_effects then
                    SetAudioSpecialEffectMode(2)
                end
            end

            SetPedToRagdoll(entityHandle, 10, 10, 2, true, true, true)
        elseif conciousnessLevel <= 0.5 then
            if entityData.isPlayer then
                DrawRect(0.0, 0.0, 5.0, 5.0, 0, 0, 0, effectData.max_alpha * (1 - (conciousnessLevel / 0.5)))
            end
        elseif conciousnessLevel > 1.0 then
            conciousnessLevel = 1.0
        end

        if gameTimer >= effectData.duration then
            entityConciousnessData.goal = 1.0
        end
    end,
}

CEntity.AppendData("conciousness", {
    level = 1.0, -- Current level of conciousness
    goal = 1.0,  -- Goal to move the current level towards
    accl = 0.01  -- Rate at which the current level moves towards goal
})
CEffect.Register("Conciousness", Effect_Consciousness)
