--[[
    NPC Behavior System
    Applies wound effects to AI humans and animals that we locally own.
    Covers everything the player FX system does, but via ped tasks and
    native calls instead of screen effects.

    Effects applied:
      - Injured walkstyle based on blood loss / fracture
      - Movement rate reduction from pain/blood loss/fractures
      - Ragdoll from blood loss tiers, shock, unconsciousness
      - Pain vocalization (screaming, whimpering)
      - Flee behavior when lightly wounded
      - Cower/surrender when severely wounded
      - Death when vitals reach lethal thresholds
      - Animal-specific behaviors (limp, collapse)
]]

local ManagedNPCs = {}  -- [entity] = { lastUpdate, currentBehavior }

-- Animal model hashes (common GTA V animals)
local ANIMAL_MODELS = {}
local ANIMAL_MODEL_NAMES = {
    "a_c_boar", "a_c_cat_01", "a_c_chickenhawk", "a_c_chimp",
    "a_c_cow", "a_c_coyote", "a_c_crow", "a_c_deer",
    "a_c_dolphin", "a_c_fish", "a_c_hen", "a_c_husky",
    "a_c_mtlion", "a_c_pig", "a_c_pigeon", "a_c_poodle",
    "a_c_pug", "a_c_rabbit_01", "a_c_rat", "a_c_retriever",
    "a_c_rottweiler", "a_c_shepherd", "a_c_westy",
    "a_c_cormorant", "a_c_seagull", "a_c_sharkhammer",
    "a_c_sharktiger", "a_c_stingray",
}

--- Check if an entity is an animal
---@param entity number
---@return boolean
function GSW.IsAnimal(entity)
    if not DoesEntityExist(entity) then return false end
    local model = GetEntityModel(entity)

    -- Cache animal model hashes on first call
    if GSW.TableCount(ANIMAL_MODELS) == 0 then
        for _, name in ipairs(ANIMAL_MODEL_NAMES) do
            local hash = GetHashKey(name)
            ANIMAL_MODELS[hash] = true
        end
    end

    return ANIMAL_MODELS[model] == true
end

--- Get scaled vitals for entity type (animals have less blood, faster HR)
---@param entity number
---@return number bloodVolume, number baseHR
function GSW.GetEntityVitalScaling(entity)
    if GSW.IsAnimal(entity) then
        -- Animals: smaller blood volume, higher resting HR
        local model = GetEntityModel(entity)
        -- Large animals (cows, boars, deer, mountain lion)
        local largeAnimals = {
            [GetHashKey("a_c_boar")] = true,
            [GetHashKey("a_c_cow")] = true,
            [GetHashKey("a_c_deer")] = true,
            [GetHashKey("a_c_mtlion")] = true,
        }
        if largeAnimals[model] then
            return 4000, 60   -- Large animals: ~4L blood, 60 BPM
        end

        -- Medium animals (dogs, coyotes)
        local medAnimals = {
            [GetHashKey("a_c_coyote")] = true,
            [GetHashKey("a_c_husky")] = true,
            [GetHashKey("a_c_retriever")] = true,
            [GetHashKey("a_c_rottweiler")] = true,
            [GetHashKey("a_c_shepherd")] = true,
            [GetHashKey("a_c_poodle")] = true,
            [GetHashKey("a_c_westy")] = true,
            [GetHashKey("a_c_pug")] = true,
        }
        if medAnimals[model] then
            return 1500, 100  -- Medium dogs: ~1.5L blood, 100 BPM
        end

        -- Small animals (cats, rabbits, rats, birds)
        return 500, 150       -- Small: ~500mL blood, 150 BPM
    end

    -- Human peds: standard values (from config)
    return nil, nil  -- Use defaults from config
end

--- Apply behavioral effects to a single NPC based on their vitals
---@param entity number
---@param vitals table
local function UpdateNPCBehavior(entity, vitals)
    if not DoesEntityExist(entity) or IsEntityDead(entity) then return end
    if entity == PlayerPedId() then return end  -- Skip player

    local managed = ManagedNPCs[entity]
    if not managed then
        managed = { lastUpdate = 0, currentBehavior = "normal", walkstyleApplied = nil }
        ManagedNPCs[entity] = managed
    end

    local bloodPercent = vitals.blood_volume / vitals.max_blood
    local isAnimal = GSW.IsAnimal(entity)

    -- ===== DEATH FROM VITALS =====
    -- NPCs die when: blood runs out, consciousness hits 0 with no blood, or cardiac arrest timer expires
    if vitals.blood_volume <= 0 or (vitals.consciousness <= 0 and bloodPercent < 0.3) then
        if not IsEntityDead(entity) then
            SetEntityHealth(entity, 0)
            ManagedNPCs[entity] = nil
        end
        return
    end

    -- ===== CARDIAC ARREST =====
    if vitals.in_cardiac_arrest then
        if not IsPedRagdoll(entity) then
            SetPedToRagdoll(entity, 30000, 30000, 0, true, true, false)
        end
        managed.currentBehavior = "cardiac_arrest"
        return
    end

    -- ===== UNCONSCIOUS =====
    if vitals.consciousness <= 19 then
        if not IsPedRagdoll(entity) then
            SetPedToRagdoll(entity, 15000, 15000, 0, true, true, false)
        end
        -- Stop all tasks
        ClearPedTasks(entity)
        managed.currentBehavior = "unconscious"
        return
    end

    -- ===== SEMICONSCIOUS (staggering, falling) =====
    if vitals.consciousness <= 39 then
        -- Intermittent ragdoll
        if math.random(1, 6) == 1 and not IsPedRagdoll(entity) then
            SetPedToRagdoll(entity, math.random(1000, 3000), math.random(1000, 3000), 0, true, true, false)
        end
        SetPedMoveRateOverride(entity, 0.3)
        managed.currentBehavior = "semiconscious"
        return
    end

    -- ===== SEVERE BLOOD LOSS (tier 4-5) =====
    if bloodPercent < 0.30 then
        -- Cower / stop fighting
        if not isAnimal and managed.currentBehavior ~= "severe" then
            ClearPedTasks(entity)
            TaskCower(entity, -1)
            managed.currentBehavior = "severe"
        end

        SetPedMoveRateOverride(entity, 0.3)

        -- Ragdoll chance
        if math.random(1, 4) == 1 and not IsPedRagdoll(entity) then
            SetPedToRagdoll(entity, math.random(2000, 5000), math.random(2000, 5000), 0, true, true, false)
        end

        -- Animals collapse
        if isAnimal and not IsPedRagdoll(entity) then
            SetPedToRagdoll(entity, 5000, 5000, 0, true, true, false)
        end

        -- Walkstyle
        GSW._ApplyNPCWalkstyle(entity, "move_m@injured", managed)
        return
    end

    -- ===== MODERATE BLOOD LOSS (tier 2-3) =====
    if bloodPercent < 0.70 then
        SetPedMoveRateOverride(entity, math.max(0.5, bloodPercent))

        -- Flee if in combat
        if not isAnimal and managed.currentBehavior ~= "moderate_flee" then
            if IsPedInCombat(entity, 0) or IsPedFleeing(entity) then
                -- Let them keep fleeing
            else
                -- Make them flee from danger
                local playerPed = PlayerPedId()
                TaskSmartFleePed(entity, playerPed, 100.0, -1, false, false)
                managed.currentBehavior = "moderate_flee"
            end
        end

        -- Pain vocalizations
        if math.random(1, 15) == 1 then
            PlayPain(entity, 10, 0.0, true)
        end

        -- Occasional stumble
        if math.random(1, 12) == 1 and not IsPedRagdoll(entity) then
            SetPedToRagdoll(entity, 500, 500, 0, true, true, false)
        end

        GSW._ApplyNPCWalkstyle(entity, "move_m@injured", managed)
        return
    end

    -- ===== MILD BLOOD LOSS (tier 1) =====
    if bloodPercent < 0.90 then
        SetPedMoveRateOverride(entity, 0.85)
        GSW._ApplyNPCWalkstyle(entity, "move_m@injured", managed)

        -- Occasional pain sounds
        if math.random(1, 25) == 1 then
            PlayPain(entity, 5, 0.0, true)
        end

        managed.currentBehavior = "mild"
        return
    end

    -- ===== PAIN-ONLY (no significant blood loss yet) =====
    if vitals.pain > 45 then
        SetPedMoveRateOverride(entity, math.max(0.6, 1.0 - (vitals.pain / 150)))

        if vitals.pain > 70 and math.random(1, 10) == 1 then
            PlayPain(entity, 15, 0.0, true)
        end

        -- High pain: NPC cowers or flees
        if vitals.pain > 70 and not isAnimal and managed.currentBehavior ~= "pain_flee" then
            TaskSmartFleePed(entity, PlayerPedId(), 50.0, -1, false, false)
            managed.currentBehavior = "pain_flee"
        end
        return
    end

    -- ===== FRACTURE EFFECTS =====
    local fractures = GSW.GetAllFractures(entity)
    if GSW.TableCount(fractures) > 0 then
        local worstPenalty = 1.0
        local needsWalkstyle = false

        for zone, frac in pairs(fractures) do
            if not frac.splinted then
                local fracCfg = Config.Effects and Config.Effects.fracture or {}

                -- Leg fractures
                if zone == 7 or zone == 8 then
                    local cfg = fracCfg.leg or {}
                    worstPenalty = math.min(worstPenalty, cfg.movement_penalty or 0.35)
                    needsWalkstyle = true
                end
                -- Foot
                if zone == 9 then
                    local cfg = fracCfg.foot or {}
                    worstPenalty = math.min(worstPenalty, cfg.movement_penalty or 0.50)
                    needsWalkstyle = true
                end
                -- Spine
                if zone == 1 then
                    local cfg = fracCfg.spine or {}
                    if cfg.paralysis then
                        if not IsPedRagdoll(entity) then
                            SetPedToRagdoll(entity, 30000, 30000, 0, true, true, false)
                        end
                        return
                    end
                end
            end
        end

        if worstPenalty < 1.0 then
            SetPedMoveRateOverride(entity, worstPenalty)
        end
        if needsWalkstyle then
            GSW._ApplyNPCWalkstyle(entity, "move_m@injured", managed)
        end
    end
end

--- Apply walkstyle to NPC if not already applied
---@param entity number
---@param walkstyle string
---@param managed table
function GSW._ApplyNPCWalkstyle(entity, walkstyle, managed)
    if managed.walkstyleApplied == walkstyle then return end
    if GSW.IsAnimal(entity) then return end  -- Animals don't use human walkstyles

    RequestAnimSet(walkstyle)
    local attempts = 0
    while not HasAnimSetLoaded(walkstyle) and attempts < 10 do
        Wait(10)
        attempts = attempts + 1
    end
    if HasAnimSetLoaded(walkstyle) and not IsPedRagdoll(entity) then
        SetPedMovementClipset(entity, walkstyle, 0.25)
        managed.walkstyleApplied = walkstyle
    end
end

-- =========================================================================
-- MAIN NPC UPDATE LOOP
-- =========================================================================
GSW.OnReady(function()
    Citizen.CreateThread(function()
        while true do
            Wait(1000)  -- 1 second update for NPC behavior

            for entity, vitals in pairs(GSW.GetAllTrackedEntities()) do
                if entity ~= PlayerPedId() then
                    -- Only manage entities we own locally
                    if GSW.IsEntityOwnedLocally(entity) then
                        UpdateNPCBehavior(entity, vitals)
                    end
                end
            end

            -- Clean up managed NPCs that no longer exist
            for entity in pairs(ManagedNPCs) do
                if not DoesEntityExist(entity) or IsEntityDead(entity) then
                    ManagedNPCs[entity] = nil
                end
            end
        end
    end)
end)
