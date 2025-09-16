---@diagnostic disable: err-nonstandard-symbol
-- TODO Support firearms having multiple calibers, players being able to swap
Damages = {
    --==============================
    -- BLUNT: very light / misc
    --==============================
    [`WEAPON_UNARMED`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_SNOWBALL`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_GARBAGEBAG`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`SNOWBALL`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },

    --==============================
    -- BLUNT: medium
    --==============================
    [`WEAPON_NIGHTSTICK`] = { Wound = "mid-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_GOLFCLUB`] = { Wound = "mid-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_POOLCUE`] = { Wound = "mid-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_BRIEFCASE`] = { Wound = "mid-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_BRIEFCASE_02`] = { Wound = "mid-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_BALL`] = { Wound = "mid-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },

    --==============================
    -- BLUNT: heavy / vehicular
    --==============================
    [`WEAPON_HAMMER`] = { Wound = "heavy-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_BAT`] = { Wound = "heavy-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_KNUCKLE`] = { Wound = "heavy-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_WRENCH`] = { Wound = "heavy-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_CROWBAR`] = { Wound = "heavy-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_FALL`] = { Wound = "mid-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_HIT_BY_WATER_CANNON`] = { Wound = "heavy-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_RAMMED_BY_CAR`] = { Wound = "heavy-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`WEAPON_RUN_OVER_BY_CAR`] = { Wound = "heavy-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`VEHICLE_WEAPON_WATER_CANNON`] = { Wound = "heavy-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },
    [`DIR_WATER_HYDRANT`] = { Wound = "heavy-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },

    --==============================
    -- SHARP: small / edged
    --==============================
    [`WEAPON_KNIFE`] = { Wound = "mid-sharp", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_ANIMAL`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_COUGAR`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_BOTTLE`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_DAGGER`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SWITCHBLADE`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- SHARP: heavy / chopping
    --==============================
    [`WEAPON_BATTLEAXE`] = { Wound = "mid-sharp", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_HATCHET`] = { Wound = "mid-sharp", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MACHETE`] = { Wound = "mid-sharp", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`VEHICLE_WEAPON_ROTORS`] = { Wound = "mid-sharp", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- EXPLOSIVES: small
    --==============================
    [`WEAPON_GRENADELAUNCHER`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_GRENADE`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_STICKYBOMB`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_FIREWORK`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`FIREWORK`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_PROXMINE`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_COMPACTLAUNCHER`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_PIPEBOMB`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`GRENADE`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`GRENADELAUNCHER`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`STICKYBOMB`] = { Wound = "small-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- EXPLOSIVES: large / anti-vehicle
    --==============================
    [`WEAPON_RPG`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_PASSENGER_ROCKET`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_AIRSTRIKE_ROCKET`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_STINGER`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_VEHICLE_ROCKET`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_EXPLOSION`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_HOMINGLAUNCHER`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_RAILGUN`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_AIR_DEFENCE_GUN`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`VEHICLE_WEAPON_TANK`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`VEHICLE_WEAPON_SPACE_ROCKET`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`VEHICLE_WEAPON_PLANE_ROCKET`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`VEHICLE_WEAPON_PLAYER_HUNTER`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`ROCKET`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`TANKSHELL`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`HI_OCTANE`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`CAR`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`PLANE`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`PETROL_PUMP`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`BIKE`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`BOAT`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`SHIP_DESTROY`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`TRUCK`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`TRAIN`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`BARREL`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`PROPANE`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`BLIMP`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`TANKER`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`PLANE_ROCKET`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`GAS_TANK`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`GAS_CANISTER`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`PROXMINE`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`VALKYRIE_CANNON`] = { Wound = "large-explosive", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    --==============================
    -- FIRE / HEAT (tick-based; throttled)
    --==============================
    [`WEAPON_MOLOTOV`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`WEAPON_FLARE`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`WEAPON_FLAREGUN`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`MOLOTOV`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`FLARE`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`DIR_STEAM`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },

    [`WEAPON_FIRE`] = { Wound = "mid-sharp", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`DIR_FLAME`] = { Wound = "mid-sharp", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },
    [`DIR_FLAME_EXPLODE`] = { Wound = "mid-sharp", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 500 },

    --==============================
    -- GAS / SMOKE (tick-based; throttled)
    --==============================
    [`WEAPON_GRENADELAUNCHER_SMOKE`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`WEAPON_SMOKEGRENADE`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`WEAPON_BZGAS`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`DIR_GAS_CANISTER`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`SMOKEGRENADELAUNCHER`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`SMOKEGRENADE`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },
    [`BZGAS`] = { Wound = "minor-blunt", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 750 },

    --==============================
    -- OTHER HAZARDS
    --==============================
    [`WEAPON_BARBED_WIRE`] = { Wound = "minor-sharp", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false } },

    --==============================
    -- ELECTRICAL (tick-based; throttled)
    --==============================
    [`WEAPON_STUNGUN`] = { Wound = "electrical", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 1000 },
    [`WEAPON_ELECTRIC_FENCE`] = { Wound = "electrical", Flags = { HasImpact = true, CanPenetrate = false, IsDeepPen = false }, timeBetweenDamages = 1000 },

    --==============================
    -- HANDGUNS / SMGs: 9x19mm class
    --==============================
    [`WEAPON_PISTOL`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_PISTOL_MK2`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_COMBATPISTOL`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_APPISTOL`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_COMBATPDW`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SNSPISTOL`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SNSPISTOL_MK2`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MACHINEPISTOL`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MICROSMG`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SMG`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SMG_MK2`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_VINTAGEPISTOL`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_CERAMICPISTOL`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MINISMG`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_ASSAULTSMG`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    -- Community/custom 9mm-class
    [`WEAPON_GLOCK19`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_GLOCK19GEN4`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_2011`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_FN509`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_P226`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MP5SDFM`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MINIUZI`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_P320a`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- HANDGUNS: .45 ACP class
    --==============================
    [`WEAPON_HEAVYPISTOL`] = { Wound = "45c-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MARKSMANPISTOL`] = { Wound = "45c-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_GUSENBERG`] = { Wound = "45c-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_NAVYREVOLVER`] = { Wound = "45c-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_DOUBLEACTION`] = { Wound = "45c-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_REVOLVER`] = { Wound = "45c-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_REVOLVER_MK2`] = { Wound = "45c-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_P320b`] = { Wound = "45c-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- HANDGUNS: 10mm Auto (NEW GROUP)
    --==============================
    [`WEAPON_GLOCK20`] = { -- Glock 20 uses 10mm Auto
        Wound = "10MM-GSW",
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },

    --==============================
    -- PDW / PISTOL: 5.7x28mm (FN Five-seveN)
    --==============================
    [`WEAPON_FIVESEVEN`] = { Wound = "57-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    --==============================
    -- SHOTGUNS: 12 gauge buckshot (pellet model)
    --==============================
    [`WEAPON_PUMPSHOTGUN`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_PUMPSHOTGUN_MK2`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_BULLPUPSHOTGUN`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_SAWNOFFSHOTGUN`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_DBSHOTGUN`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_COMBATSHOTGUN`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_ASSAULTSHOTGUN`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_AUTOSHOTGUN`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_HEAVYSHOTGUN`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_MUSKET`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } }, -- gameplay choice

    -- Custom 12g
    [`WEAPON_M870`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    --==============================
    -- RIFLES: 5.56x45mm / similar intermediate
    --==============================
    [`WEAPON_CARBINERIFLE`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_CARBINERIFLE_MK2`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_SPECIALCARBINE`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_SPECIALCARBINE_MK2`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_ADVANCEDRIFLE`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_TACTICALRIFLE`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MILITARYRIFLE`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_BULLPUPRIFLE_MK2`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_PRECISIONRIFLE`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Custom 5.56 rifles
    [`WEAPON_M6IC`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM1_M16A4`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_M4`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_M4A1FM`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd11_b`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd11_od`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd11_c`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd14_b`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd14_od`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd14_c`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd16_b`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd16_od`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`weapon_dd16_c`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM1_HK416`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM2_HK416`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM1_M4A1SMR`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM2_M4A1SMR`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    --==============================
    -- RIFLES / LMGs: 7.62x39 / 7.62x51 class
    --==============================
    [`WEAPON_ASSAULTRIFLE`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_ASSAULTRIFLE_MK2`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_COMPACTRIFLE`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_HEAVYRIFLE`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_BULLPUPRIFLE`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MARKSMANRIFLE`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MARKSMANRIFLE_MK2`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MINIGUN`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MG`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_COMBATMG`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_COMBATMG_MK2`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Vehicle/hidden mounted gun hashes modeled as 7.62
    [-1001503935] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Ardent
    [-335937730] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Aqua
    [-358074893] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Comet Safari
    [926602556] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- JB700
    [-2074769625] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Mule Custom
    [-1508194956] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Nightshark
    [-1117887894] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Revolter
    [-348002226] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Savestra
    [-939722436] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Speedo Custom
    [-2019545594] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Viseris
    [-354229862] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- STX/Champ/Deity/…
    [`WEAPON_SNIPERRIFLE`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Custom 7.62 rifles
    [`WEAPON_AKM`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_SR25`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_M110`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MDR2`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    --==============================
    -- .50 CALIBER SEPARATION
    --==============================
    -- PISTOL .50 (.50 AE)
    [`WEAPON_PISTOL50`] = {
        Wound = "50AE-GSW",
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },

    -- HEAVY SNIPER (.50 BMG / AMR class)
    [`WEAPON_HEAVYSNIPER`] = {
        Wound = "50BMG-GSW",
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },
    [`WEAPON_HEAVYSNIPER_MK2`] = {
        Wound = "50BMG-GSW",
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },
    [`WEAPON_REMOTESNIPER`] = {
        Wound = "50BMG-GSW",
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },

    --==============================
    -- Misc / Remaining customs
    --==============================
    [`WEAPON_VICTUSXMR`] = { -- often depicted as a .50 cal sniper
        Wound = "50BMG-GSW",
        Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true }
    },

    -- MDR (5.56 variant)
    [`WEAPON_MDR`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
	
	-- SIG Spear LT (LE/civilian 5.56 most common; also 300 BLK exists, but we’ll standardize to 5.56 here)
    [`WEAPON_FM1_SPEARLT`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM2_SPEARLT`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM3_SPEARLT`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM4_SPEARLT`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM5_SPEARLT`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM6_SPEARLT`] = { Wound = "556-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- SIG MCX Spear (.277 Fury / 6.8x51 for LE/mil; distinct terminal class)
    [`WEAPON_MCXSPEAR`] = { Wound = "277FURY-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Remington 700 (LE/civ most common .308 Win / 7.62 NATO)
    [`WEAPON_FM1_REMINGTON700`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM2_REMINGTON700`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM3_REMINGTON700`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_FM4_REMINGTON700`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Mossberg 590 / Benelli M4 Super 90 (12g)
    [`WEAPON_590`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_2S`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    -- Kriss Vector / UMP45 (.45 ACP class)
    [`WEAPON_KVR`] = { Wound = "45c-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_AGC`] = { Wound = "45c-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    -- Barrett MRAD (common LE/mil in .338 LM; separate class from 7.62/.50)
    [`WEAPON_TACTICALSNIPER`] = { Wound = "338LM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- MRAD (Black)
    [`WEAPON_TACTICALSNIPER_FDE`] = { Wound = "338LM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- MRAD (FDE)
    [`WEAPON_TACTICALSNIPER_TANODIZED`] = { Wound = "338LM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- MRAD (TAN)

    -- Dan Wesson 715 (.357 Magnum class)
    [`WEAPON_MREVOLVER`] = { Wound = "357MAG-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Silver
    [`WEAPON_MREVOLVER2`] = { Wound = "357MAG-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } }, -- Black

    -- SIG MCX Virtus (realistic LE SBRs often 300 BLK; distinguish from 5.56 rifles)
    [`WEAPON_VIRTUS_1`] = { Wound = "300BLK-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_VIRTUS_2`] = { Wound = "300BLK-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_VIRTUS_3`] = { Wound = "300BLK-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_VIRTUS_4`] = { Wound = "300BLK-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- Remington 700 PSR (commonly .300 Win Mag in LE; distinct from .338 LM and 7.62)
    [`WEAPON_PMR`] = { Wound = "300WM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },

    -- AA-12 (12g), incl. short-barrel variant
    [`WEAPON_BK12`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },
    [`WEAPON_BK12_SHORTY`] = { Wound = "12g-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },

    -- Glock 17 & auto-switch (9mm)
    [`WEAPON_X17M`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } },  -- Glock 17
    [`WEAPON_X17MS`] = { Wound = "9MM-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = false } }, -- G17 with auto sear

    -- CMMG Mutant (7.62x39)
    [`WEAPON_MUTANT_LONG`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
    [`WEAPON_MUTANT_SHORT`] = { Wound = "762-GSW", Flags = { HasImpact = true, CanPenetrate = true, IsDeepPen = true } },
}
