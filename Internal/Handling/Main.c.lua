---Initiate Wound Handler to Trigger Effects
---@param hitData table Wound Data
function InitWoundHandler(hitData)

    -- Blackout
    local blackoutWoundData = hitData.WoundData.EffectSettings.Blackout

    if blackoutWoundData and blackoutWoundData.Enabled and (not Config.Effects.Blackout.RequiresHeadHit or __HITDATA__) and math.random(1, blackoutWoundData.Odds) == 1 then
        DoBlackoutToPed(hitData.Entity, blackoutWoundData)
    end
end