---@diagnostic disable: err-nonstandard-symbol
-- TODO Support firearms having multiple calibers, players being able to swap
Damages = {
    --==============================
    -- BLUNT: very light / misc
    --==============================
    [`WEAPON_UNARMED`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_SNOWBALL`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_GARBAGEBAG`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`SNOWBALL`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },

    --==============================
    -- BLUNT: medium
    --==============================
    [`WEAPON_NIGHTSTICK`] = { Wounds = { "mid-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_GOLFCLUB`] = { Wounds = { "mid-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_POOLCUE`] = { Wounds = { "mid-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_BRIEFCASE`] = { Wounds = { "mid-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_BRIEFCASE_02`] = { Wounds = { "mid-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_BALL`] = { Wounds = { "mid-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },

    --==============================
    -- BLUNT: heavy / vehicular
    --==============================
    [`WEAPON_HAMMER`] = { Wounds = { "heavy-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_BAT`] = { Wounds = { "heavy-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_KNUCKLE`] = { Wounds = { "heavy-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_WRENCH`] = { Wounds = { "heavy-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_CROWBAR`] = { Wounds = { "heavy-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_FALL`] = { Wounds = { "mid-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_HIT_BY_WATER_CANNON`] = { Wounds = { "heavy-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_RAMMED_BY_CAR`] = { Wounds = { "heavy-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_RUN_OVER_BY_CAR`] = { Wounds = { "heavy-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`VEHICLE_WEAPON_WATER_CANNON`] = { Wounds = { "heavy-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`DIR_WATER_HYDRANT`] = { Wounds = { "heavy-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },

    --==============================
    -- SHARP: small / edged
    --==============================
    [`WEAPON_KNIFE`] = { Wounds = { "mid-sharp" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_ANIMAL`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_COUGAR`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_BOTTLE`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_DAGGER`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SWITCHBLADE`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- SHARP: heavy / chopping
    --==============================
    [`WEAPON_BATTLEAXE`] = { Wounds = { "mid-sharp" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_HATCHET`] = { Wounds = { "mid-sharp" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MACHETE`] = { Wounds = { "mid-sharp" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`VEHICLE_WEAPON_ROTORS`] = { Wounds = { "mid-sharp" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- EXPLOSIVES: small
    --==============================
    [`WEAPON_GRENADELAUNCHER`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_GRENADE`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_STICKYBOMB`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_FIREWORK`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`FIREWORK`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_PROXMINE`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_COMPACTLAUNCHER`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_PIPEBOMB`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`GRENADE`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`GRENADELAUNCHER`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`STICKYBOMB`] = { Wounds = { "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- EXPLOSIVES: large / anti-vehicle
    --==============================
    [`WEAPON_RPG`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_PASSENGER_ROCKET`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_AIRSTRIKE_ROCKET`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_STINGER`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_VEHICLE_ROCKET`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_EXPLOSION`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_HOMINGLAUNCHER`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_RAILGUN`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_AIR_DEFENCE_GUN`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`VEHICLE_WEAPON_TANK`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`VEHICLE_WEAPON_SPACE_ROCKET`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`VEHICLE_WEAPON_PLANE_ROCKET`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`VEHICLE_WEAPON_PLAYER_HUNTER`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`ROCKET`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`TANKSHELL`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`HI_OCTANE`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`CAR`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`PLANE`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`PETROL_PUMP`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`BIKE`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`BOAT`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`SHIP_DESTROY`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`TRUCK`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`TRAIN`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`BARREL`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`PROPANE`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`BLIMP`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`TANKER`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`PLANE_ROCKET`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`GAS_TANK`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`GAS_CANISTER`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`PROXMINE`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`VALKYRIE_CANNON`] = { Wounds = { "large-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    --==============================
    -- FIRE / HEAT (tick-based; throttled)
    --==============================
    [`WEAPON_MOLOTOV`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`WEAPON_FLARE`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`WEAPON_FLAREGUN`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`MOLOTOV`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`FLARE`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`DIR_STEAM`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },

    [`WEAPON_FIRE`] = { Wounds = { "mid-sharp" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`DIR_FLAME`] = { Wounds = { "mid-sharp" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`DIR_FLAME_EXPLODE`] = { Wounds = { "mid-sharp" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },

    --==============================
    -- GAS / SMOKE (tick-based; throttled)
    --==============================
    [`WEAPON_GRENADELAUNCHER_SMOKE`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`WEAPON_SMOKEGRENADE`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`WEAPON_BZGAS`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`DIR_GAS_CANISTER`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`SMOKEGRENADELAUNCHER`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`SMOKEGRENADE`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`BZGAS`] = { Wounds = { "minor-blunt" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },

    --==============================
    -- OTHER HAZARDS
    --==============================
    [`WEAPON_BARBED_WIRE`] = { Wounds = { "minor-sharp" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },

    --==============================
    -- ELECTRICAL (tick-based; throttled)
    --==============================
    [`WEAPON_STUNGUN`] = { Wounds = { "electrical" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 1000 },
    [`WEAPON_ELECTRIC_FENCE`] = { Wounds = { "electrical" }, Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 1000 },

    --==============================
    -- HANDGUNS / SMGs: 9x19mm class
    --==============================
    [`WEAPON_PISTOL`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_PISTOL_MK2`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_COMBATPISTOL`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_APPISTOL`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_COMBATPDW`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SNSPISTOL`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SNSPISTOL_MK2`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MACHINEPISTOL`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MICROSMG`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SMG`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW", "10MM-GSW", "10MM-FMJ-GSW", "10MM-JHP-GSW", "10MM-AP-GSW", "10MM-HARDCAST-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SMG_MK2`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW", "10MM-GSW", "10MM-FMJ-GSW", "10MM-JHP-GSW", "10MM-AP-GSW", "10MM-HARDCAST-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_VINTAGEPISTOL`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_CERAMICPISTOL`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MINISMG`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_ASSAULTSMG`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    -- Community/custom 9mm-class
    [`WEAPON_GLOCK19`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_GLOCK19GEN4`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_2011`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW", "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_FN509`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_P226`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MP5SDFM`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW", "10MM-GSW", "10MM-FMJ-GSW", "10MM-JHP-GSW", "10MM-AP-GSW", "10MM-HARDCAST-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MINIUZI`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW", "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_P320a`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- HANDGUNS: .45 ACP class
    --==============================
    [`WEAPON_HEAVYPISTOL`] = { Wounds = { "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW", "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MARKSMANPISTOL`] = { Wounds = { "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_GUSENBERG`] = { Wounds = { "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW", "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_NAVYREVOLVER`] = { Wounds = { "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW", "357MAG-GSW", "357MAG-FMJ-GSW", "357MAG-JHP-GSW", "357MAG-SWC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_DOUBLEACTION`] = { Wounds = { "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW", "357MAG-GSW", "357MAG-FMJ-GSW", "357MAG-JHP-GSW", "357MAG-SWC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_REVOLVER`] = { Wounds = { "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW", "357MAG-GSW", "357MAG-FMJ-GSW", "357MAG-JHP-GSW", "357MAG-SWC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_REVOLVER_MK2`] = { Wounds = { "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW", "357MAG-GSW", "357MAG-FMJ-GSW", "357MAG-JHP-GSW", "357MAG-SWC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_P320b`] = { Wounds = { "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW", "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- HANDGUNS: 10mm Auto (NEW GROUP)
    --==============================
    [`WEAPON_GLOCK20`] = { -- Glock 20 uses 10mm Auto
        Wounds = { "10MM-GSW", "10MM-FMJ-GSW", "10MM-JHP-GSW", "10MM-AP-GSW", "10MM-HARDCAST-GSW", "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW" },
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },

    --==============================
    -- PDW / PISTOL: 5.7x28mm (FN Five-seveN)
    --==============================
    [`WEAPON_FIVESEVEN`] = { Wounds = { "57-GSW", "57-FMJ-GSW", "57-SS190-GSW", "57-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    --==============================
    -- SHOTGUNS: 12 gauge buckshot (pellet model)
    --==============================
    [`WEAPON_PUMPSHOTGUN`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_PUMPSHOTGUN_MK2`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_BULLPUPSHOTGUN`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SAWNOFFSHOTGUN`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_DBSHOTGUN`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_COMBATSHOTGUN`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_ASSAULTSHOTGUN`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_AUTOSHOTGUN`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_HEAVYSHOTGUN`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MUSKET`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } }, -- gameplay choice

    -- Custom 12g
    [`WEAPON_M870`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- RIFLES: 5.56x45mm / similar intermediate
    --==============================
    [`WEAPON_CARBINERIFLE`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_CARBINERIFLE_MK2`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_SPECIALCARBINE`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_SPECIALCARBINE_MK2`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_ADVANCEDRIFLE`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_TACTICALRIFLE`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MILITARYRIFLE`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_BULLPUPRIFLE_MK2`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_PRECISIONRIFLE`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Custom 5.56 rifles
    [`WEAPON_M6IC`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM1_M16A4`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_M4`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_M4A1FM`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd11_b`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd11_od`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd11_c`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd14_b`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd14_od`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd14_c`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd16_b`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd16_od`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd16_c`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM1_HK416`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM2_HK416`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM1_M4A1SMR`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM2_M4A1SMR`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    --==============================
    -- RIFLES / LMGs: 7.62x39 / 7.62x51 class
    --==============================
    [`WEAPON_ASSAULTRIFLE`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_ASSAULTRIFLE_MK2`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_COMPACTRIFLE`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_HEAVYRIFLE`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_BULLPUPRIFLE`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MARKSMANRIFLE`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MARKSMANRIFLE_MK2`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MINIGUN`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MG`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_COMBATMG`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_COMBATMG_MK2`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Vehicle/hidden mounted gun hashes modeled as 7.62
    [-1001503935] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Ardent
    [-335937730] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Aqua
    [-358074893] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Comet Safari
    [926602556] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- JB700
    [-2074769625] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Mule Custom
    [-1508194956] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Nightshark
    [-1117887894] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Revolter
    [-348002226] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Savestra
    [-939722436] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Speedo Custom
    [-2019545594] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Viseris
    [-354229862] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- STX/Champ/Deity/…
    [`WEAPON_SNIPERRIFLE`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Custom 7.62 rifles
    [`WEAPON_AKM`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_SR25`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_M110`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MDR2`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    --==============================
    -- .50 CALIBER SEPARATION
    --==============================
    -- PISTOL .50 (.50 AE)
    [`WEAPON_PISTOL50`] = {
        Wounds = { "50AE-GSW", "50AE-FMJ-GSW", "50AE-JHP-GSW", "50AE-AP-GSW", "357MAG-GSW", "357MAG-FMJ-GSW", "357MAG-JHP-GSW", "357MAG-SWC-GSW" },
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },

    -- HEAVY SNIPER (.50 BMG / AMR class)
    [`WEAPON_HEAVYSNIPER`] = {
        Wounds = { "50BMG-GSW", "50BMG-AP-GSW", "50BMG-API-GSW", "50BMG-SLAP-GSW", "338LM-GSW", "338LM-AP-GSW", "338LM-API-GSW", "338LM-MATCH-GSW" },
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },
    [`WEAPON_HEAVYSNIPER_MK2`] = {
        Wounds = { "50BMG-GSW", "50BMG-AP-GSW", "50BMG-API-GSW", "50BMG-SLAP-GSW", "338LM-GSW", "338LM-AP-GSW", "338LM-API-GSW", "338LM-MATCH-GSW" },
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },
    [`WEAPON_REMOTESNIPER`] = {
        Wounds = { "50BMG-GSW", "50BMG-AP-GSW", "50BMG-API-GSW", "50BMG-SLAP-GSW", "338LM-GSW", "338LM-AP-GSW", "338LM-API-GSW", "338LM-MATCH-GSW" },
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },

    --==============================
    -- Misc / Remaining customs
    --==============================
    [`WEAPON_VICTUSXMR`] = { -- often depicted as a .50 cal sniper
        Wounds = { "50BMG-GSW", "50BMG-AP-GSW", "50BMG-API-GSW", "50BMG-SLAP-GSW", "338LM-GSW", "338LM-AP-GSW", "338LM-API-GSW", "338LM-MATCH-GSW" },
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },

    -- MDR (5.56 variant)
    [`WEAPON_MDR`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW", "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
	
	-- SIG Spear LT (LE/civilian 5.56 most common; also 300 BLK exists, but we’ll standardize to 5.56 here)
    [`WEAPON_FM1_SPEARLT`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM2_SPEARLT`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM3_SPEARLT`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM4_SPEARLT`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM5_SPEARLT`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM6_SPEARLT`] = { Wounds = { "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- SIG MCX Spear (.277 Fury / 6.8x51 for LE/mil; distinct terminal class)
    [`WEAPON_MCXSPEAR`] = { Wounds = { "277FURY-GSW", "277FURY-AP-GSW", "277FURY-HYBRID-GSW", "277FURY-SUBSONIC-GSW", "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Remington 700 (LE/civ most common .308 Win / 7.62 NATO)
    [`WEAPON_FM1_REMINGTON700`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM2_REMINGTON700`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM3_REMINGTON700`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM4_REMINGTON700`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Mossberg 590 / Benelli M4 Super 90 (12g)
    [`WEAPON_590`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_2S`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    -- Kriss Vector / UMP45 (.45 ACP class)
    [`WEAPON_KVR`] = { Wounds = { "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW", "10MM-GSW", "10MM-FMJ-GSW", "10MM-JHP-GSW", "10MM-AP-GSW", "10MM-HARDCAST-GSW", "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_AGC`] = { Wounds = { "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW", "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    -- Barrett MRAD (common LE/mil in .338 LM; separate class from 7.62/.50)
    [`WEAPON_TACTICALSNIPER`] = { Wounds = { "338LM-GSW", "338LM-AP-GSW", "338LM-API-GSW", "338LM-MATCH-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW", "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- MRAD (Black)
    [`WEAPON_TACTICALSNIPER_FDE`] = { Wounds = { "338LM-GSW", "338LM-AP-GSW", "338LM-API-GSW", "338LM-MATCH-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW", "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- MRAD (FDE)
    [`WEAPON_TACTICALSNIPER_TANODIZED`] = { Wounds = { "338LM-GSW", "338LM-AP-GSW", "338LM-API-GSW", "338LM-MATCH-GSW", "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW", "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- MRAD (TAN)

    -- Dan Wesson 715 (.357 Magnum class)
    [`WEAPON_MREVOLVER`] = { Wounds = { "357MAG-GSW", "357MAG-FMJ-GSW", "357MAG-JHP-GSW", "357MAG-SWC-GSW", "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Silver
    [`WEAPON_MREVOLVER2`] = { Wounds = { "357MAG-GSW", "357MAG-FMJ-GSW", "357MAG-JHP-GSW", "357MAG-SWC-GSW", "45c-GSW", "45c-FMJ-GSW", "45c-JHP-GSW", "45c-AP-GSW", "45c-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Black

    -- SIG MCX Virtus (realistic LE SBRs often 300 BLK; distinguish from 5.56 rifles)
    [`WEAPON_VIRTUS_1`] = { Wounds = { "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_VIRTUS_2`] = { Wounds = { "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_VIRTUS_3`] = { Wounds = { "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_VIRTUS_4`] = { Wounds = { "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW", "556-GSW", "556-M193-GSW", "556-M855-GSW", "556-M855A1-GSW", "556-MK262-GSW", "556-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Remington 700 PSR (commonly .300 Win Mag in LE; distinct from .338 LM and 7.62)
    [`WEAPON_PMR`] = { Wounds = { "300WM-GSW", "300WM-FMJ-GSW", "300WM-AP-GSW", "300WM-MATCH-GSW", "338LM-GSW", "338LM-AP-GSW", "338LM-API-GSW", "338LM-MATCH-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- AA-12 (12g), incl. short-barrel variant
    [`WEAPON_BK12`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW", "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_BK12_SHORTY`] = { Wounds = { "12g-GSW", "12g-SLUG-GSW", "12g-FLECHETTE-GSW", "12g-DRAGON-GSW", "12g-FRAG-GSW", "small-explosive" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    -- Glock 17 & auto-switch (9mm)
    [`WEAPON_X17M`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },  -- Glock 17
    [`WEAPON_X17MS`] = { Wounds = { "9MM-GSW", "9MM-FMJ-GSW", "9MM-JHP-GSW", "9MM-RIP-GSW", "9MM-AP-GSW", "9MM-SUBSONIC-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } }, -- G17 with auto sear

    -- CMMG Mutant (7.62x39)
    [`WEAPON_MUTANT_LONG`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MUTANT_SHORT`] = { Wounds = { "762-GSW", "762-FMJ-GSW", "762-AP-GSW", "762-MATCH-GSW", "762-SUBSONIC-GSW", "300BLK-GSW", "300BLK-SUPER-GSW", "300BLK-SUBSONIC-GSW", "300BLK-BLACKTIP-GSW" }, Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
}
