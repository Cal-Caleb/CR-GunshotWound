Config = {
    -- Framework Settings
    Framework = {
        on = true,
        resource_name = "qb-core",
        core_export = "GetCoreObject"
    },

    -- Blood Trail Settings
    BloodTrails = {
        on = true,
        removal_time = 1800000.0
    },

    -- Effect Settings
    Effects = {
        Blackout = {
            RequiresHeadHit = true,
            ShouldDisableControls = true,
            ShouldHaveAuditoryEffects = true,

            ScreenOverlay = {
                RGBA = {0, 0, 0, 255}
            }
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