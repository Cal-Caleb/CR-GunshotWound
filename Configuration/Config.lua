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
        Blackout = {
            RequiresHeadHit = true,
            ShouldDisableControls = true,
            ShouldHaveAuditoryEffects = true,

            ScreenOverlay = {
                RGBA = { 0, 0, 0, 255 }
            }
        },

        Concussion = {
            RequiresHeadHit = true,
        },

        Bleedout = {
            DefaultBloodLevels = 5000,      -- Starting blood level (arbitrary units)
            EntityFrequency = 50,           -- Wait time (ms) per entity in the main loop
            WoundFrequency = 10,            -- Wait time (ms) per wound for an entity
            DarkenAsBloodLevelsFall = true, -- Enable screen darkening for the player
            MuffleAudio = true,             -- Enable audio muffling for the player
            ApplyVisualEffects = false,     -- Enable Animpostfx/Timecycle effects for the player
            ApplyMovementPenalty = true,    -- Enable movement speed reduction for the player

            -- Blood Loss Thresholds (Percentages of DefaultBloodLevels)
            -- Effects trigger when blood level drops BELOW this percentage
            BloodLossThresholds = {
                [1] = 0.90, -- 90% (Minor effects start)
                [2] = 0.70, -- 70%
                [3] = 0.50, -- 50%
                [4] = 0.30, -- 30% (Severe effects / Near blackout)
                [5] = 0.10, -- 10% (Fatal threshold)
            },

            -- Settings corresponding to the thresholds above
            BloodLossEffectsSettings = {
                [1] = {                                                                                                        -- Minor Effects (e.g., below 90%)
                    Walkstyle = "move_injured_generic",                                                                        -- Optional: Injured walk style
                    ShakeCam = { Name = "DRUNK_SHAKE", Intensity = 0.1 },                                                      -- Camera shake
                    VisualEffect = { Name = "RaceTurbo", Duration = 1000, Looped = false },                                    -- Subtle visual effect
                    Timecycle = { Name = "CAMERA_BW", Intensity = 0.1, FadeTime = 2000 },                                      -- Slight desaturation
                    AudioEffect = { Mode = 0, FadeTime = 2000 },                                                               -- Reset audio effect (or subtle muffle)
                    MovementPenalty = 0.95,                                                                                    -- Slightly slower move rate
                    Ragdoll = { Should = false },                                                                              -- Don't ragdoll at this stage
                    Stumble = { Should = true, Chance = 10, Anim = { "move_injured_generic", "generic_injured_fall_front" } }, -- Chance to play stumble anim
                    ScreenDarkenAlpha = 50,                                                                                    -- Screen overlay alpha (0-255)
                    Sound = { Play = false }                                                                                   -- Placeholder for heartbeat/cough sounds
                },
                [2] = {                                                                                                        -- Moderate Effects (e.g., below 70%)
                    Walkstyle = "move_injured_heavy",
                    ShakeCam = { Name = "DRUNK_SHAKE", Intensity = 0.3 },
                    VisualEffect = { Name = "FocusOut", Duration = 2000, Looped = false },   -- Blur edges
                    Timecycle = { Name = "CAMERA_BW", Intensity = 0.3, FadeTime = 2000 },    -- More desaturation
                    AudioEffect = { Mode = 2, FadeTime = 2000 },                             -- Muffled audio (e.g., SPECIAL_EFFECT_MASHED_UP)
                    MovementPenalty = 0.85,
                    Ragdoll = { Should = true, Chance = 15, MinTime = 500, MaxTime = 1500 }, -- Low chance to ragdoll briefly
                    Stumble = { Should = true, Chance = 5, Anim = { "move_injured_generic", "generic_injured_fall_front" } },
                    ScreenDarkenAlpha = 100,
                    Sound = { Play = false, Name = "Heartbeat_Slow", Interval = 1500 } -- Example
                },
                [3] = {                                                                -- Significant Effects (e.g., below 50%)
                    Walkstyle = "move_injured_heavy",
                    ShakeCam = { Name = "ROAD_VIBRATION_SHAKE", Intensity = 0.5 },
                    VisualEffect = { Name = "Damage", Duration = 0, Looped = true },      -- Persistent damage effect overlay
                    Timecycle = { Name = "CAMERA_BW", Intensity = 0.6, FadeTime = 1500 }, -- Heavy desaturation
                    AudioEffect = { Mode = 2, FadeTime = 1500 },
                    MovementPenalty = 0.70,
                    Ragdoll = { Should = true, Chance = 8, MinTime = 1000, MaxTime = 3000 }, -- Higher chance to ragdoll longer
                    Stumble = { Should = true, Chance = 3, Anim = { "move_injured_generic", "generic_injured_fall_back" } },
                    ScreenDarkenAlpha = 180,
                    Sound = { Play = false, Name = "Heartbeat_Fast", Interval = 800 }             -- Example
                },
                [4] = {                                                                           -- Severe Effects / Blackout (e.g., below 30%)
                    Walkstyle = "move_injured_heavy",                                             -- May not be visible if ragdolled/down
                    ShakeCam = { Name = "VIBRATION_SHAKE", Intensity = 0.8 },
                    VisualEffect = { Name = "ExplosionScreenBlur", Duration = 0, Looped = true }, -- Heavy blur
                    Timecycle = { Name = "CAMERA_BW", Intensity = 0.9, FadeTime = 1000 },         -- Almost B&W
                    AudioEffect = { Mode = 2, FadeTime = 1000 },
                    MovementPenalty = 0.50,                                                       -- Very slow if still controllable
                    Ragdoll = { Should = true, Chance = 2, MinTime = 5000, MaxTime = 10000 },     -- High chance of long ragdoll (blackout)
                    Stumble = { Should = false },                                                 -- Ragdoll likely takes precedence
                    ScreenDarkenAlpha = 230,
                    Sound = { Play = false, Name = "Tinnitus_High", Interval = 0 }                -- Example ringing
                },
                [5] = {                                                                           -- Fatal (e.g., below 10%)
                    -- Settings here are less critical as the ped will be killed,
                    -- but can define the final moments.
                    Walkstyle = nil,
                    ShakeCam = { Name = "DEATH_FAIL_IN_EFFECT_SHAKE", Intensity = 1.0 },
                    VisualEffect = { Name = "DeathFailOut", Duration = 2000, Looped = false }, -- Fade to black effect
                    Timecycle = { Name = "DeathFailNeutralIn", Intensity = 1.0, FadeTime = 500 },
                    AudioEffect = { Mode = 2, FadeTime = 500 },
                    MovementPenalty = 0.1,
                    Ragdoll = { Should = true, Chance = 1, MinTime = 1000, MaxTime = 1000 }, -- Final collapse
                    Stumble = { Should = false },
                    ScreenDarkenAlpha = 255,
                    Sound = { Play = false }
                }
            }
        },

        Shock = {
            AuditoryEffects = true, -- Enable Auditory Effects?
            DisableControls = true, -- Disable Player Controls?
        },

        TBI = {
            RequiresHeadHit = true,
            S1Delay = 1000,  -- Execution Delay for Stage 1
            S2Delay = 10000, -- Execution Delay for Stage 2
            S3Delay = 10000, -- Execution Delay for Stage 3
        },

        TunnelVision = {
            TimeMultiplier = 2000,                -- Time Multiplier, Default = 2000, Lower = Less Time, Higher = More Time.
            AlphaChange = 20,                     -- Alpha to add upon call, Higher Values = Quicker Darken.
            BlackoutDisableControls = true,       -- Disable Controls if the player blacks out from this effect.
            BlackoutEnableAuditoryEffects = true, -- Enable Audio Effects if the player blacks out from this effect.
        },

        Respiratory = {
            SprintAggravation = 0.02,                              -- extra escalation ticks while sprinting
            Timecycle = { Name = "MP_job_load", Intensity = 0.35 } -- subtle dyspnea vibe for local player
        },

        CardiacArrest = {
            TimeToDeathMS = 45000, -- CPR/AED window
            BlackoutPlayer = true,
            DisableControls = true,
            AuditoryMode = 2, -- muffle while down
            PlayTone = false
        },

        Pain = {
            TickMS = 1000,
            DecayPerTick = 1,
            PlayerShake = true,
            TCThreshold = 65,
            Timecycle = { Name = "hud_def_blur_switch", Intensity = 0.20 }
        },

        Tinnitus = {
            UseAudioMode = 1, -- light muffle
            ExplosionChanceBoost = 0.4,
            AudioDropouts = true,
            PlayRing = true
        },
        
        Hypothermia = {
            BaseMinutes = 10,
            DefaultAmbientF = 50,
            ArrestPerTick = 0.002,
            Timecycle = { Name = "hud_def_blur", Intensity = 0.25 }
        },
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
