-- Local Variables
local BEConfig = Config.Effects.Bleedout
local TBleedingEntities = {}   -- Key: entity handle (ped), Value: Bleed data
local TPendingDecals = {}
local TActivePlayerEffects = { -- Track persistent effects applied to the player
    VisualEffect = nil,
    Timecycle = nil,
    AudioMode = 0,
    Walkstyle = nil,
    MovementPenalty = 1.0,
    IsBlackedOut = false,
    CurrentEffectLevel = 0 -- Track the highest level of effects currently applied
}
local LastWoundId = 0
local WoundArchieve = {}

local function calculate_darkness_alpha(bloodLevel, maxBlood)
    local alpha = 0 -- Default to no darkness

    if maxBlood > 0 then
        -- Calculate current blood percentage, clamped between 0.0 and 1.0
        local bloodPercent = math.max(0, math.min(1.0, bloodLevel / maxBlood))

        -- Only apply darkness if blood is below 80%
        if bloodPercent < 0.8 then
            -- Calculate how far into the <80% range we are (0.0 to 1.0)
            -- Factor = (Threshold - Current) / RangeSize
            local darknessFactor = (0.8 - bloodPercent) / 0.8

            -- Scale the factor to the target alpha range (0-200)
            local rawAlpha = darknessFactor * 200.0

            -- Round to nearest integer and clamp to the final 0-200 range
            alpha = math.max(0, math.min(200, math.floor(rawAlpha + 0.5)))
        end
    else
        -- maxBlood is invalid, default to 0 darkness.
        -- Change to `alpha = 200` if max darkness is desired on invalid input.
        alpha = 0
    end

    return alpha
end

--[[ =================================================================
     WOUND CREATION & MANAGEMENT
     ================================================================= ]]

--- Gets wound details based on bone group and armor status.
--- @param WoundData table Configuration for the specific weapon/damage type.
--- @param BoneGroup integer The body part/bone group hit.
--- @param ArmorActive boolean Whether the entity had armor.
--- @return integer|nil Delay between bleed ticks (ms).
--- @return integer Amount of blood lost per tick.
--- @return boolean True if an artery was hit.
--- @return boolean True if the wound is internal (no decal).
local function GetHoleInformation(WoundData, BoneGroup, ArmorActive)
    -- Validate input
    if not WoundData or type(WoundData) ~= "table" then
        warn("Invalid WoundData provided to GetHoleInformation.")
        return nil, 0, false, false
    end
    if not WoundData.Normal or not WoundData.Normal[BoneGroup] then
        warn("Invalid or missing BoneGroup data in WoundData.Normal for BoneGroup: " .. tostring(BoneGroup))
        return nil, 0, false, false
    end

    local WoundBleedData = WoundData.Normal[BoneGroup]
    local WoundBleedAmount = WoundBleedData[1] or 1   -- Default bleed amount
    local WoundBleedDelay = WoundBleedData[2] or 1000 -- Default delay
    local WoundArteryOdds = WoundBleedData[3]         -- Chance (1 in X)
    local WoundInternalOdds = WoundBleedData[4]       -- Chance (1 in X)
    local WoundIsArtery = false
    local WoundIsInternal = false

    -- Check for artery hit
    if WoundArteryOdds and WoundArteryOdds > 0 and WoundData.ArtieralDivider and WoundData.ArtieralDivider > 0 and math.random(1, WoundArteryOdds) == 1 then
        WoundBleedDelay = math.max(1, math.floor(WoundBleedDelay / WoundData.ArtieralDivider)) -- Ensure delay doesn't go below 1
        WoundIsArtery = true
        --print("Artery hit detected.")
    end

    -- Check for internal wound (especially with armor)
    if ArmorActive then
        if WoundInternalOdds and WoundInternalOdds > 0 and math.random(1, WoundInternalOdds) == 1 then
            WoundIsInternal = true
            --print("Internal wound detected (armor active).")
        else
            -- Armor stopped external bleeding
            --print("Bleeding stopped by armor (not internal).")
            return nil, 0, false, false
        end
    end

    return WoundBleedDelay, WoundBleedAmount, WoundIsArtery, WoundIsInternal
end

--- Creates a new bleeding wound entry for an entity.
--- @param bleedingEntity number Entity handle (ped).
--- @param WData table Wound configuration data.
--- @param BoneGroup integer Bone group index.
--- @param VPos vector3 Position of the wound.
--- @param armorActive boolean Whether armor was active.
local function CreateNewBleedingWound(bleedingEntity, WData, BoneGroup, VPos, armorActive)
    if not DoesEntityExist(bleedingEntity) then
        warn("Attempted to create bleeding wound for non-existent entity: " .. tostring(bleedingEntity))
        return
    end

    local BDelay, BAmount, WIsArtery, WIsInternal = GetHoleInformation(WData, BoneGroup, armorActive)

    if BDelay == nil or BAmount <= 0 then
        --print("Bleedout cancelled or zero amount for entity " .. bleedingEntity)
        --return
        BDelay = 1000
        BAmount = 10
    end

    -- Initialize entity data if it doesn't exist
    if not TBleedingEntities[bleedingEntity] then
        TBleedingEntities[bleedingEntity] = {
            Amount = BEConfig.DefaultBloodLevels,
            Wounds = {},
            LastEffectCheckTime = GetGameTimer(),
            CurrentEffectLevel = 0 -- Initialize effect level tracking
        }
        --print("Initialized bleeding tracking for entity: " .. bleedingEntity)
    end

    local entityData = TBleedingEntities[bleedingEntity]
	local woundId = LastWoundId + 1
	
	LastWoundId = woundId

    -- Add the new wound
    local newWound = {
        WBDelay = BDelay,
        WBAmount = BAmount,
        WBPos = VPos,
        WBBone = BoneGroup,
        WBDraw = not WIsInternal,
        IsArtery = WIsArtery,
        NextBleedTime = GetGameTimer() + BDelay, -- Schedule the first bleed tick
    }
	
	WoundArchieve[woundId] = newWound
	
	if IsEntityDead(bleedingEntity) then
        --print("Attempted to create bleeding wound for dead entity: " .. tostring(bleedingEntity))
        return woundId -- Don't add wounds to already dead peds
    end
	
	entityData.Wounds[woundId] = newWound
	
    --[[print("Added new wound to entity " ..
        bleedingEntity ..
        ". Delay: " ..
        BDelay ..
        ", Amount: " .. BAmount .. ", Artery: " .. tostring(WIsArtery) .. ", Internal: " .. tostring(WIsInternal))]]
		
	return woundId
end

--- Public function to apply bleedout to a ped.
--- @param ped number The entity handle of the ped.
--- @param woundData table Data describing the wound characteristics.
--- @param boneGroup integer The bone group index where the wound occurred.
--- @param lhc vector3 Last Hit Coordinates.
--- @param armorActive boolean Whether the ped had armor active.
function DoBleedoutToPed(ped, woundData, boneGroup, lhc, armorActive)
    local woundId = CreateNewBleedingWound(ped, woundData, boneGroup, lhc, armorActive)
	return woundId
end

--[[ =================================================================
     EFFECT APPLICATION
     ================================================================= ]]

--- Resets all persistent effects applied to the player.
--- @param playerPed number The player ped handle.
local function ResetPlayerEffects(playerPed)
    -- Stop Visual Effects
    if TActivePlayerEffects.VisualEffect and TActivePlayerEffects.VisualEffect.Name then
        AnimpostfxStop(TActivePlayerEffects.VisualEffect.Name)
    end
    TActivePlayerEffects.VisualEffect = nil

    -- Clear Timecycle
    if TActivePlayerEffects.Timecycle then
        ClearTimecycleModifier()
    end
    TActivePlayerEffects.Timecycle = nil

    -- Reset Audio
    if TActivePlayerEffects.AudioMode ~= 0 then
        SetAudioSpecialEffectMode(0)
    end
    TActivePlayerEffects.AudioMode = 0

    -- Reset Walkstyle
    if TActivePlayerEffects.Walkstyle then
        ResetPedMovementClipset(playerPed, 0.25)
    end
    TActivePlayerEffects.Walkstyle = nil

    -- Reset Movement Penalty
    if TActivePlayerEffects.MovementPenalty ~= 1.0 then
        SetPedMoveRateOverride(playerPed, 1.0)
    end
    TActivePlayerEffects.MovementPenalty = 1.0

    -- Stop Camera Shake (if possible, some shakes stop automatically)
    StopGameplayCamShaking(true)

    -- Re-enable Controls if blacked out
    if TActivePlayerEffects.IsBlackedOut then
        EnableAllControlActions(0)
    end
    TActivePlayerEffects.IsBlackedOut = false

    -- Reset tracked effect level
    TActivePlayerEffects.CurrentEffectLevel = 0

    -- Stop any custom sounds (placeholder)
    -- StopSound(...) or TriggerServerEvent(...)
end

function Bleedout_ResetPlayerEffects()
    ResetPlayerEffects(PlayerPedId())
end

--- Applies visual, audio, and movement effects based on blood level.
--- @param entity number The entity handle (ped).
--- @param bloodLevel number The current blood level.
--- @param maxBlood number The maximum blood level.
local function ApplyBleedoutEffects(entity, bloodLevel, maxBlood)
    local isPlayer = (entity == PlayerPedId())
    local bloodPercent = bloodLevel / maxBlood
    local targetEffectLevel = 0

    -- Determine the highest effect level reached
    for level = #BEConfig.BloodLossThresholds, 1, -1 do -- Iterate from highest level down
        local threshold = BEConfig.BloodLossThresholds[level]
        if threshold and bloodPercent < threshold then
            targetEffectLevel = level
            break -- Found the highest applicable level
        end
    end

    local currentEntityData = TBleedingEntities[entity]
    if not currentEntityData then return end -- Entity data gone?

    -- Only apply updates if the target level changed or for the player continuously
    if targetEffectLevel ~= currentEntityData.CurrentEffectLevel or isPlayer then
        currentEntityData.CurrentEffectLevel = targetEffectLevel -- Update tracked level

        -- Reset effects from *higher* levels if blood level increased (e.g., healing)
        -- (This example focuses on degradation, healing printic would need this)

        if targetEffectLevel == 0 then
            -- Blood level is above the lowest threshold, reset effects if player
            if isPlayer then
                ResetPlayerEffects(entity)
            end
            return -- No effects to apply
        end

        -- Get settings for the target level
        local settings = BEConfig.BloodLossEffectsSettings and BEConfig.BloodLossEffectsSettings[targetEffectLevel]
        if not settings then
            warn("Missing BloodLossEffectsSettings for level: " .. targetEffectLevel)
            return
        end

        -- Apply Effects (Prioritize Player)
        if isPlayer then
            -- Walkstyle (Apply only if changed)
            if settings.Walkstyle and TActivePlayerEffects.Walkstyle ~= settings.Walkstyle then
                --print("Setting walkstyle to: " .. settings.Walkstyle)
                SetPedMovementClipset(entity, settings.Walkstyle, 0.25)
                TActivePlayerEffects.Walkstyle = settings.Walkstyle
            elseif not settings.Walkstyle and TActivePlayerEffects.Walkstyle then
                --print("Resetting walkstyle")
                ResetPedMovementClipset(entity, 0.25)
                TActivePlayerEffects.Walkstyle = nil
            end

            -- Camera Shake
            if settings.ShakeCam and settings.ShakeCam.Name and settings.ShakeCam.Intensity then
                ShakeGameplayCam(settings.ShakeCam.Name, settings.ShakeCam.Intensity)
            end

            -- Visual Effects (Animpostfx)
            if BEConfig.ApplyVisualEffects then
                -- Stop previous looped effect if different
                if TActivePlayerEffects.VisualEffect and TActivePlayerEffects.VisualEffect.Looped and
                    (not settings.VisualEffect or TActivePlayerEffects.VisualEffect.Name ~= settings.VisualEffect.Name) then
                    AnimpostfxStop(TActivePlayerEffects.VisualEffect.Name)
                    TActivePlayerEffects.VisualEffect = nil
                end
                -- Apply new effect
                if settings.VisualEffect and settings.VisualEffect.Name then
                    if not TActivePlayerEffects.VisualEffect or TActivePlayerEffects.VisualEffect.Name ~= settings.VisualEffect.Name then
                        --print("Applying visual effect: " .. settings.VisualEffect.Name)
                        AnimpostfxPlay(settings.VisualEffect.Name, settings.VisualEffect.Duration or 0,
                            settings.VisualEffect.Looped or false)
                        TActivePlayerEffects.VisualEffect = {
                            Name = settings.VisualEffect.Name,
                            Looped = settings
                                .VisualEffect.Looped or false
                        }
                    end
                    -- If no effect defined for this level, stop the current one if it exists
                elseif TActivePlayerEffects.VisualEffect then
                    AnimpostfxStop(TActivePlayerEffects.VisualEffect.Name)
                    TActivePlayerEffects.VisualEffect = nil
                end
            end

            -- Timecycle Modifier
            if BEConfig.ApplyVisualEffects then
                if settings.Timecycle and settings.Timecycle.Name then
                    if TActivePlayerEffects.Timecycle ~= settings.Timecycle.Name then
                        --print("Setting timecycle: " ..
                            --settings.Timecycle.Name .. " Intensity: " .. (settings.Timecycle.Intensity or 1.0))
                        if TActivePlayerEffects.Timecycle then -- Clear previous if different
                            ClearTimecycleModifier()
                        end
                        SetTimecycleModifier(settings.Timecycle.Name)
                        SetTimecycleModifierStrength(settings.Timecycle.Intensity or 1.0)
                        TActivePlayerEffects.Timecycle = settings.Timecycle.Name
                    else -- Same timecycle, just update strength
                        SetTimecycleModifierStrength(settings.Timecycle.Intensity or 1.0)
                    end
                elseif TActivePlayerEffects.Timecycle then -- No timecycle for this level, clear previous
                    --print("Clearing timecycle")
                    ClearTimecycleModifier()
                    TActivePlayerEffects.Timecycle = nil
                end
            end

            -- Audio Effects
            if BEConfig.MuffleAudio then
                local targetAudioMode = settings.AudioEffect and settings.AudioEffect.Mode or 0
                if TActivePlayerEffects.AudioMode ~= targetAudioMode then
                    --print("Setting audio effect mode: " .. targetAudioMode)
                    SetAudioSpecialEffectMode(targetAudioMode)
                    -- Add fade time if needed: SetAudioSpecialEffectModeTransition(targetAudioMode, settings.AudioEffect.FadeTime or 1000) -- Native might not exist, check docs
                    TActivePlayerEffects.AudioMode = targetAudioMode
                end
            end

            -- Screen Darkening
            if BEConfig.DarkenAsBloodLevelsFall then
                local alpha = calculate_darkness_alpha(bloodLevel, maxBlood)
                Citizen.CreateThread(function()
                    local timeout = GetGameTimer() + 5000
                    while GetGameTimer() < timeout do
                        Wait(0)
                        DrawRect(0.0, 0.0, 5.0, 5.0, 0.0, 0.0, 0.0, alpha)
                    end
                end)
            end

            -- Movement Penalty
            if BEConfig.ApplyMovementPenalty then
                local penalty = settings.MovementPenalty or 1.0
                if TActivePlayerEffects.MovementPenalty ~= penalty then
                    --print("Setting movement penalty: " .. penalty)
                    SetPedMoveRateOverride(entity, penalty)
                    TActivePlayerEffects.MovementPenalty = penalty
                end
            end

            -- Blackout Handling (Level 4 specific example)
            if targetEffectLevel == 4 and not TActivePlayerEffects.IsBlackedOut then
                --print("Player entering blackout state")
                TActivePlayerEffects.IsBlackedOut = true
                DisableAllControlActions(0) -- Disable controls
                -- Force ragdoll immediately for blackout effect
                SetPedToRagdoll(entity, 10000, 10000, 0, true, true, true)
            elseif targetEffectLevel < 4 and TActivePlayerEffects.IsBlackedOut then
                --print("Player recovering from blackout state")
                TActivePlayerEffects.IsBlackedOut = false
                EnableAllControlActions(0) -- Re-enable controls
            end

            -- Sound Effects (Placeholder for custom sounds)
            if settings.Sound and settings.Sound.Play and settings.Sound.Name then
                -- printic to play looping or intermittent sounds (e.g., heartbeat, tinnitus)
                -- This usually requires custom sound events triggered towards the server or using PlaySoundFrontend
                -- Example: PlaySoundFrontend(-1, settings.Sound.Name, "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
                --print("Placeholder: Play sound " .. settings.Sound.Name)
            end
        else -- Apply simplified effects to NPCs
            -- Walkstyle
            if settings.Walkstyle then
                SetPedMovementClipset(entity, settings.Walkstyle, 0.25)
            end
            -- Movement Penalty
            if BEConfig.ApplyMovementPenalty and settings.MovementPenalty then
                SetPedMoveRateOverride(entity, settings.MovementPenalty)
            end
        end

        -- Ragdoll (Applies to Player and NPCs)
        if settings.Ragdoll and settings.Ragdoll.Should and settings.Ragdoll.Chance and settings.Ragdoll.Chance > 0 then
            if math.random(1, settings.Ragdoll.Chance) == 1 then
                local ragdollTime = math.random(settings.Ragdoll.MinTime or 500, settings.Ragdoll.MaxTime or 2000)
                --print("Triggering ragdoll for entity " .. entity .. " for " .. ragdollTime .. "ms")
                if DoesEntityExist(entity) and not IsEntityDead(entity) and not IsPedRagdoll(entity) then
                    SetPedToRagdoll(entity, ragdollTime, ragdollTime, 0, false, false, false) -- Use non-lethal ragdoll options
                end
            end
        end

        -- Stumble Animation (Applies to Player and NPCs)
        if settings.Stumble and settings.Stumble.Should and settings.Stumble.Chance and settings.Stumble.Chance > 0 and settings.Stumble.Anim then
            if math.random(1, settings.Stumble.Chance) == 1 then
                if DoesEntityExist(entity) and not IsEntityDead(entity) and IsPedOnFoot(entity) and not IsPedRagdoll(entity) and not IsPedFalling(entity) then
                    local animDict = settings.Stumble.Anim[1]
                    local animName = settings.Stumble.Anim[2]
                    RequestAnimDict(animDict)
                    local attempts = 0
                    while not HasAnimDictLoaded(animDict) and attempts < 100 do
                        Wait(10)
                        attempts = attempts + 1
                    end
                    if HasAnimDictLoaded(animDict) then
                        --print("Triggering stumble animation for entity " .. entity)
                        TaskPlayAnim(entity, animDict, animName, 8.0, -8.0, -1, 0, 0, false, false, false)
                    else
                        warn("Failed to load stumble animation dict: " .. animDict)
                    end
                end
            end
        end
    end -- End if targetEffectLevel changed
end

--[[ =================================================================
     MAIN PROCESSING THREAD
     ================================================================= ]]
CLib:onReady(function()
    while true do
        Wait(0) -- Yield initially

        local currentTime = GetGameTimer()
        local entitiesToRemove = {}

        for entity, EBleed in pairs(TBleedingEntities) do
            -- Basic Validity Checks
            if not EBleed or not DoesEntityExist(entity) then
                table.insert(entitiesToRemove, entity)
                goto ProcessNextEntity -- Use goto for skipping current entity processing
            end

            -- Check if Dead (Handle death outside the wound loop for clarity)
            if IsEntityDead(entity) then
                --print("Entity " .. entity .. " died. Scheduling for removal.")
                table.insert(entitiesToRemove, entity)
                if entity == PlayerPedId() then ResetPlayerEffects(entity) end -- Clean up player effects on death
                goto ProcessNextEntity
            end

            -- Per-Entity Delay
            Wait(BEConfig.EntityFrequency or 50)

            local totalBloodLossThisTick = 0
            local woundsToRemove = {}

            -- Process Wounds
            for woundId = #EBleed.Wounds, 1, -1 do -- Iterate backwards for safe removal
                local HData = EBleed.Wounds[woundId]

                -- Per-Wound Delay (Optional, can increase overall loop time significantly)
                -- Wait(BEConfig.WoundFrequency or 10)

                if currentTime >= HData.NextBleedTime then
                    -- Apply Blood Loss
                    totalBloodLossThisTick = totalBloodLossThisTick + HData.WBAmount

                    -- Schedule Next Bleed
                    HData.NextBleedTime = currentTime + HData.WBDelay

                    -- Add Decal Request (if applicable and not in vehicle)
                    if HData.WBDraw and GetVehiclePedIsIn(entity, false) == 0 then
                        local groundCoords = GetOffsetFromEntityInWorldCoords(entity, 0.0, 0.0, -1.0) -- Get coords slightly below ped
                        local _, groundZ = GetGroundZFor_3dCoord(groundCoords.x, groundCoords.y, groundCoords.z,
                            false)
                        if groundZ ~= 0.0 then                                                   -- Check if ground was found
                            TPendingDecals[#TPendingDecals + 1] = {
                                coords = vector3(groundCoords.x, groundCoords.y, groundZ + 0.1), -- Place slightly above ground
                                amount = HData.WBAmount
                            }
                        end
                    end

                    -- Check if wound should stop bleeding (e.g., based on time or amount - not implemented here)
                    -- if SomeCondition then table.insert(woundsToRemove, woundId) end
                end
            end -- End wound loop

            -- Remove processed wounds that met removal criteria (if any)
            -- for _, woundId in ipairs(woundsToRemove) do table.remove(EBleed.Wounds, woundId) end

            -- Apply Total Blood Loss for this Tick
            if totalBloodLossThisTick > 0 then
                EBleed.Amount = EBleed.Amount - totalBloodLossThisTick
            end

            -- Check for No Blood / Death Condition
            if EBleed.Amount <= 0 then
                EBleed.Amount = 0                                            -- Floor blood amount
                warn("Entity " .. entity .. " ran out of blood. Applying fatal damage.")
                if DoesEntityExist(entity) and not IsEntityDead(entity) then -- Check again before applying damage
                    SetEntityHealth(entity, 0)                               -- More reliable way to kill
                    -- ApplyDamageToPed(entity, 1000, true, true) -- Alternative
                end
                table.insert(entitiesToRemove, entity)                         -- Schedule for removal after killing
                if entity == PlayerPedId() then ResetPlayerEffects(entity) end -- Clean up effects immediately
                goto ProcessNextEntity                                         -- Skip effect application for this tick
            end

            -- Apply Low Blood Effects (Continuously check/apply)
            if DoesEntityExist(entity) and not IsEntityDead(entity) then -- Check validity before applying effects
                ApplyBleedoutEffects(entity, EBleed.Amount, BEConfig.DefaultBloodLevels)
            end

            -- Check if entity has no more wounds
            if #EBleed.Wounds <= 0 then
                --print("Entity " .. entity .. " has no more active wounds. Scheduling for removal.")
                table.insert(entitiesToRemove, entity)
                if entity == PlayerPedId() then ResetPlayerEffects(entity) end -- Reset effects if player healed fully
            end

            ::ProcessNextEntity:: -- Label for skipping the rest of the current entity's processing
        end                       -- End entity loop

        -- Cleanup entities marked for removal
        if #entitiesToRemove > 0 then
            for _, entity in ipairs(entitiesToRemove) do
                if TBleedingEntities[entity] then
                    --print("Removing entity " .. entity .. " from bleedout tracking.")
                    TBleedingEntities[entity] = nil
                    -- Ensure player effects are reset if the player entity is removed for any reason
                    if entity == PlayerPedId() then
                        ResetPlayerEffects(entity)
                    end
                end
            end
        end
    end -- End while true
end)

--[[ =================================================================
     SYNCHRONIZATION & HELPER THREADS
     ================================================================= ]]

-- Syncing Thread (Decals & State)
Citizen.CreateThread(function()
    --print("Synchronization thread started.")
    while true do
        Wait(500) -- Sync frequency (adjust as needed)

        -- Sync Decals
        if #TPendingDecals > 0 then
            local decalsToSend = {}
            -- Create a copy to avoid modification issues if async
            for _, decalData in ipairs(TPendingDecals) do
                table.insert(decalsToSend, decalData)
            end
            TPendingDecals = {} -- Clear original list immediately

            if #decalsToSend > 0 then
                TriggerServerEvent("CR-GunshotWound_BloodTrails_Caller", decalsToSend) -- Ensure this event exists server-side
            end
        end
    end
end)

-- Player Death Cleanup (Redundant if main loop handles death correctly, but good as a fallback)
Citizen.CreateThread(function()
    while true do
        Wait(2000) -- Check periodically
        local playerPed = PlayerPedId()
        if DoesEntityExist(playerPed) and IsEntityDead(playerPed) and TBleedingEntities[playerPed] then
            warn("Fallback Death Cleanup: Player died, ensuring bleedout tracking is cleared.")
            ClearEntityBleedingWounds(playerPed) -- Use the cleanup function
        end
    end
end)


--[[ =================================================================
     PUBLIC API & HELPER FUNCTIONS
     ================================================================= ]]

--- Gets the current blood level for a given entity.
--- @param entity number The entity handle (ped).
--- @return number|nil Current blood level, or nil if not tracked.
function GetEntityBloodLevels(entity)
    local entityData = TBleedingEntities[entity]
    if entityData then
        return entityData.Amount
    else
        -- Check state bag as a fallback if using state sync?
        -- local stateBlood = GetState(entity, "BloodLevels")
        -- if stateBlood then return stateBlood end
        return nil -- Return nil if not tracked at all
    end
end

--- Returns the list of decals pending synchronization (primarily for debug).
--- @return table
function GetPendingDecals()
    return TPendingDecals
end

--- Clears the list of pending decals (primarily for debug).
function ResetPendingDecals()
    TPendingDecals = {}
end

--- Returns the main table tracking bleeding entities (primarily for debug).
--- Use with caution, direct modification is discouraged.
--- @return table
function GetBleedingEntities()
    return TBleedingEntities
end

--- Clears all bleeding wounds and resets effects for a specific entity.
--- @param entity number The entity handle (ped).
function ClearEntityBleedingWounds(entity)
    if TBleedingEntities[entity] then
        --print("Clearing all bleeding wounds for entity " .. entity)
        TBleedingEntities[entity] = nil -- Remove from tracking

        -- Reset effects if it's the player
        if entity == PlayerPedId() then
            ResetPlayerEffects(entity)
        else
            -- Reset NPC effects (simpler reset)
            ResetPedMovementClipset(entity, 0.25)
            SetPedMoveRateOverride(entity, 1.0)
        end
        -- Reset state bag counts if used
        -- SetState(entity, "ArteryBleeds", 0)
        -- SetState(entity, "NormalBleeds", 0)
        -- SetState(entity, "BloodLevels", BEConfig.DefaultBloodLevels) -- Reset blood level state
    else
        --print("Attempted to clear wounds for untracked entity: " .. entity)
    end
end

--- Removes the oldest bleeding wound for a specific entity.
--- @param entity number The entity handle (ped).
function ClearOldestBleedingWound(entity) -- Renamed for clarity
    local entityData = TBleedingEntities[entity]
    if entityData and #entityData.Wounds > 0 then
        --print("Removing oldest wound for entity " .. entity)
        table.remove(entityData.Wounds, 1) -- Remove the first (oldest) wound

        -- If no wounds remain, clear the entity entirely
        if #entityData.Wounds == 0 then
            --print("No wounds remaining for entity " .. entity .. ", clearing tracking.")
            ClearEntityBleedingWounds(entity) -- Use the full cleanup function
        end
    end
end

function GetWoundFromArchieve(woundId)
	return WoundArchieve[woundId]
end