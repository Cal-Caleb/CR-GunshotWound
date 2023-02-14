---Initiate Wound Handler to Trigger Effects
---@param hitData table Wound Data
function InitWoundHandler(hitData)

    -- Blackout
    local blackoutWoundData = hitData.WoundData.EffectSettings.Blackout

    if blackoutWoundData and blackoutWoundData.Enabled and (not Config.Effects.Blackout.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, blackoutWoundData.Odds) == 1 then
        DoBlackoutToPed(hitData.Entity, blackoutWoundData, hitData.BoneGroup)

        print("Blackout")
    end

    -- Bleedout
    local bleedoutWoundData = hitData.WoundData.EffectSettings.Bleedout

    if bleedoutWoundData and bleedoutWoundData.Enabled and math.random(1, bleedoutWoundData.Odds) == 1 then
        DoBleedoutToPed(hitData.Entity, hitData.WoundData, hitData.BoneGroup, true, hitData.LocalHitCoords)

        print("Bleedout")
    end
end