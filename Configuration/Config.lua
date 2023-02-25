Config = {
    -- Framework Settings
    Framework = {
        on = true,
        resource_name = "qb-core",
        core_export = "GetCoreObject"
    },

    -- System Settings
    System = {
        DebugMode = true,
        MakeInjuredPedsPersistent = true,
        MinimumPedInteractionDistance = 2.0,

        Performance = {
            UseAdvancedBloodTrails = false,
        }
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
        },

        Concussion = {
            RequiresHeadHit = true,
        },

        Bleedout = {
            DefaultBloodLevels = 6700.0,
            DarkenAsBloodLevelsFall = true,

            BloodLossEffects = {
                [1] = 0.8,                                              -- What Percentage of Blood does a Entity have to loose for Minimal Woozy Effects. 0.0 is 100%, 1.0 is 0%
                [2] = 0.6,                                              -- What Percentage of Blood does a Entity have to loose for Moderate Woozy/Slight Darken Effects. 0.0 is 100%, 1.0 is 0%
                [3] = 0.5,                                              -- What Percentage of Blood does a Entity have to loose for Moderate Woozy/Heavy Darken Effects. 0.0 is 100%, 1.0 is 0%
                [4] = 0.4,                                              -- What Percentage of Blood does a Entity have to loose for Blackout Effects. 0.0 is 100%, 1.0 is 0%
                [5] = 0.33,                                             -- What Percentage of Blood does a Entity have to loose to die. 0.0 is 100%, 1.0 is 0%
            },

            BloodLossEffectsSettings = {
                [1] = {
                    WalkstyleAnimation      = 'move_m@injured',         -- Walkstyle Animation for Blood Loss Effect Severity 1. (Lowest)
                    ScreenShakeIntensity    = 0.1,                      -- Screenshake Intensity for Blood Loss Effect Severity 1.
                    ShouldRagdoll           = true,                     -- Ragdoll Toggle for this Severity.
                    RagdollOdds             = 6000,                     -- 1 in X Ragdoll Odds.
                    RagdollTiming           = {0, 500},                 -- Min & Max Values for Ragdoll Time, in miliseconds.
                    --ShouldDarkenScreen      = true                      -- If the screen should begin darkening with blood loss at this level. << NOTE: At Level 1, this will not take place.
                },
                [2] = {
                    WalkstyleAnimation      = 'move_m@injured',         -- Walkstyle Animation for Blood Loss Effect Severity 2. (Lowest)
                    ScreenShakeIntensity    = 0.3,                      -- Screenshake Intensity for Blood Loss Effect Severity 2.
                    ShouldRagdoll           = true,                     -- Ragdoll Toggle for this Severity.
                    RagdollOdds             = 5000,                     -- 1 in X Ragdoll Odds.
                    RagdollTiming           = {0, 500},                 -- Min & Max Values for Ragdoll Time, in miliseconds.
                    --ShouldDarkenScreen      = true                      -- If the screen should begin darkening with blood loss at this level.
                },
                [3] = {
                    WalkstyleAnimation      = 'move_m@injured',         -- Walkstyle Animation for Blood Loss Effect Severity 3. (Lowest)
                    ScreenShakeIntensity    = 0.6,                      -- Screenshake Intensity for Blood Loss Effect Severity 3.
                    ShouldRagdoll           = true,                     -- Ragdoll Toggle for this Severity.
                    RagdollOdds             = 4000,                     -- 1 in X Ragdoll Odds.
                    RagdollTiming           = {0, 500},                 -- Min & Max Values for Ragdoll Time, in miliseconds.
                    --ShouldDarkenScreen      = true                      -- If the screen should begin darkening with blood loss at this level.
                },
                [4] = {
                    WalkstyleAnimation      = 'move_m@injured',         -- Walkstyle Animation for Blood Loss Effect Severity 4. (Lowest)
                    ScreenShakeIntensity    = 0.9,                      -- Screenshake Intensity for Blood Loss Effect Severity 4.
                    ShouldRagdoll           = true,                     -- Ragdoll Toggle for this Severity.
                    RagdollOdds             = 2500,                     -- 1 in X Ragdoll Odds.
                    RagdollTiming           = {0, 500},                 -- Min & Max Values for Ragdoll Time, in miliseconds.
                    --ShouldDarkenScreen      = true                      -- If the screen should begin darkening with blood loss at this level.
                },
                [5] = {
                    WalkstyleAnimation      = 'move_m@injured',         -- Walkstyle Animation for Blood Loss Effect Severity 5. (Lowest)
                    ScreenShakeIntensity    = 1.0,                      -- Screenshake Intensity for Blood Loss Effect Severity 5.
                    ShouldRagdoll           = false,                    -- Ragdoll Toggle for this Severity.
                    RagdollOdds             = 1000,                     -- 1 in X Ragdoll Odds.
                    RagdollTiming           = {0, 500},                 -- Min & Max Values for Ragdoll Time, in miliseconds.
                    --ShouldDarkenScreen      = true                      -- If the screen should begin darkening with blood loss at this level.
                }
            },

            EntityFrequency = 5,                                        -- Delay between Bleedout Effect Entities. Lower means more Accurate, but more client cpu usage.
            WoundFrequency = 5,                                         -- Delay between Bleedout Effect Wounds. Lower means more Accurate, but more client cpu usage.

            ParticleFx = {
                Dict = "core",                                          -- Particle Fx Dictionary for Bleeding Fx
                Ptfx = "ped_blood_drips"                                -- Particle Fx Name for Bleeding Fx
            }
        },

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