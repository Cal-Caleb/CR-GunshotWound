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