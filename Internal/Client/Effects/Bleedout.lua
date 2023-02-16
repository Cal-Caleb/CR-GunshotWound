local BEConfig = Config.Effects.Bleedout
local TBleedingEntities = {}
local TPendingDecals = {}

---Gets Hole Delay Between TBleedingEntities and the Amount to bleed.
---@param WoundData table
---@param BoneGroup integer
---@return integer Delay
---@return integer Amount
---@return boolean IsArtery
local function GetHoleInformation(WoundData, BoneGroup)
    local WoundBleedData = WoundData.Normal[BoneGroup]
    local WoundBleedAmount = WoundBleedData[1]
    local WoundBleedDelay = WoundBleedData[2]
    local WoundIsArtery = false

    if WoundData.ArterialOdds and WoundData.ArtieralDivider and math.random(1, WoundData.ArterialOdds) == 1 then
        WoundBleedDelay = math.floor(WoundBleedDelay / WoundData.ArtieralDivider)
        WoundIsArtery = true
    end

    return WoundBleedDelay, WoundBleedAmount, WoundIsArtery
end

---Creates a New Bleeding Wound Entry
---@diagnostic disable-next-line: undefined-doc-name
---@param BleedingEntity Entity
---@param WData table
---@param BoneGroup integer
---@param DrawDecals boolean
---@diagnostic disable-next-line: undefined-doc-name
---@param VPos vector3
local function CreateNewBleedingWound(BleedingEntity, WData, BoneGroup, DrawDecals, VPos)
    local BDelay, BAmount, WIsArtery = GetHoleInformation(WData, BoneGroup)
    local BENet = NetIDFromEntity(BleedingEntity)

    if WIsArtery then
        IncrementState(BleedingEntity, "ArteryBleeds")
    else
        IncrementState(BleedingEntity, "NormalBleeds")
    end

    TBleedingEntities[BENet] = TBleedingEntities[BENet] or {
        Amount = BEConfig.DefaultBloodLevels,

        Wounds = {},

        Effects = {
            [1] = { -- Minimal Woozy
                Amount      = BEConfig.DefaultBloodLevels * BEConfig.BloodLossEffects[1],
                IsExecuted  = false,
                Settings    = {
                    Anim    = BEConfig.BloodLossEffectsSettings[1].WalkstyleAnimation,
                    Intsy   = BEConfig.BloodLossEffectsSettings[1].ScreenShakeIntensity,
                    RShould = BEConfig.BloodLossEffectsSettings[1].ShouldRagdoll,
                    RChance = BEConfig.BloodLossEffectsSettings[1].RagdollOdds,
                    RTiming = BEConfig.BloodLossEffectsSettings[1].RagdollTiming,
                    SDarken = BEConfig.BloodLossEffectsSettings[5].ShouldDarkenScreen
                }
            },
            [2] = { -- Moderate Woozy, Slight Darken
                Amount      = BEConfig.DefaultBloodLevels * BEConfig.BloodLossEffects[2],
                IsExecuted  = false,
                Settings    = {
                    Anim    = BEConfig.BloodLossEffectsSettings[2].WalkstyleAnimation,
                    Intsy   = BEConfig.BloodLossEffectsSettings[2].ScreenShakeIntensity,
                    RShould = BEConfig.BloodLossEffectsSettings[2].ShouldRagdoll,
                    RChance = BEConfig.BloodLossEffectsSettings[2].RagdollOdds,
                    RTiming = BEConfig.BloodLossEffectsSettings[2].RagdollTiming,
                    SDarken = BEConfig.BloodLossEffectsSettings[5].ShouldDarkenScreen
                }
            },
            [3] = { -- Moderate Woozy, Heavy Darken
                Amount      = BEConfig.DefaultBloodLevels * BEConfig.BloodLossEffects[3],
                IsExecuted  = false,
                Settings    = {
                    Anim    = BEConfig.BloodLossEffectsSettings[3].WalkstyleAnimation,
                    Intsy   = BEConfig.BloodLossEffectsSettings[3].ScreenShakeIntensity,
                    RShould = BEConfig.BloodLossEffectsSettings[3].ShouldRagdoll,
                    RChance = BEConfig.BloodLossEffectsSettings[3].RagdollOdds,
                    RTiming = BEConfig.BloodLossEffectsSettings[3].RagdollTiming,
                    SDarken = BEConfig.BloodLossEffectsSettings[5].ShouldDarkenScreen
                }
            },
            [4] = { -- Blackout
                Amount      = BEConfig.DefaultBloodLevels * BEConfig.BloodLossEffects[4],
                IsExecuted  = false,
                Settings    = {
                    Anim    = BEConfig.BloodLossEffectsSettings[4].WalkstyleAnimation,
                    Intsy   = BEConfig.BloodLossEffectsSettings[4].ScreenShakeIntensity,
                    RShould = BEConfig.BloodLossEffectsSettings[4].ShouldRagdoll,
                    RChance = BEConfig.BloodLossEffectsSettings[4].RagdollOdds,
                    RTiming = BEConfig.BloodLossEffectsSettings[4].RagdollTiming,
                    SDarken = BEConfig.BloodLossEffectsSettings[5].ShouldDarkenScreen
                }
            },
            [5] = { -- Fatal
                Amount      = BEConfig.DefaultBloodLevels * BEConfig.BloodLossEffects[5],
                IsExecuted  = false,
                Settings    = {
                    Anim    = BEConfig.BloodLossEffectsSettings[5].WalkstyleAnimation,
                    Intsy   = BEConfig.BloodLossEffectsSettings[5].ScreenShakeIntensity,
                    RShould = BEConfig.BloodLossEffectsSettings[5].ShouldRagdoll,
                    RChance = BEConfig.BloodLossEffectsSettings[5].RagdollOdds,
                    RTiming = BEConfig.BloodLossEffectsSettings[5].RagdollTiming,
                    SDarken = BEConfig.BloodLossEffectsSettings[5].ShouldDarkenScreen
                }
            }
        }
    }

    TBleedingEntities[BENet].Wounds[#TBleedingEntities[BENet].Wounds + 1] = {
        WBDelay         = BDelay,
        WBAmount        = BAmount,
        WBPos           = VPos,
        WBBone          = BoneGroup,
        WBDraw          = DrawDecals,

        Internal        = {0, 0}, -- Includes Internal Timer & TParticles Ensure.
    }
end
function DoBleedoutToPed(ped, woundData, boneGroup, drawBlood, lhc) CreateNewBleedingWound(ped, woundData, boneGroup, drawBlood, lhc) end



------------------------------------------------------------------------------------------------------------


-- Iterating Thread
CLib:onReady(function()
    while true do
        Wait(0)
        for EntityNet, EBleed in pairs(TBleedingEntities) do                                --< Go threw TBleedingEntities.
            if EBleed == nil then goto TerminationSkip end                                  --< Skip if Nil

            if not DoesEntityExist(NetEntityFromId(EntityNet)) then
                TBleedingEntities[EntityNet] = nil
                warn("Entity " .. EntityNet .. " stopped existing.")
                goto TerminationSkip
            end

            Wait(BEConfig.EntityFrequency)                                                  --< Delay per Entity Net to Smooth out Usage.

            for _, HData in pairs(EBleed.Wounds) do                                         --< Go threw Wounds.

                Wait(BEConfig.WoundFrequency)                                               --< Delay per Wound to Smooth out Usage.

                if GetGameTimer() > HData.Internal[1] then                                  --< Check that Game Timer > Internal Delay.
                    -----------------------------------------------------------------------------------------
                    local ped = NetEntityFromID(EntityNet)                                  --< Get Ped from Network ID.
                    if not DoesEntityExist(ped) then goto TerminationSkip end               --< Skip if the Entity no longer exists.

                    -- Exsistence Check
                    if not DoesEntityExist(ped) then
                        EBleed[EntityNet] = nil

                        goto TerminationSkip
                    end

                    -- Update Blood Levels and Internal Delay Timer
                    HData.Internal[1] = GetGameTimer() + HData.WBDelay                      --< Update Interal Delay Timer.
                    EBleed.Amount = EBleed.Amount - HData.WBAmount                          --< Remove Blood from Entity

                    -- Draw Blood
                    if HData.WBDraw == true and GetVehiclePedIsIn(ped, false) == 0 then
                        TPendingDecals[#TPendingDecals+1] = {                               --< Post Draw Call
                            coords = GetGroundCoordsAtEntity(ped),
                            amount = HData.WBAmount
                        }
                    end

                    -- No Blood Check
                    if EBleed.Amount <= 0 then
                        EBleed.Amount = 0                                                   --< Floor Blood Amount to Avoid Negatives
                        EBleed[EntityNet] = nil                                             --< Remove Entity from TBleedingEntities
                        ApplyDamageToPed(ped, 999, false)                                   --< Kill the Entity

                        goto TerminationSkip                                                --< Skip the rest of this Entities Wounds
                    end

                    -- Low Blood Effects
                    for EId, EData in pairs(EBleed.Effects) do
                        if (EBleed.Amount <= EData.Amount) and EData.IsExecuted == false then
                            TBleedingEntities[EntityNet].Effects[EId].IsExecuted = true      --< Set Executed Boolean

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
                                        local entityBloodLvls = GetEntityBloodLevels(Vars.pedNet)

                                        if IsEntityDead(vped) then return "Entity is Dead" end
                                        if not DoesEntityExist(vped) then return "Entity doesnt Exist" end
                                        if entityBloodLvls > Vars.level then return "Entity blood is out of level" end

                                        if Vars.shouldDarken then
                                            local bloodAlpha = 0

                                            if entityBloodLvls > EBleed.Effects[4].Amount then
                                                bloodAlpha = math.floor((EBleed.Effects[4].Amount /entityBloodLvls) * 200)
                                            end

                                            DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, bloodAlpha)
                                        end
                                    end,
                                    {
                                        ped = ped,
                                        pedNet = EntityNet,
                                        level = EData.Amount,
                                        shouldDarken = EData.Settings.SDarken
                                    }, 0, "Effect-Bleedout-BLES1", {ped, 1})
                                end
                            elseif EId == 3 then
                                if ped == PlayerPedId() then
                                    CreateCRThread(function(Vars)
                                        local vped = Vars.ped
                                        local entityBloodLvls = GetEntityBloodLevels(Vars.pedNet)

                                        if IsEntityDead(vped) then return "Entity is Dead" end
                                        if not DoesEntityExist(vped) then return "Entity doesnt Exist" end
                                        if entityBloodLvls > Vars.level then return "Entity blood is out of level" end

                                        if Vars.shouldDarken then
                                            local bloodAlpha = 0

                                            if entityBloodLvls > EBleed.Effects[4].Amount then
                                                bloodAlpha = math.floor((EBleed.Effects[4].Amount /entityBloodLvls) * 200)
                                            end

                                            DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, bloodAlpha)
                                        end
                                    end,
                                    {
                                        ped = ped,
                                        pedNet = EntityNet,
                                        level = EData.Amount,
                                        shouldDarken = EData.Settings.SDarken
                                    }, 0, "Effect-Bleedout-BLES2", {ped, 1})
                                end
                            elseif EId == 4 then
                                CreateCRThread(function(Vars)
                                    local vped = Vars.ped
                                    local entityBloodLvls = GetEntityBloodLevels(Vars.pedNet)

                                    if IsEntityDead(vped) then return "Entity is Dead" end
                                    if not DoesEntityExist(vped) then return "Entity doesnt Exist" end
                                    if entityBloodLvls > Vars.level then return "Entity blood is out of level" end

                                    SetPedToRagdoll(vped, 10000, 10000, 0, true, true, true)

                                    if vped == PlayerPedId() then
                                        DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 255)
                                        DisableAllControlActions(0)
                                        SetAudioSpecialEffectMode(2)
                                    end
                                end,
                                {
                                    ped = ped,
                                    pedNet = EntityNet,
                                    level = EData.Amount,
                                }, 0, "Effect-Bleedout-BLES3", {ped, 1})
                            elseif EId == 5 then
                                if not IsEntityDead(ped) then
                                    ApplyDamageToPed(ped, 999, false)
                                end

                                TBleedingEntities[EntityNet] = nil

                                warn("Entity " .. EntityNet .. " ran out of blood.")

                                goto TerminationSkip
                            end
                        end
                    end
                end
            end

            ::TerminationSkip::
        end
    end
end)



------------------------------------------------------------------------------------------------------------


-- Syncing Thread
CreateCRThread(function()
    local ToDraw = GetPendingDecals()
    TriggerServerEvent("CR-GunshotWound_BloodTrails_Caller", ToDraw)
    ResetPendingDecals()

    for EntityNet, EntityData in pairs(TBleedingEntities) do
        local Entity = NetEntityFromId(EntityNet)

        if Entity then
            SetState(Entity, "BloodLevels", EntityData.Amount)
        end
    end
end, {}, 250, "Effect-Bleedout-ST", {nil, 1})



------------------------------------------------------------------------------------------------------------


-- Effect Natives
function GetEntityBloodLevels(entityNet)
    local EntityData = GetBleedingEntities()[entityNet]

    if EntityData then
        return EntityData.Amount
    else
        return BEConfig.DefaultBloodLevels
    end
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