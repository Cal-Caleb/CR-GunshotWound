---Initiate Wound Handler to Trigger Effects
---@param hitData table Wound Data
function InitWoundHandler(hitData)
    if GLOBAL_FLAG_PLAYER_INVINCIBLE == true and hitData.Entity == PlayerPedId() then return end

    SLog("Armor Active: " .. tostring(hitData.ArmorActive) .. " with bone group " .. hitData.BoneGroup)

    -- Check for Special Ammos from MK2 Weapons
    local specialAmmo = GetAmmoData(hitData.Shooter, hitData.DamageHash)

    if specialAmmo ~= nil then
        SLog("Special Ammo!")

        if specialAmmo.AvoidAllArmor ~= nil and specialAmmo.AvoidAllArmor == true then
            hitData.ArmorActive = false

            SLog("Special Ammos voids armor!")
        end
    end

    -- TODO: MOVE THIS TO DETECTION
    hitData.AmmoData = specialAmmo

    -- Check for Ped Persistency
    if Config.System.MakeInjuredPedsPersistent then
        SetPedPersistent(hitData.Entity)
        SLog("Set entity to be persistent")
    end

    -- Check for Pain Sounds
    PlayPain(hitData.Entity, 15, 0.0)
    SLog("Played Pain")

    -- Trigger Effects
    local effectsToTrigger = GetRegisteredEffects()
    for _, effectName in pairs(effectsToTrigger) do
        TriggerEffect(effectName, hitData.Entity, hitData)
    end

    --[[
    local bleedoutWoundData = hitData.WoundData.EffectSettings.Bleedout

    if bleedoutWoundData and bleedoutWoundData.Enabled and math.random(1, bleedoutWoundData.Odds) == 1 then
        TriggerEffect("BLEEDOUT", hitData.Entity, hitData)
        SLog("Bleedout Triggered")
    end

    -- Paralyzation
    if hitData.DamageData.Flags.CanPenetrate and not hitData.ArmorActive then
        --DoParalyzationToPed(hitData.Entity, hitData.DamageData.Flags.IsDeepPen, hitData.LocalHitCoords)
        SLog("Sent paralyzation request")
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
    end]]
end
