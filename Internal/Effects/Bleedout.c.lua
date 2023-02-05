local __config = Config.Effects.Bleedout
local __loghdr = "EFfect-Bleedout"
local TBleedingEntities = {}
local TParticles = {}
local TPendingDecals = {}

---Gets Hole Delay Between TBleedingEntities and the Amount to bleed.
---@param WData table
---@param BData table
---@return integer Delay
---@return integer Amount
local function GetHoleInformation(WData, BData)
    local BGroup    = BData.BoneTable.BoneGroup
    local WBAmount  = WData.Bleedout.Amounts[BGroup]
    local WBDelay   = WData.Bleedout.Times[BGroup]

    local RBDelay   = math.floor(WBDelay*1000)
    local RBAmount  = math.floor(WBAmount)

    return RBDelay, RBAmount
end

---Creates a New Bleeding Wound Entry
---@diagnostic disable-next-line: undefined-doc-name
---@param BleedingEntity Entity
---@param WData table
---@param BData table
---@param DrawDecals boolean
---@diagnostic disable-next-line: undefined-doc-name
---@param VPos vector3
local function CreateNewBleedingWound(BleedingEntity, WData, BData, DrawDecals, VPos, HitId)
    local BDelay, BAmount = GetHoleInformation(WData, BData)
    local BENet = NetIDFromEntity(BleedingEntity)

    TBleedingEntities[BENet] = TBleedingEntities[BENet] or {
        Amount = __config.StartingBloodAmount,

        Wounds = {},

        Effects = {
            [1] = { -- Minimal Woozy
                Amount      = __config.StartingBloodAmount * __config.BloodLossEffects[1],
                IsExecuted  = false,
                Settings    = {
                    Anim    = __config.BloodLossEffectsSettings[1].WalkstyleAnimation,
                    Intsy   = __config.BloodLossEffectsSettings[1].ScreenShakeIntensity,
                    RShould = __config.BloodLossEffectsSettings[1].ShouldRagdoll,
                    RChance = __config.BloodLossEffectsSettings[1].RagdollOdds,
                    RTiming = __config.BloodLossEffectsSettings[1].RagdollTiming
                }
            },
            [2] = { -- Moderate Woozy, Slight Darken
                Amount      = __config.StartingBloodAmount * __config.BloodLossEffects[2],
                IsExecuted  = false,
                Settings    = {
                    Anim    = __config.BloodLossEffectsSettings[2].WalkstyleAnimation,
                    Intsy   = __config.BloodLossEffectsSettings[2].ScreenShakeIntensity,
                    RShould = __config.BloodLossEffectsSettings[2].ShouldRagdoll,
                    RChance = __config.BloodLossEffectsSettings[2].RagdollOdds,
                    RTiming = __config.BloodLossEffectsSettings[2].RagdollTiming
                }
            },
            [3] = { -- Moderate Woozy, Heavy Darken
                Amount      = __config.StartingBloodAmount * __config.BloodLossEffects[3],
                IsExecuted  = false,
                Settings    = {
                    Anim    = __config.BloodLossEffectsSettings[3].WalkstyleAnimation,
                    Intsy   = __config.BloodLossEffectsSettings[3].ScreenShakeIntensity,
                    RShould = __config.BloodLossEffectsSettings[3].ShouldRagdoll,
                    RChance = __config.BloodLossEffectsSettings[3].RagdollOdds,
                    RTiming = __config.BloodLossEffectsSettings[3].RagdollTiming
                }
            },
            [4] = { -- Blackout
                Amount      = __config.StartingBloodAmount * __config.BloodLossEffects[4],
                IsExecuted  = false,
                Settings    = {
                    Anim    = __config.BloodLossEffectsSettings[4].WalkstyleAnimation,
                    Intsy   = __config.BloodLossEffectsSettings[4].ScreenShakeIntensity,
                    RShould = __config.BloodLossEffectsSettings[4].ShouldRagdoll,
                    RChance = __config.BloodLossEffectsSettings[4].RagdollOdds,
                    RTiming = __config.BloodLossEffectsSettings[4].RagdollTiming
                }
            },
            [5] = { -- Fatal
                Amount      = __config.StartingBloodAmount * __config.BloodLossEffects[5],
                IsExecuted  = false,
                Settings    = {
                    Anim    = __config.BloodLossEffectsSettings[5].WalkstyleAnimation,
                    Intsy   = __config.BloodLossEffectsSettings[5].ScreenShakeIntensity,
                    RShould = __config.BloodLossEffectsSettings[5].ShouldRagdoll,
                    RChance = __config.BloodLossEffectsSettings[5].RagdollOdds,
                    RTiming = __config.BloodLossEffectsSettings[5].RagdollTiming
                }
            }
        }
    }

    TBleedingEntities[BENet].Wounds[#TBleedingEntities[BENet].Wounds + 1] = {
        WBDelay         = BDelay,
        WBAmount        = BAmount,
        WBPos           = VPos,
        WBBone          = BData.BoneTable.BoneGroup,
        WBDraw          = DrawDecals,

        Internal        = {0, 0}, -- Includes Internal Timer & TParticles Ensure.
        DebugHitId      = HitId
    }
end
function DoBleedoutToPed(ped, wepData, boneData, drawBlood, lhc, HitId) CreateNewBleedingWound(ped, wepData, boneData, drawBlood, lhc, HitId) end



------------------------------------------------------------------------------------------------------------


-- Iterating Thread
Citizen.CreateThread(function()
    while true do
        Wait(0)
        for EntityNet, EBleed in pairs(TBleedingEntities) do                                --< Go threw TBleedingEntities.
            if EBleed == nil then goto TerminationSkip end                                  --< Skip if Nil
            Wait(__config.EntityFrequency)                                                  --< Delay per Entity Net to Smooth out Usage.
            for _, HData in pairs(EBleed.Wounds) do                                         --< Go threw Wounds.
                Wait(__config.WoundFrequency)                                               --< Delay per Wound to Smooth out Usage.
                if GetGameTimer() > HData.Internal[1] then                                  --< Check that Game Timer > Internal Delay.
                    -----------------------------------------------------------------------------------------
                    local ped = NetEntityFromID(EntityNet)                                  --< Get Ped from Network ID.
                    if not DoesEntityExist(ped) then goto TerminationSkip end               --< Skip if the Entity no longer exists.
                    Log:hm("Starting Bleed Handling for Entity " .. ped, __loghdr, 3)

                    -- Exsistence Check
                    if not DoesEntityExist(ped) then
                        EBleed[EntityNet] = nil
                        Log:hm("Entity " .. ped .. " does not exist anymore.", __loghdr, 2)
                        goto TerminationSkip
                    end

                    -- Update Blood Levels and Internal Delay Timer
                    Log:hm("Finished Exsistence Check.", __loghdr, 3)
                    HData.Internal[1] = GetGameTimer() + HData.WBDelay                      --< Update Interal Delay Timer.
                    EBleed.Amount = EBleed.Amount - HData.WBAmount                          --< Remove Blood from Entity
                    Log:hm("Finished Updating Internal Delay Timer and Removed " .. HData.WBAmount .. " Blood.", __loghdr, 3)

                    -- Draw Blood
                    if HData.WBDraw == true and GetVehiclePedIsIn(ped, false) == 0 then
                        TPendingDecals[#TPendingDecals+1] = GetGroundCoordsAtEntity(ped)    --< Post Draw Call
                        Log:hm("Added Decal to Queue.", __loghdr, 3)
                    end
                    Log:hm("Finished Decal Draw Check.", __loghdr, 3)

                    -- Particle Fx -- May remove in future, barely noticable.
                    --[[if HData.WBDraw == true and HData.Internal[2] == 0 then
                        HData.Internal[2] = 1                                               --< Update Internal TParticles Ensure.
                        Log:hm("Starting Particle Fx", __loghdr, 3)
                        for i=1, 10 do                                                      --< Create and Post PTFX x10
                            Wait(0)
                            UseParticleFxAssetNextCall(__config.ParticleFx.Dict)
                            local ptfxHandle = StartNetworkedParticleFxLoopedOnEntity(__config.ParticleFx.Ptfx, ped, HData.WBPos[1], HData.WBPos[2], HData.WBPos[3], 0.0, 0.0, 0.0, 1.0, false, false, false)
                            TParticles[EntityNet] = TParticles[EntityNet] or {}
                            TParticles[EntityNet][#TParticles[EntityNet]+1] = ptfxHandle
                        end
                    end
                    Log:hm("Finished Particle Fx Check.", __loghdr, 3)]]

                    -- No Blood Check
                    if EBleed.Amount <= 0 then
                        EBleed.Amount = 0                                                   --< Floor Blood Amount to Avoid Negatives
                        EBleed[EntityNet] = nil                                             --< Remove Entity from TBleedingEntities
                        Log:hm("Entity has no blood, killing.", __loghdr, 2)
                        TriggerEntityDeath(ped)                                             --< Tell Death System this entity is dead
                        goto TerminationSkip                                                --< Skip the rest of this Entities Wounds
                    end
                    Log:hm("Finished No Blood Check.", __loghdr, 3)

                    -- Low Blood Effects
                    for EId, EData in pairs(EBleed.Effects) do
                        if (EBleed.Amount <= EData.Amount) and EData.IsExecuted == false then
                            EBleed.Effects[EId].IsExecuted = true                            --< Set Executed Boolean
                            Log:hm("Executing Blood Loss Effect: " .. EId, __loghdr, 2)
                            -- Default Settings
                            SetPedWalkStyle(ped, EData.Settings.Anim)
                            SetPlayerDrunkShake(ped, EData.Settings.Intsy)

                            if EData.Settings.RShould then
                                SetPedChancedRagdoll(ped, EData.Settings.RChance, EData.Settings.RTiming)
                            end

                            -- Severity Specific
                            if EId == 1 then

                            elseif EId == 2 then
                                if ped == PlayerPedId() then
                                    CreateCRThread(function(Vars)
                                        local vped = Vars.ped

                                        if IsEntityDead(vped) then return end
                                        if not DoesEntityExist(vped) then return end
                                        if GetEntityBloodLevels(vped) > Vars.level then return end

                                        DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 50)
                                    end,
                                    {
                                        ped = ped,
                                        level = EData.Amount
                                    }, 0, "Effect-Bleedout-BLES1", {ped, 1, HData.DebugHitId})
                                end
                            elseif EId == 3 then
                                if ped == PlayerPedId() then
                                    CreateCRThread(function(Vars)
                                        local vped = Vars.ped

                                        if IsEntityDead(vped) then return end
                                        if not DoesEntityExist(vped) then return end
                                        if GetEntityBloodLevels(vped) > Vars.level then return end

                                        DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 100)
                                    end,
                                    {
                                        ped = ped,
                                        level = EData.Amount
                                    }, 0, "Effect-Bleedout-BLES2", {ped, 1, HData.DebugHitId})
                                end
                            elseif EId == 4 then
                                CreateCRThread(function(Vars)
                                    local vped = Vars.ped

                                    if IsEntityDead(vped) then return end
                                    if not DoesEntityExist(vped) then return end
                                    if GetEntityBloodLevels(vped) > Vars.level then return end

                                    SetPedToRagdoll(vped, 20000, 20000, 0, true, true, true)

                                    if vped == PlayerPedId() then
                                        DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 255)
                                        DisableAllControlActions(0)
                                        SetAudioSpecialEffectMode(2)
                                    end
                                end,
                                {
                                    ped = ped,
                                    level = EData.Amount
                                }, 0, "Effect-Bleedout-BLES3", {ped, 1, HData.DebugHitId})
                            elseif EId == 5 then
                                if not IsEntityDead(ped) then
                                    ApplyDamageToPed(ped, 200, false)
                                end

                                TriggerEntityDeath(ped)
                            end
                        end
                    end
                end
            end

            ::TerminationSkip::
            --Log:hm("Updating Master Table for Entity " .. NetEntityFromID(EntityNet), __loghdr, 3)
            --TBleedingEntities[EntityNet] = EBleed
        end
    end
end)



------------------------------------------------------------------------------------------------------------


-- Syncing Thread
CreateCRThread(function()
    -- Draw Decals Event
    local ToDraw = GetPendingDecals()

    TriggerServerEvent("CR-GunshotWound_BloodTrails_Caller", ToDraw)

    ResetPendingDecals()

    -- Sync Blood Levels
    local ToSet = GetBleedingEntities()

    for EntityNet, EBleed in pairs(ToSet) do
        local BAmount = EBleed.Amount
        local Ent = NetEntityFromID(EntityNet)

        if DoesEntityExist(Ent) then
            UpdateState(Ent, "eblBloodLevels", BAmount)
        end
    end
end, {}, 1000, "Effect-Bleedout-ST", {nil, 1})



------------------------------------------------------------------------------------------------------------


-- Effect Natives
function GetEntityBloodLevels(entity)
    return Entity(entity).state.BloodLevels or Config.Effects.Bleedout.StartingBloodAmount
end

function GetPendingDecals()
    return TPendingDecals
end

function ResetPendingDecals()
    TPendingDecals = {}
end

function GetBleedingEntities()
    return TBleedingEntities
end

function ClearEntityBleedingWounds(entity)
    local EntNet = NetIdFromEntity(entity)

    TBleedingEntities[EntNet] = nil
end

function ClearEntityBleedingWound(entity)
    local EntNet = NetIdFromEntity(entity)

    if TBleedingEntities[EntNet] ~= nil then
        for i,v in pairs(TBleedingEntities[EntNet].Wounds) do
            if v ~= nil then
                TBleedingEntities[EntNet].Wounds[i] = nil
                return
            end
        end
    end
end