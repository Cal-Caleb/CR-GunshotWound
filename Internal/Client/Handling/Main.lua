---Initiate Wound Handler to Trigger Effects
---@param hitData table Wound Data
function InitWoundHandler(hitData)

    -- Blackout
    local blackoutWoundData = hitData.WoundData.EffectSettings.Blackout

    if blackoutWoundData and blackoutWoundData.Enabled and (not Config.Effects.Blackout.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, blackoutWoundData.Odds) == 1 then
        DoBlackoutToPed(hitData.Entity, blackoutWoundData, hitData.BoneGroup)
    end

    -- Bleedout
    local bleedoutWoundData = hitData.WoundData.EffectSettings.Bleedout

    if bleedoutWoundData and bleedoutWoundData.Enabled and math.random(1, bleedoutWoundData.Odds) == 1 then
        DoBleedoutToPed(hitData.Entity, bleedoutWoundData, hitData.BoneGroup, true, hitData.LocalHitCoords)
    end

    -- Bone Fracture
    local boneFractureWoundData = hitData.WoundData.EffectSettings.BoneFracture

    if boneFractureWoundData and boneFractureWoundData.Enabled and math.random(1, boneFractureWoundData.Odds) == 1 and IsPedHuman(hitData.Entity) then
        DoBoneFractureToPed(hitData.Entity, boneFractureWoundData, hitData.BoneData, hitData.BoneGroup)
    end

    -- Concussion
    local concussionWoundData = hitData.WoundData.EffectSettings.Concussion

    if concussionWoundData and concussionWoundData.Enabled and (not Config.Effects.Concussion.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, concussionWoundData.Odds) == 1 then
        DoConcussionToPed(hitData.Entity, concussionWoundData, hitData.BoneGroup)
    end
end