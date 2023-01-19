--[[
    Executes a hit on the ped.
    p1: Vicitm Ped,
    p2: Suspect Ped,
    p3: Weapon Used

    No Return.
]]
exports('ExecuteHit', function(p1, p2, p3)
    return ExternalExecHit(p1, p2, p3)
end)

--[[
    Revives the Ped
    p1: Reviving Ped

    No Return.
]]
exports('Revive', function(p1)
    return PlayerRevivingThemself(p1)
end)

--[[
    Revives Nearest Ped to Reference Ped.
    p1: Reference Ped

    No Return.
]]
exports('ReviveNearest', function(p1)
    return PlayerRevivingAnother(p1)
end)

--[[
    Get Revival Chances for Ped.
    p1: Ped

    Returns a Bool, true if the ped would survive, false if they would die.
]]
exports('RevivalOdds', function(p1)
    return GetRevivalChances(p1)
end)

--[[
    Updates Statebag for Entity.
    p1: Entity,
    p2: Variable Name,
    p3: Value to Set

    No Return.
]]
exports('UpdateState', function(p1, p2, p3)
    return UpdateState(p1, p2, p3)
end)

--[[
    Fresh Statebag for Entity.
    p1: Entity

    No Return.
]]
exports('FreshState', function(p1)
    return FreshStateBag(p1)
end)

--[[
    Adds a new entry to Damage Records.
    p1: Entity,
    p2: BoneGroup,
    p3: WeaponIndex

    No Return.
]]
exports('AddToDR', function(p1, p2, p3)
    return UpdateDRData(p1, p2, p3)
end)

--[[
    Makes Entity Persistent.
    p1: Entity

    No Return.
]]
exports('SetEntityPersistent', function(p1)
    return SetPedPersistent(p1)
end)

--[[
    Get the Nearest Dead Ped to Entity.
    p1: Entity

    Returns a entity, the deceased ped.
]]
exports('GetNearestDeadPedToEntity', function(p1)
    return GetNearestPed(p1, true)
end)

--[[
    Get the Nearest Ped to Entity.
    p1: Entity

    Returns a entity, the ped.
]]
exports('GetNearestPedToEntity', function(p1)
    return GetNearestPed(p1, false)
end)

--[[
    Get the Players Local Time Formatted.

    Returns a string, the Local Time Formatted.
]]
exports('GetLocalTimeFormatted', function()
    return GetLocalTimeString()
end)

--[[
    Gets the Bone Group Data (Wound Severity, Plain Text, and ShouldHaveImpact).
    p1: BoneGroup

    Returns a table, including the data.
]]
exports('GetBoneGroupData', function(p1)
    return LookupBoneGroup(p1)
end)

--[[
    Gets the Weapon Index Data (Wound Severity, Plain Text, and ShouldHaveImpact).
    p1: WeaponIndex

    Returns a table, including the data.
]]
exports('GetWeaponIndexData', function(p1)
    return LookupWeaponIndex(p1)
end)

--[[
    Hardkills All Effects for the Ped.
    p1: Ped

    No Return.
]]
exports('HardkillAllEffects', function(p1)
    return HardKillEffects(p1)
end)

--[[
    Hardkills Specific Effect for the Ped.
    p1: Ped,
    p2: EffectId

    Effect IDs:
    0: Blackout
    1: Bleedout
    2: BoneFracture
    3: Concussion
    4: Paralyzation
    5: Shock
    6: TBI
    7: TunnelVision

    No Return.
]]
exports('HardkillSpecificEffect', function(p1, p2)
    return SetIndividualHardkill(p1, p2)
end)

--[[
    If you disable GSW Death System, you'll want to call this upon revival.
    This resets effects, the statebag, and resets walkstyle.

    If you don't do this, upon death, effects will last.
]]
exports("CRGSW_DeathReset", function(p1)
    HardKillEffects(p1)
    ResetPedMovementClipset(p1, 0.0)
    FreshStateBag(p1)
end)

------------------------------------------------------------------------------------------------------------------ LEGACY

--[[
    Executes a hit on the ped.
    p1: Vicitm Ped,
    p2: Suspect Ped,
    p3: Weapon Used

    No Return.
]]
exports('CRGSW_ExecuteHit', function(p1, p2, p3)
    return ExternalExecHit(p1, p2, p3)
end)

--[[
    Revives the Ped
    p1: Reviving Ped

    No Return.
]]
exports('CRGSW_Revive', function(p1)
    return PlayerRevivingThemself(p1)
end)

--[[
    Revives Nearest Ped to Reference Ped.
    p1: Reference Ped

    No Return.
]]
exports('CRGSW_ReviveNearest', function(p1)
    return PlayerRevivingAnother(p1)
end)

--[[
    Get Revival Chances for Ped.
    p1: Ped

    Returns a Bool, true if the ped would survive, false if they would die.
]]
exports('CRGSW_RevivalOdds', function(p1)
    return GetRevivalChances(p1)
end)

--[[
    Updates Statebag for Entity.
    p1: Entity,
    p2: Variable Name,
    p3: Value to Set

    No Return.
]]
exports('CRGSW_UpdateState', function(p1, p2, p3)
    return UpdateState(p1, p2, p3)
end)

--[[
    Fresh Statebag for Entity.
    p1: Entity

    No Return.
]]
exports('CRGSW_FreshState', function(p1)
    return FreshStateBag(p1)
end)

--[[
    Adds a new entry to Damage Records.
    p1: Entity,
    p2: BoneGroup,
    p3: WeaponIndex

    No Return.
]]
exports('CRGSW_AddToDR', function(p1, p2, p3)
    return UpdateDRData(p1, p2, p3)
end)

--[[
    Makes Entity Persistent.
    p1: Entity

    No Return.
]]
exports('CRGSW_SetEntityPersistent', function(p1)
    return SetPedPersistent(p1)
end)

--[[
    Get the Nearest Dead Ped to Entity.
    p1: Entity

    Returns a entity, the deceased ped.
]]
exports('CRGSW_GetNearestDeadPedToEntity', function(p1)
    return GetNearestPed(p1, true)
end)

--[[
    Get the Nearest Ped to Entity.
    p1: Entity

    Returns a entity, the ped.
]]
exports('CRGSW_GetNearestPedToEntity', function(p1)
    return GetNearestPed(p1, false)
end)

--[[
    Get the Players Local Time Formatted.

    Returns a string, the Local Time Formatted.
]]
exports('CRGSW_GetLocalTimeFormatted', function()
    return GetLocalTimeString()
end)

--[[
    Gets the Bone Group Data (Wound Severity, Plain Text, and ShouldHaveImpact).
    p1: BoneGroup

    Returns a table, including the data.
]]
exports('CRGSW_GetBoneGroupData', function(p1)
    return LookupBoneGroup(p1)
end)

--[[
    Gets the Weapon Index Data (Wound Severity, Plain Text, and ShouldHaveImpact).
    p1: WeaponIndex

    Returns a table, including the data.
]]
exports('CRGSW_GetWeaponIndexData', function(p1)
    return LookupWeaponIndex(p1)
end)

--[[
    Hardkills All Effects for the Ped.
    p1: Ped

    No Return.
]]
exports('CRGSW_HardkillAllEffects', function(p1)
    return HardKillEffects(p1)
end)

--[[
    Hardkills Specific Effect for the Ped.
    p1: Ped,
    p2: EffectId

    Effect IDs:
    0: Blackout
    1: Bleedout
    2: BoneFracture
    3: Concussion
    4: Paralyzation
    5: Shock
    6: TBI
    7: TunnelVision

    No Return.
]]
exports('CRGSW_HardkillSpecificEffect', function(p1, p2)
    return SetIndividualHardkill(p1, p2)
end)

--[[
    If you disable GSW Death System, you'll want to call this upon revival.
    This resets effects, the statebag, and resets walkstyle.

    If you don't do this, upon death, effects will last.
]]
exports("CRGSW_DeathReset", function(p1)
    HardKillEffects(p1)
    ResetPedMovementClipset(p1, 0.0)
    FreshStateBag(p1)
end)