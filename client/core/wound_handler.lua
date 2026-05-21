--[[
    Wound Processing Pipeline
    Receives hit data from detection.lua and processes the V2 penetration
    matrix to determine wound outcomes: bleeding, fractures, organ damage,
    pain, ragdoll, concussion, etc.

    Entity-agnostic: works for players, AI humans, and AI animals.
]]

-- Organ type name mapping for bone_groups.yaml "ot" field
local ORGAN_TYPES = {
    [1] = "brain",
    [2] = "eyes",
    [3] = "airway",
    [4] = "heart_lungs",
    [5] = "abdominal",
    [6] = "pelvis",
    [7] = "major_vessels",
    [8] = "muscle",
}

--- Main wound processing function. Called by detection.lua.
---@param hitData table Hit data packet from ProcessHit()
function GSW.ProcessWound(hitData)
    local entity      = hitData.entity
    local woundData   = hitData.wound_data
    local weaponData  = hitData.weapon_data
    local boneZone    = hitData.bone_zone
    local bgData      = hitData.bone_group_data
    local armorData   = hitData.armor_data
    local side        = hitData.impact_side

    -- Ensure entity has vitals tracking
    local vitals = GSW.GetVitals(entity)

    -- =====================================================================
    -- ARMOR CHECK
    -- =====================================================================
    local armorProtection = GSW.IsArmorActive(entity, armorData, boneZone, weaponData.wound)
    local armorBlocked = false
    local fragmentFromArmor = false

    -- Check if special ammo bypasses armor
    local specialAmmo = GSW.GetAmmoData(hitData.shooter, hitData.weapon_hash)
    if specialAmmo and specialAmmo.avoid_all_armor then
        armorProtection = false
    end

    if armorProtection then
        local dmgMulti = armorProtection[1] or 1.0
        local fragChance = armorProtection[2] or 0

        if dmgMulti <= 0 then
            -- Armor fully blocks this wound type
            armorBlocked = true
        end

        -- Armor fragmentation (spalling)
        if fragChance > 0 and math.random() < fragChance then
            fragmentFromArmor = true
        end
    end

    -- =====================================================================
    -- PENETRATION CALCULATION
    -- =====================================================================
    local sideName = GSW.GetSideName(side)
    local sideData = bgData[sideName] or bgData.front or {}

    -- Get tissue data for the calculated penetration level
    local penForce = woundData.penetrating_force or 0

    -- Ammo modifiers
    if specialAmmo then
        penForce = penForce * (specialAmmo.damage_multiplier or 1.0)
    end

    -- Armor reduces penetrating force
    if armorProtection and not armorBlocked then
        penForce = penForce * (armorProtection[1] or 1.0)
    end

    local pd = sideData.pd or 0.5  -- Projectile density (tissue resistance)
    local penLevel = GSW.CalculatePenetrationLevel(penForce, pd)

    -- If armor fully blocked, still apply blunt force trauma at pen level 0
    if armorBlocked then
        penLevel = 0
    end

    -- Get tissue properties at this penetration level
    local penData = sideData[tostring(penLevel)] or sideData[penLevel] or {}
    local arteryDensity = penData.ad or 0
    local boneDensity = penData.bd or 0
    local organDensity = penData.od or 0
    local organType = penData.ot or 0
    local isFatal = penData.fat or false
    local hasBoneFracture = penData.bf or false

    -- =====================================================================
    -- DETERMINE NUMBER OF WOUNDS
    -- =====================================================================
    local numWounds = woundData.number_of_wounds or 1
    if type(numWounds) == "table" then
        numWounds = math.random(numWounds[1] or 1, numWounds[2] or 1)
    end

    -- Bone group damage modifier
    local zoneMod = 1.0
    if woundData.bone_group_modifiers and woundData.bone_group_modifiers[boneZone] then
        zoneMod = woundData.bone_group_modifiers[boneZone]
    end

    -- =====================================================================
    -- PROCESS EACH WOUND
    -- =====================================================================
    local woundResults = {
        bleeds = {},
        fractures = {},
        organs_hit = {},
        total_pain = 0,
        total_bleed = 0,
        has_arterial = false,
        has_internal = false,
        caused_ragdoll = false,
        caused_concussion = false,
    }

    for i = 1, numWounds do
        -- ARTERIAL HIT
        local isArterial = false
        local arterialChance = (woundData.arterial_chance or 0) + (arteryDensity * 0.1)
        if math.random() < arterialChance and not armorBlocked then
            isArterial = true
            woundResults.has_arterial = true
        end

        -- BLEED RATE
        local bleedRate = woundData.bleed_rate or 0
        bleedRate = bleedRate * zoneMod
        if isArterial then
            bleedRate = bleedRate * 3.0  -- Arterial bleeds are ~3x worse
        end
        if armorProtection and not armorBlocked then
            bleedRate = bleedRate * (armorProtection[1] or 1.0)
        end

        -- INTERNAL BLEEDING
        local isInternal = false
        local internalChance = (woundData.internal_bleed_chance or 0) + (organDensity * 0.05)
        if math.random() < internalChance and not armorBlocked then
            isInternal = true
            woundResults.has_internal = true
        end

        -- EXIT WOUND (increases bleed rate)
        local hasExit = false
        if math.random() < (woundData.exit_wound_chance or 0) and penLevel >= 2 and not armorBlocked then
            hasExit = true
            bleedRate = bleedRate * 1.5
        end

        -- FRAGMENTATION (increases wound count and pain)
        local hasFragmentation = false
        local fragChance = woundData.fragmentation_chance or 0
        if fragmentFromArmor then fragChance = fragChance + 0.3 end
        if math.random() < fragChance and not armorBlocked then
            hasFragmentation = true
            bleedRate = bleedRate * 1.3
        end

        woundResults.total_bleed = woundResults.total_bleed + bleedRate

        -- Store bleed info for bleeding system
        woundResults.bleeds[#woundResults.bleeds + 1] = {
            zone = boneZone,
            rate = bleedRate,
            arterial = isArterial,
            internal = isInternal,
            exit_wound = hasExit,
            fragmented = hasFragmentation,
        }

        -- BONE FRACTURE
        if (hasBoneFracture or boneDensity > 0.6) and not armorBlocked then
            local fractureChance = boneDensity * 0.5
            if penLevel >= 3 then fractureChance = fractureChance + 0.3 end
            if math.random() < fractureChance then
                woundResults.fractures[#woundResults.fractures + 1] = {
                    zone = boneZone,
                }
            end
        end

        -- ORGAN DAMAGE
        if organType > 0 and organDensity > 0 and not armorBlocked then
            local organChance = organDensity * (woundData.projectile_width or 1.0) * 0.2
            if penLevel >= 2 then organChance = organChance + 0.2 end
            if math.random() < organChance then
                woundResults.organs_hit[#woundResults.organs_hit + 1] = {
                    zone = boneZone,
                    organ_type = organType,
                    organ_name = ORGAN_TYPES[organType] or "unknown",
                    severity = math.min(1.0, penLevel / 4),
                }
            end
        end

        -- PAIN
        local painAmount = woundData.pain or 0
        painAmount = painAmount * zoneMod
        if armorBlocked then
            painAmount = painAmount * 0.3  -- Armor still hurts but much less
        end
        if isArterial then
            local painCfg = Config.Effects and Config.Effects.pain or {}
            painAmount = painAmount + (painCfg.wound_pain and painCfg.wound_pain.arterial_bonus or 10)
        end
        woundResults.total_pain = woundResults.total_pain + painAmount
    end

    -- =====================================================================
    -- APPLY WOUND RESULTS
    -- =====================================================================

    -- Pain
    if woundResults.total_pain > 0 then
        GSW.AddPain(entity, woundResults.total_pain)
    end

    -- Bleeding
    for _, bleed in ipairs(woundResults.bleeds) do
        GSW.AddBleed(entity, bleed)
    end

    -- Fractures
    for _, fracture in ipairs(woundResults.fractures) do
        GSW.ApplyFracture(entity, fracture.zone)
        -- Fracture bonus pain
        local painCfg = Config.Effects and Config.Effects.pain or {}
        local fracBonus = painCfg.wound_pain and painCfg.wound_pain.fracture_bonus or 20
        GSW.AddPain(entity, fracBonus)
    end

    -- Organ damage
    for _, organ in ipairs(woundResults.organs_hit) do
        GSW.ApplyOrganDamage(entity, organ)
    end

    -- Instant fatality check (head penetration level 3+)
    if isFatal and penLevel >= 3 and not armorBlocked then
        if DoesEntityExist(entity) and not IsEntityDead(entity) then
            SetEntityHealth(entity, 0)
            return
        end
    end

    -- Concussion (head hits)
    if bgData.is_head and not armorBlocked then
        GSW.ApplyConcussion(entity, penLevel, woundData)
    end

    -- Impact ragdoll
    local ragdollCfg = Config.Effects and Config.Effects.ragdoll or {}
    if (woundData.penetrating_force or 0) >= (ragdollCfg.force_threshold or 3) then
        local baseChance = ragdollCfg.base_chance or 8
        local boneModifiers = ragdollCfg.bone_modifiers or {}
        local zoneModName = (GSW.ZoneNames[boneZone] or ""):lower():gsub(" ", "_")
        local boneMod = boneModifiers[zoneModName] or 5

        if ragdollCfg.headshot_always and bgData.is_head then
            GSW.ApplyRagdoll(entity, ragdollCfg, armorProtection)
            woundResults.caused_ragdoll = true
        elseif bgData.insta_ragdoll then
            GSW.ApplyRagdoll(entity, ragdollCfg, armorProtection)
            woundResults.caused_ragdoll = true
        elseif math.random(1, baseChance * boneMod) == 1 then
            GSW.ApplyRagdoll(entity, ragdollCfg, armorProtection)
            woundResults.caused_ragdoll = true
        end
    end

    -- Log the wound
    GSW.LogWound(entity, hitData, woundResults)

    -- Play pain vocalization for NPCs
    if not IsPedAPlayer(entity) and DoesEntityExist(entity) then
        local painScream = math.min(3, math.floor(woundResults.total_pain / 25))
        if painScream > 0 then
            PlayPain(entity, painScream * 5, 0.0, true)
        end
    end
end
