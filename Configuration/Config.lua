Config = {
    -- Framework Settings
    Framework = {
        on = false,
        resource_name = "qb-core",
        core_export = "GetCoreObject"
    },

    -- System Settings
    System = {
        DebugMode = false,
        MakeInjuredPedsPersistent = false,
        MinimumPedInteractionDistance = 2.0
    },

    -- Blood Trail Settings
    BloodTrails = {
        on = true,
        removal_time = 1800000.0
    },

    -- Effect Settings
    Effects = {
        Shock = {
            AuditoryEffects = true,                                     -- Enable Auditory Effects?
            DisableControls = true,                                     -- Disable Player Controls?
        },

        TBI = {
            RequiresHeadHit = true,
            S1Delay = 1000,                                             -- Execution Delay for Stage 1
            S2Delay = 10000,                                            -- Execution Delay for Stage 2
            S3Delay = 10000,                                            -- Execution Delay for Stage 3
        },

        TunnelVision = {
            TimeMultiplier = 2000,                                      -- Time Multiplier, Default = 2000, Lower = Less Time, Higher = More Time.
            AlphaChange = 20,                                           -- Alpha to add upon call, Higher Values = Quicker Darken.
            BlackoutDisableControls = true,                             -- Disable Controls if the player blacks out from this effect.
            BlackoutEnableAuditoryEffects = true,                       -- Enable Audio Effects if the player blacks out from this effect.
        }
    },

    -- Misc Settings
    Misc = {
        DisableDefaultWeaponDamage = true,
        DisableHealthRegen = true,
    },

    -- Analytics Settings
    Analytics = {
        on = true,
        time_between_requests = 10
    },

    -- Localization Settings
    Localization = {
        active = "English"
    }
}