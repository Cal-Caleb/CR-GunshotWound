--[[
    Impact Ragdoll System
    Handles weapon-impact knockdowns separate from blood-loss ragdolling.
    Called from wound_handler when penetrating force exceeds threshold.
    Works for all entities.
]]

--- Apply impact ragdoll to an entity
---@param entity number
---@param ragdollCfg table Config.Effects.ragdoll
---@param armorProtection table|false Armor data if active
function GSW.ApplyRagdoll(entity, ragdollCfg, armorProtection)
    if not DoesEntityExist(entity) or IsEntityDead(entity) then return end
    if IsPedRagdoll(entity) then return end

    local minDuration = ragdollCfg.min_duration or 500
    local maxDuration = ragdollCfg.max_duration or 3000

    -- Armor reduces ragdoll duration
    if armorProtection then
        local armorMult = ragdollCfg.armor_duration_multiplier or 0.5
        minDuration = math.floor(minDuration * armorMult)
        maxDuration = math.floor(maxDuration * armorMult)
    end

    local duration = math.random(minDuration, maxDuration)
    SetPedToRagdoll(entity, duration, duration, 0, true, true, false)
end
