--[[
    In the future may want to swap EffectConfig references to something attached to entityData
]]
local EffectConfig = {}

Effect_Consciousness = {
    Start = function(entityHandle, entityData, damageEventData)
        if not EffectConfig.enabled then return false, nil end

        return true, "consciousness", {
            max_alpha = EffectConfig.max_alpha,                -- Move this to a which is lesser, Server Effect Config or Client Effect Config
            disabled_controls = EffectConfig.disable_controls, -- Move this to a, if client has config, than client, else server
            duration = 10000,                                  -- Move this to a calculation
        }
    end,

    Update = function(entityHandle, entityData, effectData, gameTimer)
        local shouldContinue = true
        local conciousnessLevel = entityData.conciousness_level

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

        -- In the future can add a animation here
        if gameTimer >= effectData.duration then
            shouldContinue = false
        end

        return entityData, shouldContinue
    end,

    Terminate = function(entityHandle, entityData)
        entityData.conciousness_level = 1.0

        return entityData
    end,
}

WEntity.AppendEntityData("conciousness_level", 1.0)
CEffect.Register("Conciousness", Effect_Consciousness)
