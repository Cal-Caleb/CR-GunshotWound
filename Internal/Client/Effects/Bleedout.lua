local BEConfig = Config.Effects.Bleedout
local TBleedingEntities = {} -- Key: entity handle (ped), Value: Bleed data
local TPendingDecals = {}

---Gets Hole Delay Between TBleedingEntities and the Amount to bleed.
---@param WoundData table
---@param BoneGroup integer
---@param ArmorActive boolean
---@return integer|nil Delay
---@return integer Amount
---@return boolean IsArtery
---@return boolean WouldIsInternal
local function GetHoleInformation(WoundData, BoneGroup, ArmorActive)
    local WoundBleedData = WoundData.Normal[BoneGroup]
    if not WoundBleedData then
        -- Handle cases where BoneGroup might not exist in the WoundData (e.g., invalid bone)
        warn("Invalid BoneGroup provided to GetHoleInformation: " .. tostring(BoneGroup))
        return nil, 0, false, false
    end
    local WoundBleedAmount = WoundBleedData[1]
    local WoundBleedDelay = WoundBleedData[2]
    local WoundArteryOdds = WoundBleedData[3]
    local WoundInternalOdds = WoundBleedData[4]
    local WoundIsArtery = false
    local WoundIsInternal = false

    if WoundArteryOdds and WoundData.ArtieralDivider and math.random(1, WoundArteryOdds) == 1 then
        WoundBleedDelay = math.floor(WoundBleedDelay / WoundData.ArtieralDivider)
        WoundIsArtery = true
    end

    if ArmorActive then
        if WoundInternalOdds and math.random(1, WoundInternalOdds) == 1 then
            WoundIsInternal = true
        else
            -- If armor is active and it's not an internal wound, cancel the bleedout entirely
            return nil, 0, false, false
        end
    end

    return WoundBleedDelay, WoundBleedAmount, WoundIsArtery, WoundIsInternal
end

---Creates a New Bleeding Wound Entry
---@param bleedingEntity number Entity handle (ped)
---@param WData table
---@param BoneGroup integer
---@param VPos vector3
---@param armorActive boolean
local function CreateNewBleedingWound(bleedingEntity, WData, BoneGroup, VPos, armorActive)
    -- Ensure the entity exists before proceeding
    if not DoesEntityExist(bleedingEntity) then
        warn("Attempted to create bleeding wound for non-existent entity: " .. tostring(bleedingEntity))
        return
    end

    local BDelay, BAmount, WIsArtery, WIsInternal = GetHoleInformation(WData, BoneGroup, armorActive)

    if BDelay == nil then
        print("Bleedout cancelled for entity " .. bleedingEntity)
        return
    end

    -- Initialize entity data if it doesn't exist
    if not TBleedingEntities[bleedingEntity] then
        TBleedingEntities[bleedingEntity] = {
            Amount = BEConfig.DefaultBloodLevels,
            Wounds = {},
            Effects = {
                [1] = { -- Minimal Woozy
                    Amount     = BEConfig.DefaultBloodLevels * BEConfig.BloodLossEffects[1],
                    IsExecuted = false,
                    Settings   = {
                        Anim    = BEConfig.BloodLossEffectsSettings[1].WalkstyleAnimation,
                        Intsy   = BEConfig.BloodLossEffectsSettings[1].ScreenShakeIntensity,
                        RShould = BEConfig.BloodLossEffectsSettings[1].ShouldRagdoll,
                        RChance = BEConfig.BloodLossEffectsSettings[1].RagdollOdds,
                        RTiming = BEConfig.BloodLossEffectsSettings[1].RagdollTiming,
                        --SDarken = BEConfig.BloodLossEffectsSettings[5].ShouldDarkenScreen -- Example, ensure config exists
                    }
                },
                [2] = { -- Moderate Woozy, Slight Darken
                    Amount     = BEConfig.DefaultBloodLevels * BEConfig.BloodLossEffects[2],
                    IsExecuted = false,
                    Settings   = {
                        Anim    = BEConfig.BloodLossEffectsSettings[2].WalkstyleAnimation,
                        Intsy   = BEConfig.BloodLossEffectsSettings[2].ScreenShakeIntensity,
                        RShould = BEConfig.BloodLossEffectsSettings[2].ShouldRagdoll,
                        RChance = BEConfig.BloodLossEffectsSettings[2].RagdollOdds,
                        RTiming = BEConfig.BloodLossEffectsSettings[2].RagdollTiming,
                        --SDarken = BEConfig.BloodLossEffectsSettings[5].ShouldDarkenScreen
                    }
                },
                [3] = { -- Moderate Woozy, Heavy Darken
                    Amount     = BEConfig.DefaultBloodLevels * BEConfig.BloodLossEffects[3],
                    IsExecuted = false,
                    Settings   = {
                        Anim    = BEConfig.BloodLossEffectsSettings[3].WalkstyleAnimation,
                        Intsy   = BEConfig.BloodLossEffectsSettings[3].ScreenShakeIntensity,
                        RShould = BEConfig.BloodLossEffectsSettings[3].ShouldRagdoll,
                        RChance = BEConfig.BloodLossEffectsSettings[3].RagdollOdds,
                        RTiming = BEConfig.BloodLossEffectsSettings[3].RagdollTiming,
                        --SDarken = BEConfig.BloodLossEffectsSettings[5].ShouldDarkenScreen
                    }
                },
                [4] = { -- Blackout
                    Amount     = BEConfig.DefaultBloodLevels * BEConfig.BloodLossEffects[4],
                    IsExecuted = false,
                    Settings   = {
                        Anim    = BEConfig.BloodLossEffectsSettings[4].WalkstyleAnimation,
                        Intsy   = BEConfig.BloodLossEffectsSettings[4].ScreenShakeIntensity,
                        RShould = BEConfig.BloodLossEffectsSettings[4].ShouldRagdoll,
                        RChance = BEConfig.BloodLossEffectsSettings[4].RagdollOdds,
                        RTiming = BEConfig.BloodLossEffectsSettings[4].RagdollTiming,
                        --SDarken = BEConfig.BloodLossEffectsSettings[5].ShouldDarkenScreen
                    }
                },
                [5] = { -- Fatal
                    Amount     = BEConfig.DefaultBloodLevels * BEConfig.BloodLossEffects[5],
                    IsExecuted = false,
                    Settings   = {
                        Anim    = BEConfig.BloodLossEffectsSettings[5].WalkstyleAnimation,
                        Intsy   = BEConfig.BloodLossEffectsSettings[5].ScreenShakeIntensity,
                        RShould = BEConfig.BloodLossEffectsSettings[5].ShouldRagdoll,
                        RChance = BEConfig.BloodLossEffectsSettings[5].RagdollOdds,
                        RTiming = BEConfig.BloodLossEffectsSettings[5].RagdollTiming,
                        --SDarken = BEConfig.BloodLossEffectsSettings[5].ShouldDarkenScreen
                    }
                }
            }
        }
    end

    -- Add the new wound
    TBleedingEntities[bleedingEntity].Wounds[#TBleedingEntities[bleedingEntity].Wounds + 1] = {
        WBDelay  = BDelay,
        WBAmount = BAmount,
        WBPos    = VPos,
        WBBone   = BoneGroup,
        WBDraw   = not WIsInternal,
        Internal = { GetGameTimer(), 0 }, -- Initialize Internal Timer immediately
    }

    -- Increment state counters
    if WIsArtery then
        IncrementState(bleedingEntity, "ArteryBleeds")
    else
        IncrementState(bleedingEntity, "NormalBleeds")
    end

    print("Bleedout Internal for entity " .. bleedingEntity .. ": " .. tostring(WIsInternal))
end

--- Applies bleedout effects to a specific ped.
--- @param ped number The entity handle of the ped.
--- @param woundData table Data describing the wound characteristics.
--- @param boneGroup integer The bone group index where the wound occurred.
--- @param lhc vector3 Last Hit Coordinates (presumably).
--- @param armorActive boolean Whether the ped had armor active at the time of hit.
function DoBleedoutToPed(ped, woundData, boneGroup, lhc, armorActive)
    CreateNewBleedingWound(ped, woundData, boneGroup, lhc, armorActive)
end

------------------------------------------------------------------------------------------------------------

-- Iterating Thread
CLib:onReady(function()
    while true do
        Wait(0) -- Yield initially

        for entity, EBleed in pairs(TBleedingEntities) do
            -- Check if entity still exists and is in our table
            if EBleed == nil then goto EntityTerminationSkip end
            if not DoesEntityExist(entity) or IsEntityDead(entity) then -- Also check if dead here
                warn("Entity " .. entity .. " stopped existing or died. Removing from bleedout.")
                TBleedingEntities[entity] = nil
                goto EntityTerminationSkip
            end

            Wait(BEConfig.EntityFrequency) -- Delay per Entity to Smooth out Usage.

            local woundsToRemove = {}      -- Keep track of wounds processed or invalid

            for woundIndex, HData in ipairs(EBleed.Wounds) do
                Wait(BEConfig.WoundFrequency)              -- Delay per Wound to Smooth out Usage.

                if GetGameTimer() > HData.Internal[1] then -- Check that Game Timer > Internal Delay.
                    -----------------------------------------------------------------------------------------
                    -- Entity existence already checked at the start of the entity loop

                    -- Update Blood Levels and Internal Delay Timer
                    HData.Internal[1] = GetGameTimer() + HData.WBDelay -- Update Internal Delay Timer.
                    EBleed.Amount = EBleed.Amount - HData.WBAmount     -- Remove Blood from Entity

                    -- Draw Blood Decal (if applicable)
                    if HData.WBDraw == true and GetVehiclePedIsIn(entity, false) == 0 then
                        TPendingDecals[#TPendingDecals + 1] = { -- Post Draw Call
                            coords = GetGroundCoordsAtEntity(entity),
                            amount = HData.WBAmount
                        }
                    end

                    -- No Blood Check
                    if EBleed.Amount <= 0 then
                        EBleed.Amount = 0 -- Floor Blood Amount to Avoid Negatives
                        warn("Entity " .. entity .. " ran out of blood.")
                        if not IsEntityDead(entity) then
                            ApplyDamageToPed(entity, 999, false) -- Kill the Entity
                        end
                        TBleedingEntities[entity] = nil         -- Remove Entity from TBleedingEntities
                        goto EntityTerminationSkip              -- Skip the rest of this Entity's Wounds
                    end

                    -- Low Blood Effects
                    for EId, EData in pairs(EBleed.Effects) do
                        if (EBleed.Amount <= EData.Amount) and not EData.IsExecuted then
                            EData.IsExecuted = true -- Set Executed Boolean

                            -- Check entity validity again before applying effects
                            if not DoesEntityExist(entity) or IsEntityDead(entity) then
                                warn("Entity " .. entity .. " became invalid before applying effect " .. EId)
                                goto EntityTerminationSkip -- Exit processing for this entity
                            end

                            -- Default Settings
                            SetPedWalkStyle(entity, EData.Settings.Anim)
                            -- Assuming SetPlayerDrunkShake is intended for the player only
                            if entity == PlayerPedId() then
                                SetPlayerDrunkShake(entity, EData.Settings.Intsy)
                            end

                            if EData.Settings.RShould then
                                SetPedChancedRagdoll(entity, EData.Settings.RChance, EData.Settings.RTiming)
                            end

                            -- Severity Specific
                            if EId == 1 then
                                if entity == PlayerPedId() and BEConfig.DarkenAsBloodLevelsFall then
                                    print("Darkening Screen - Level 1")
                                    NewThread(100, function(vars)
                                        local currentPed = vars.ped
                                        local effectLevelAmount = vars.level

                                        -- Re-fetch current blood levels inside the thread
                                        local entityBloodLvls = GetEntityBloodLevels(currentPed)
                                        if not entityBloodLvls or entityBloodLvls > effectLevelAmount then
                                            return "Entity blood level changed or invalid"
                                        end

                                        -- Ensure we don't divide by zero or get weird values
                                        local blackoutLevelAmount = TBleedingEntities[currentPed]?.Effects[4]?.Amount
                                        if not blackoutLevelAmount or blackoutLevelAmount <= 0 then
                                            return "Blackout level not defined"
                                        end

                                        local bloodAlpha = 0
                                        if entityBloodLvls > blackoutLevelAmount then
                                            -- Calculate alpha based on how close to blackout level
                                            -- Example: If level 1 is 80, level 4 is 20, current is 50
                                            -- Range = 80 - 20 = 60
                                            -- Progress into range = 80 - 50 = 30
                                            -- Percentage = 30 / 60 = 0.5
                                            -- Alpha = 0.5 * 200 = 100
                                            local range = effectLevelAmount - blackoutLevelAmount
                                            if range > 0 then
                                                local progress = effectLevelAmount - entityBloodLvls
                                                bloodAlpha = math.floor((progress / range) * 200)
                                            end
                                        else
                                            -- If below blackout threshold, make it darker than level 1 calculation allows
                                            bloodAlpha = 200 -- Or slightly more, approaching 255
                                        end

                                        bloodAlpha = math.min(math.max(bloodAlpha, 0), 255) -- Clamp alpha

                                        SetScreenOverlay(0, 0, 0, bloodAlpha, 1000)
                                    end, {
                                        ped = entity,
                                        level = EData.Amount,
                                    }, {
                                        ThreadEntity = entity,
                                        TerminateOnDeath = true,
                                        TerminateOnDespawn = true,
                                        UID = "E" .. entity .. "-1" -- Unique ID using entity handle
                                    })
                                end
                            elseif EId == 2 then
                                -- Add specific effects for level 2 if needed
                            elseif EId == 3 then
                                -- Add specific effects for level 3 if needed
                            elseif EId == 4 then -- Blackout
                                print("Applying Blackout Effect - Level 4 for entity " .. entity)
                                NewThread(0, function(vars)
                                    local currentPed = vars.ped
                                    local effectLevelAmount = vars.level
                                    local isPlayer = vars.isPlayer

                                    -- Re-check entity validity and blood level
                                    local entityBloodLvls = GetEntityBloodLevels(currentPed)
                                    if not entityBloodLvls or entityBloodLvls > effectLevelAmount then
                                        return "Entity blood level changed or invalid"
                                    end

                                    -- Ragdoll
                                    SetPedToRagdoll(currentPed, 10000, 10000, 0, true, true, true)

                                    if isPlayer then
                                        SetScreenOverlay(0, 0, 0, 255, 1000) -- Full black
                                        DisableAllControlActions(0)
                                        SetAudioSpecialEffectMode(2)         -- Muffled audio likely
                                    end
                                end, {
                                    ped = entity,
                                    level = EData.Amount,
                                    isPlayer = (entity == PlayerPedId())
                                }, {
                                    ThreadEntity = entity,
                                    TerminateOnDeath = true,
                                    TerminateOnDespawn = true,
                                    UID = "E" .. entity .. "-4" -- Unique ID using entity handle
                                })
                            elseif EId == 5 then            -- Fatal
                                warn("Applying Fatal Effect - Level 5 for entity " .. entity)
                                if not IsEntityDead(entity) then
                                    ApplyDamageToPed(entity, 999, false)
                                end
                                TBleedingEntities[entity] = nil -- Remove immediately after applying fatal damage
                                goto EntityTerminationSkip      -- Stop processing this entity entirely
                            end
                        end
                    end -- End effect loop
                end     -- End timer check
            end         -- End wound loop

            ::EntityTerminationSkip::
        end -- End entity loop
    end     -- End while true
end)

------------------------------------------------------------------------------------------------------------

-- Syncing Thread (Decals & State)
Citizen.CreateThread(function()
    while true do
        Wait(100) -- Sync frequency

        -- Sync Decals
        local toDraw = GetPendingDecals()
        if #toDraw > 0 then
            TriggerServerEvent("CR-GunshotWound_BloodTrails_Caller", toDraw)
            ResetPendingDecals()
        end

        -- Sync Blood Levels State (if state system is used)
        -- Use a temporary table to iterate safely
        local entitiesToSync = {}
        for entity, _ in pairs(TBleedingEntities) do
            table.insert(entitiesToSync, entity)
        end

        for _, entity in ipairs(entitiesToSync) do
            local entityData = TBleedingEntities[entity]
            -- Check if entity still exists and is in our table before setting state
            if entityData and DoesEntityExist(entity) then
                -- Assuming SetState is a valid function in your framework (like ox_lib state bags)
                -- If not using a state system, this part can be removed.
                SetState(entity, "BloodLevels", entityData.Amount)
            elseif not entityData then
                -- Entity might have been removed between loops, ignore.
            elseif not DoesEntityExist(entity) then
                -- Entity despawned, remove from tracking if not already done
                warn("Entity " .. entity .. " despawned during sync. Removing.")
                TBleedingEntities[entity] = nil
            end
        end
    end
end)

------------------------------------------------------------------------------------------------------------

-- Effect Natives / Helper Functions

--- Gets the current blood level for a given entity.
--- @param entity number The entity handle (ped).
--- @return number The current blood level, or default if not tracked.
function GetEntityBloodLevels(entity)
    local entityData = TBleedingEntities[entity]
    if entityData then
        return entityData.Amount
    else
        -- Return default if the entity isn't currently bleeding or tracked
        return BEConfig.DefaultBloodLevels
    end
end

--- Returns the list of decals pending synchronization.
--- @return table
function GetPendingDecals()
    return TPendingDecals
end

--- Clears the list of pending decals.
function ResetPendingDecals()
    TPendingDecals = {}
end

--- Returns the main table tracking bleeding entities.
--- Use with caution, direct modification is discouraged outside this script.
--- @return table
function GetBleedingEntities()
    return TBleedingEntities
end

--- Clears all bleeding wounds and tracking for a specific entity.
--- @param entity number The entity handle (ped).
function ClearEntityBleedingWounds(entity)
    if TBleedingEntities[entity] then
        print("Clearing all bleeding wounds for entity " .. entity)
        TBleedingEntities[entity] = nil
        -- Optionally reset any persistent effects like walkstyle or screen effects here if needed
        if entity == PlayerPedId() then
            ResetPedMovementClipset(entity, 0.0) -- Reset walkstyle
            -- Reset other player-specific effects if necessary
            SetScreenOverlay(0, 0, 0, 0, 500)    -- Fade out overlay quickly
            SetAudioSpecialEffectMode(0)         -- Reset audio
            EnableAllControlActions(0)           -- Re-enable controls
        end
    end
end

--- Removes the oldest bleeding wound for a specific entity.
--- (Note: This might not be the most intuitive behavior, consider removing by index or specific criteria if needed)
--- @param entity number The entity handle (ped).
function ClearEntityBleedingWound(entity)
    local entityData = TBleedingEntities[entity]
    if entityData and #entityData.Wounds > 0 then
        print("Removing oldest wound for entity " .. entity)
        table.remove(entityData.Wounds, 1) -- Remove the first (oldest) wound in the list
        -- If no wounds remain, consider clearing the entity entirely
        if #entityData.Wounds == 0 then
            print("No wounds remaining for entity " .. entity .. ", clearing tracking.")
            TBleedingEntities[entity] = nil
            -- Reset effects if needed (similar to ClearEntityBleedingWounds)
            if entity == PlayerPedId() then
                ResetPedMovementClipset(entity, 0.0)
                SetScreenOverlay(0, 0, 0, 0, 500)
                SetAudioSpecialEffectMode(0)
                EnableAllControlActions(0)
            end
        end
    end
end

-- Player Death Cleanup Thread
Citizen.CreateThread(function()
    while true do
        Wait(1000) -- Check every second

        local playerPed = PlayerPedId()

        -- Check if player exists and is dead, but is still being tracked for bleeding
        if DoesEntityExist(playerPed) and IsEntityDead(playerPed) and TBleedingEntities[playerPed] then
            print("Player died, clearing bleedout tracking.")
            ClearEntityBleedingWounds(playerPed) -- Use the function that clears all wounds and resets effects
        end
    end
end)