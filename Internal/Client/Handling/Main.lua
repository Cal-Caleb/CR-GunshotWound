---Initiate Wound Handler to Trigger Effects
---@param hitData table Wound Data
function InitWoundHandler(hitData)
    if GLOBAL_FLAG_PLAYER_INVINCIBLE == true and hitData.Entity == PlayerPedId() then return end

    SLog("New Hit!")

    local specialAmmo = GetAmmoData(hitData.Shooter, hitData.DamageHash)

    SLog("Armor Active: " .. tostring(hitData.ArmorActive) .. " with bone group " .. hitData.BoneGroup)

    if specialAmmo ~= nil then
        SLog("Special Ammo!")

        if specialAmmo.AvoidAllArmor ~= nil and specialAmmo.AvoidAllArmor == true then
            hitData.ArmorActive = false

            SLog("Special Ammos voids armor!")
        end
    end

    if Config.System.MakeInjuredPedsPersistent then
        SetPedPersistent(hitData.Entity)
        SLog("Set entity to be persistent")
    end

    PlayPain(hitData.Entity, 15, 0.0)
    SLog("Played Pain")

    -- Blackout
    local blackoutWoundData = hitData.WoundData.EffectSettings.Blackout

    if blackoutWoundData and blackoutWoundData.Enabled and (not EFTCFG_BLACKOUT.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, blackoutWoundData.Odds) == 1 and not hitData.ArmorActive then
        TriggerEffect("BLACKOUT", hitData.Entity, hitData)
        SLog("Blackout Triggered")
    end

    -- Bleedout
    local bleedoutWoundData = hitData.WoundData.EffectSettings.Bleedout

    if bleedoutWoundData and bleedoutWoundData.Enabled and math.random(1, bleedoutWoundData.Odds) == 1 then
        TriggerEffect("BLEEDOUT", hitData.Entity, hitData)
        SLog("Bleedout Triggered")
    end

    -- Bone Fracture
    local boneFractureWoundData = hitData.WoundData.EffectSettings.BoneFracture

    if boneFractureWoundData and boneFractureWoundData.Enabled and math.random(1, boneFractureWoundData.Odds) == 1 and IsPedHuman(hitData.Entity) then
        TriggerEffect("BONE_FRACTURE", hitData.Entity, hitData)
        SLog("Bone Fracture Triggered")
    end

    -- Concussion
    local concussionWoundData = hitData.WoundData.EffectSettings.Concussion

    if concussionWoundData and concussionWoundData.Enabled and (not EFTCFG_CONCUSSION.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, concussionWoundData.Odds) == 1 then
        TriggerEffect("CONCUSSION", hitData.Entity, hitData)
        SLog("Concussion Triggered")
    end

    -- Damage
    local damageWoundData = hitData.WoundData.EffectSettings.Damage

    if damageWoundData and damageWoundData.Enabled and math.random(1, damageWoundData.Odds) == 1 then
        -- This didnt change due to it being a one-frame effect.
        DoDamageToPed(hitData.Entity, damageWoundData, hitData.ArmorData, hitData.BoneGroup, hitData.DamageData.Wound,
            specialAmmo, hitData.ArmorActive, hitData.Distance)
        SLog("Damage Triggered")
    end

    -- Paralyzation
    if hitData.DamageData.Flags.CanPenetrate and not hitData.ArmorActive then
        --DoParalyzationToPed(hitData.Entity, hitData.DamageData.Flags.IsDeepPen, hitData.LocalHitCoords)
        SLog("Sent paralyzation request")
    end

    -- Ragdoll
    local ragdollWoundData = hitData.WoundData.EffectSettings.Ragdoll

    if ragdollWoundData and ragdollWoundData.Enabled and (math.random(1, ragdollWoundData.Odds) == 1 or hitData.BoneData.InstaRagdoll) then
        -- This didnt change due to it being a one-frame effect.
        DoRagdollToPed(hitData.Entity, ragdollWoundData, hitData.BoneGroup, hitData.ArmorData, hitData.DamageData.Wound)
        SLog("Ragdoll Triggered")
    end

    -- Shock
    local shockWoundData = hitData.WoundData.EffectSettings.Shock

    if shockWoundData and shockWoundData.Enabled and math.random(1, shockWoundData.Odds) == 1 and not hitData.ArmorActive then
        --DoShockToPed(hitData.Entity, shockWoundData)
        SLog("Shock Triggered")
    end

    -- TBI
    local tbiWoundData = hitData.WoundData.EffectSettings.TBI

    if tbiWoundData and tbiWoundData.Enabled and (not Config.Effects.TBI.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, tbiWoundData.Odds) == 1 then
        --DoTBIToPed(hitData.Entity, tbiWoundData, hitData.BoneGroup)
        SLog("TBI Triggered")
    end

    -- Tunnel Vision
    local tunnelVisionWoundData = hitData.WoundData.EffectSettings.TunnelVision

    if tunnelVisionWoundData and tunnelVisionWoundData.Enabled and hitData.Entity == PlayerPedId() then
        --TriggerTunnelVision(tunnelVisionWoundData, hitData.BoneGroup)
        SLog("TunnelVision Triggered")
    end
end
