local config = Config.Systems.Main
local __loghdr = "Handler"

local function RunOdds(p1)
    if p1 == nil then return false end

    local r = math.random(1, p1)

    if r == 1 then
        return true
    else
        return false
    end
end

local function IsArmorAble(armorData, hitBoneGroup, wepData)
    if hitBoneGroup == 0 then
        armorData = armorData.Helmet
    else
        armorData = armorData.Body
    end

    if armorData == nil or armorData.BonesProtected == nil then
        return false
    else
        if armorData.BonesProtected[hitBoneGroup] == true then
            if armorData.ArmorLevel >= wepData.Damage.MaxArmorLevel then
                return true
            else
                return false
            end
        else
            return false
        end
    end
end

local function TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)
    if wepData.Damage.Enabled == true then
        if RunOdds(wepData.Damage.Odds) == true then
            DoDamageToPed(regData.Ped, wepData, boneData, regData.Distance, armorData, ArmorActiveThisHit, HitId)
            Hit:Update(HitId, "Effect_Damage", true)
            Log:hm("Applied Damage Effect.", __loghdr, 3)
        else
            Log:hm("Damage Effect failed odds and checks.", __loghdr, 2)
        end
    end
end

local function TriggerBleedoutEffect(regData, wepData, boneData, drawBlood, np1, lhc, HitId)
    if wepData.Bleedout.Enabled == true and np1 == false then
        if RunOdds(wepData.Bleedout.Odds) == true then
            DoBleedoutToPed(regData.Ped, wepData, boneData, drawBlood, lhc, HitId)
            Hit:Update(HitId, "Effect_Bleedout", true)
            Log:hm("Applied Bleedout Effect.", __loghdr, 3)

            if RunOdds(wepData.Bleedout.OddsOf2ndBleedout) == true then
                DoBleedoutToPed(regData.Ped, wepData, boneData, drawBlood, lhc, HitId)
                Hit:Update(HitId, "Effect_2x_Bleedout", true)
                Log:hm("Applied 2nd Bleedout Effect.", __loghdr, 3)
            else
                Log:hm("2nd Bleedout Effect failed odds and checks.", __loghdr, 2)
            end
        else
            Log:hm("Bleedout Effect failed odds and checks.", __loghdr, 2)
        end
    end
end

local function TriggerBlackoutEffect(regData, wepData, boneData, hitBoneGroup, HitId)
    if wepData.Blackout.Enabled == true and (hitBoneGroup == 0 and config.BlackoutRequiresHeadHit == true) then
        if RunOdds(wepData.Blackout.Odds) == true then
            DoBlackoutToPed(regData.Ped, wepData, boneData, HitId)
            Hit:Update(HitId, "Effect_Blackout", true)
            Log:hm("Applied Blackout Effect.", __loghdr, 3)
        else
            Log:hm("Blackout Effect failed odds and checks.", __loghdr, 2)
        end
    end
end

local function TriggerRagdollEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, hitBoneGroup, HitId)
    if wepData.Ragdoll.Enabled == true and IsPedHuman(regData.Ped) == 1 then
        if RunOdds(wepData.Ragdoll.Odds) == true or ((hitBoneGroup == 8 or hitBoneGroup == 9) and wepData.Ragdoll.LegsBypass == true) then
            DoRagdollToPed(regData.Ped, wepData, boneData, armorData, ArmorActiveThisHit, HitId)
            Hit:Update(HitId, "Effect_Ragdoll", true)
            Log:hm("Applied Ragdoll Effect.", __loghdr, 3)
        else
            Log:hm("Ragdoll Effect failed odds and checks.", __loghdr, 2)
        end
    end
end

local function TriggerConcussionEffect(regData, wepData, hitBoneGroup, HitId)
    if wepData.Concussion.Enabled == true and (hitBoneGroup == 0 and config.ConcussionRequiresHeadHit) then
        if RunOdds(wepData.Concussion.Odds) == true then
            DoConcussionToPed(regData.Ped, wepData, HitId)
            Hit:Update(HitId, "Effect_Concussion", true)
            Log:hm("Applied Concussion Effect.", __loghdr, 3)
        else
            Log:hm("Concussion Effect failed odds and checks.", __loghdr, 2)
        end
    end
end

local function TriggerBoneFractureEffect(regData, wepData, hitBoneGroup, ArmorActiveThisHit, HitId)
    if wepData.BoneFracture.Enabled == true and ArmorActiveThisHit == false and IsPedHuman(regData.Ped) == 1 then
        if RunOdds(wepData.BoneFracture.Odds) == true then
            DoBoneFractureToPed(regData.Ped, wepData, hitBoneGroup, HitId)
            Hit:Update(HitId, "Effect_BoneFracture", true)
            Log:hm("Applied Bone Fracture Effect.", __loghdr, 3)
        else
            Log:hm("Bone Fracture Effect failed odds and checks.", __loghdr, 2)
        end
    end
end

local function TriggerTBIEffect(regData, wepData, boneData, HitId)
    if wepData.TBI.Enabled == true and IsPedHuman(regData.Ped) == 1 then
        if RunOdds(wepData.TBI.Odds) == true then
            DoBlackoutToPed(regData.Ped, wepData, boneData, HitId)
            DoTBIToPed(regData.Ped, wepData, boneData, HitId)
            Hit:Update(HitId, "Effect_TBI", true)
            Log:hm("Applied TBI Effect.", __loghdr, 3)
        else
            Log:hm("TBI Effect failed odds and checks.", __loghdr, 2)
        end
    end
end

local function TriggerParalyzationEffect(regData, wepData, boneData, lhc, ArmorActiveThisHit, HitId)
    if wepData.Paralyzation.Enabled == true and ArmorActiveThisHit == false and IsPedHuman(regData.Ped) == 1 then
        DoParalyzationToPed(regData.Ped, wepData, boneData, lhc, HitId)
        Hit:Update(HitId, "Effect_Paralyzation", true)
        Log:hm("Applied Paralyzation Effect.", __loghdr, 3)
    else
        Log:hm("Paralyzation Effect failed odds and checks.", __loghdr, 2)
    end
end

local function TriggerShockEffect(regData, wepData, boneData, HitId)
    if wepData.Shock.Enabled == true then
        if RunOdds(wepData.Shock.Odds) == true then
            DoShockToPed(regData.Ped, wepData, boneData, HitId)
            Hit:Update(HitId, "Effect_Shock", true)
            Log:hm("Applied Shock Effect.", __loghdr, 3)
        else
            Log:hm("Shock Effect failed odds and checks.", __loghdr, 2)
        end
    end
end

---Initiate Master Handler to Trigger Effects
---@param regData table Registry Data
---@param wepInfo table Weapon Information
---@param wepData table Weapon Data
---@param boneData table Bone Data
---@diagnostic disable-next-line: undefined-doc-name
---@param lhc vector3 Localized Hit Coords
---@param armorData table Armor Data
---@param HitId number Hit ID
function InitHandler(regData, wepInfo, wepData, boneData, lhc, armorData, HitId)
    local hitBoneGroup = boneData.BoneTable.BoneGroup

    if config.MakeInjuredPedsPersistent == true then
        SetPedPersistent(regData.Ped)

        Hit:Update(HitId, "Victim_Made_Persistent", true)
    end

    -- Update Me!
    PlayPain(regData.Ped, 7)

    local ArmorActiveThisHit = IsArmorAble(armorData, hitBoneGroup, wepData)

    Hit:Update(HitId, "Victim_Has_Armor", ArmorActiveThisHit)

    if wepInfo.Index == 0 or wepInfo.Index == 1 then
        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)

        -- Bleedout --
        TriggerBleedoutEffect(regData, wepData, boneData, true, ArmorActiveThisHit, lhc, HitId)

        -- Blackout --
        TriggerBlackoutEffect(regData, wepData, boneData, hitBoneGroup, HitId)

        -- Ragdoll --
        TriggerRagdollEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, hitBoneGroup, HitId)

        -- Concussion --
        TriggerConcussionEffect(regData, wepData, hitBoneGroup, HitId)

        -- Bone Fracture --
        TriggerBoneFractureEffect(regData, wepData, hitBoneGroup, ArmorActiveThisHit, HitId)
    end
    if wepInfo.Index == 2 then
        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)

        -- Bleedout --
        TriggerBleedoutEffect(regData, wepData, boneData, true, ArmorActiveThisHit, lhc, HitId)

        -- Blackout --
        TriggerBlackoutEffect(regData, wepData, boneData, hitBoneGroup, HitId)

        -- Ragdoll --
        TriggerRagdollEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, hitBoneGroup, HitId)

        -- Concussion --
        TriggerConcussionEffect(regData, wepData, hitBoneGroup, HitId)

        -- Bone Fracture --
        TriggerBoneFractureEffect(regData, wepData, hitBoneGroup, ArmorActiveThisHit, HitId)

        -- TBI --
        TriggerTBIEffect(regData, wepData, boneData, HitId)
    end
    if wepInfo.Index == 3 or wepData.Index == 4 then
        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)

        -- Internal Bleedout --
        TriggerBleedoutEffect(regData, wepData, boneData, false, ArmorActiveThisHit, lhc, HitId)

        -- Bleedout --
        TriggerBleedoutEffect(regData, wepData, boneData, true, ArmorActiveThisHit, lhc, HitId)

        -- Ragdoll --
        TriggerRagdollEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, hitBoneGroup, HitId)

        -- Paralyzation --
        TriggerParalyzationEffect(regData, wepData, boneData, lhc, ArmorActiveThisHit, HitId)

        -- Shock --
        TriggerShockEffect(regData, wepData, boneData, HitId)
    end
    if wepInfo.Index == 5 or wepInfo.Index == 6 or wepInfo.Index == 7 or wepInfo.Index == 8 then
        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)

        -- Internal Bleedout --
        TriggerBleedoutEffect(regData, wepData, boneData, false, ArmorActiveThisHit, lhc, HitId)

        -- Bleedout --
        TriggerBleedoutEffect(regData, wepData, boneData, true, ArmorActiveThisHit, lhc, HitId)

        -- Ragdoll --
        TriggerRagdollEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, hitBoneGroup, HitId)

        -- Bone Fracture --
        TriggerBoneFractureEffect(regData, wepData, hitBoneGroup, ArmorActiveThisHit, HitId)

        -- Paralyzation --
        TriggerParalyzationEffect(regData, wepData, boneData, lhc, ArmorActiveThisHit, HitId)

        -- Shock --
        TriggerShockEffect(regData, wepData, boneData, HitId)
    end
    if wepInfo.Index == 9 or wepInfo.Index == 10 then
        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)

        -- Ragdoll --
        TriggerRagdollEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, hitBoneGroup, HitId)

        -- Bone Fracture --
        TriggerBoneFractureEffect(regData, wepData, hitBoneGroup, ArmorActiveThisHit, HitId)

        -- Shock --
        TriggerShockEffect(regData, wepData, boneData, HitId)

        local w = math.random(wepData.MultiBleed.NoOfBleedoutsMin, wepData.MultiBleed.NoOfBleedoutsMax)
        for i=1, w do
            Wait(0)
            -- Internal Bleedout --
            TriggerBleedoutEffect(regData, wepData, boneData, false, ArmorActiveThisHit, lhc, HitId)

            -- Bleedout --
            TriggerBleedoutEffect(regData, wepData, boneData, true, ArmorActiveThisHit, lhc, HitId)
        end
    end
    if wepInfo.Index == 11 then
        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)
    end
    if wepInfo.Index == 12 then
        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)

        -- Shock --
        TriggerShockEffect(regData, wepData, boneData, HitId)
    end
    if wepInfo.Index == 13 then
        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)

        -- Ragdoll --
        TriggerRagdollEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, hitBoneGroup, HitId)

        -- Shock --
        TriggerShockEffect(regData, wepData, boneData, HitId)
    end
    if wepInfo.Index == 14 then
        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)

        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)
    end
    if wepInfo.Index == 15 then
        -- Damage --
        TriggerDamageEffect(regData, wepData, boneData, armorData, ArmorActiveThisHit, HitId)

        -- Blackout --
        TriggerBlackoutEffect(regData, wepData, boneData, hitBoneGroup, HitId)
    end

    -- Apply Damage Record --
    if ArmorActiveThisHit then
        UpdateDRData(regData.Ped, boneData.BoneTable.BoneGroup, 2)
        Log:hm("Hit was a Armor Hit, setting to be a bruise hit.", __loghdr, 3)
    else
        UpdateDRData(regData.Ped, boneData.BoneTable.BoneGroup, wepInfo.Index)
        Log:hm("Hit was not a Armor Hit.", __loghdr, 3)
    end

    -- Apply Darken --
    if regData.Ped == PlayerPedId() then
        TriggerTunnelVision(wepInfo.Index, hitBoneGroup, HitId)

        if not Config.Framework then
            SendNUIMessage({
                type = 'mClose'
            })
        end
    end

    Hit:Update(HitId, "Finish_Time", GetOSTime())
    Hit:Update(HitId, "Execution_Time", GetGameTimer() - Hit:Get(HitId, "Execution_Time"))
end