--[[
    TODO for V2

    This now, per hit, internally handles the effects.
    Effects are just tables containing data, no longer handle anything on their own
]]

local TimeBetweenHitsMasterTable = {}

---Initiate Wound Handler to Trigger Effects
---@param hitData table Wound Data
function InitWoundHandler(hitData)
	if hitData.DamageData.timeBetweenDamages then
		local timeout = TimeBetweenHitsMasterTable[hitData.Entity]?[hitData.DamageHash] or 0
		if GetGameTimer() < timeout then
			return
		else
			TimeBetweenHitsMasterTable[hitData.Entity][hitData.DamageHash] = GetGameTimer() + hitData.DamageData.timeBetweenDamages
		end
	end
    --print("\n\nNew Hit!")

    local isArmorActive = IsArmorActive(hitData.Entity, hitData.ArmorData, hitData.BoneGroup, hitData.DamageData.Wound)
    local specialAmmo = GetAmmoData(hitData.Shooter, hitData.DamageHash)
    local effectsTriggered = {
        Blackout = false,
        Bleedout = false,
        BoneFracture = false,
        Concussion = false,
        Damage = false,
        Paralyzation = false,
        Ragdoll = false,
        Shock = false,
        TBI = false,
        TunnelVision = false,
    }

    --print("Armor Active: " .. tostring(isArmorActive) .. " with bone group " .. hitData.BoneGroup)

    if specialAmmo ~= nil then
        --print("Special Ammo!")

        if specialAmmo.AvoidAllArmor ~= nil and specialAmmo.AvoidAllArmor == true then
            isArmorActive = false

            --print("Special Ammos voids armor!")
        end
    end

    if Config.System.MakeInjuredPedsPersistent then
        SetPedPersistent(hitData.Entity)
        --print("Set entity to be persistent")
    end

    PlayPain(hitData.Entity, 15, 0.0, true)
    --print("Played Pain")

    -- Blackout
    local blackoutWoundData = hitData.WoundData.EffectSettings.Blackout

    if blackoutWoundData and blackoutWoundData.Enabled and (not Config.Effects.Blackout.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, blackoutWoundData.Odds) == 1 and not isArmorActive then
        DoBlackoutToPed(hitData.Entity, blackoutWoundData, hitData.BoneGroup)
        effectsTriggered.Blackout = true
        --print("Blackout Triggered")
    end

    -- Bleedout
    local bleedoutWoundData = hitData.WoundData.EffectSettings.Bleedout

    if bleedoutWoundData and bleedoutWoundData.Enabled and math.random(1, bleedoutWoundData.Odds) == 1 and not isArmorActive then
        local bleedId = DoBleedoutToPed(hitData.Entity, bleedoutWoundData, hitData.BoneGroup, hitData.LocalHitCoords, isArmorActive)
        effectsTriggered.Bleedout = bleedId
        --print("Bleedout Triggered")
    end

    -- Bone Fracture
    local boneFractureWoundData = hitData.WoundData.EffectSettings.BoneFracture

    if boneFractureWoundData and boneFractureWoundData.Enabled and math.random(1, boneFractureWoundData.Odds) == 1 and IsPedHuman(hitData.Entity) then
        DoBoneFractureToPed(hitData.Entity, boneFractureWoundData, hitData.BoneData, hitData.BoneGroup)
        effectsTriggered.BoneFracture = true
        --print("Sent bone fracture request")
    end

    -- Concussion
    local concussionWoundData = hitData.WoundData.EffectSettings.Concussion

    if concussionWoundData and concussionWoundData.Enabled and (not Config.Effects.Concussion.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, concussionWoundData.Odds) == 1 then
        DoConcussionToPed(hitData.Entity, concussionWoundData, hitData.BoneGroup)
        effectsTriggered.Concussion = true
        --print("Concussion Triggered")
    end

    -- Damage
    local damageWoundData = hitData.WoundData.EffectSettings.Damage

    if damageWoundData and damageWoundData.Enabled and math.random(1, damageWoundData.Odds) == 1 then
        DoDamageToPed(hitData.Entity, damageWoundData, hitData.ArmorData, hitData.BoneGroup, hitData.DamageData.Wound,
            specialAmmo, isArmorActive, hitData.Distance, hitData)
        effectsTriggered.Damage = true
        --print("Damage Triggered")
    end

    -- Paralyzation
    if hitData.DamageData.Flags.CanPenetrate and not isArmorActive then
        DoParalyzationToPed(hitData.Entity, hitData.DamageData.Flags.IsDeepPen, hitData.LocalHitCoords)
        effectsTriggered.Paralyzation = true
        --print("Sent paralyzation request")
    end

    -- Ragdoll
    local ragdollWoundData = hitData.WoundData.EffectSettings.Ragdoll

    if ragdollWoundData and ragdollWoundData.Enabled and (math.random(1, ragdollWoundData.Odds) == 1 or hitData.BoneData.InstaRagdoll) then
        DoRagdollToPed(hitData.Entity, ragdollWoundData, hitData.BoneGroup, hitData.ArmorData, hitData.DamageData.Wound, isArmorActive)
        effectsTriggered.Ragdoll = true
        --print("Ragdoll Triggered")
    end

    -- Shock
    local shockWoundData = hitData.WoundData.EffectSettings.Shock

    if shockWoundData and shockWoundData.Enabled and math.random(1, shockWoundData.Odds) == 1 and not isArmorActive then
        DoShockToPed(hitData.Entity, shockWoundData)
        effectsTriggered.Shock = true
        --print("Shock Triggered")
    end

    -- TBI
    local tbiWoundData = hitData.WoundData.EffectSettings.TBI

    if tbiWoundData and tbiWoundData.Enabled and (not Config.Effects.TBI.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, tbiWoundData.Odds) == 1 then
        DoTBIToPed(hitData.Entity, tbiWoundData, hitData.BoneGroup)
        effectsTriggered.TBI = true
        --print("TBI Triggered")
    end

    -- Tunnel Vision
    local tunnelVisionWoundData = hitData.WoundData.EffectSettings.TunnelVision

    if tunnelVisionWoundData and tunnelVisionWoundData.Enabled and hitData.Entity == PlayerPedId() then
        TriggerTunnelVision(tunnelVisionWoundData, hitData.BoneGroup)
        effectsTriggered.TunnelVision = true
        --print("TunnelVision Triggered")
    end

    NewWoundToEntity(hitData, isArmorActive, effectsTriggered)
end
