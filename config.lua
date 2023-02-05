Config = {
    Debug = true,                                                       -- If True, it will enable the saving of Debug Jsons.
    Framework = false,                                                  -- Enable QBCore/Framework Support.
    Analytics = {
        Enabled = true,                                                 -- Enable Analytics. This will send anonymous data to CR/GSW Servers. Your public server ip will be sent to CR/GSW Servers.
        TimeBetweenRequests = 10000,                                    -- Time between requests to GSW servers. Minimum of 1000. Times in Miliseconds.
    },
    Effects = {
        Blackout = {
            BlackoutTimeMultiplier = 1000,                              -- 1000 Default, Lower = Less Time, Higher = More Time.
            AuditoryEffects = true,                                     -- Enable Auditory Effects?
            DisableControls = true,                                     -- Disable Player Controls?
        },
        Bleedout = {
            StartingBloodAmount = 6700,                                 -- Amount of Blood a Entity Spawns with. Useful to think of it in mls.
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
                    RagdollTiming           = {0, 500}                  -- Min & Max Values for Ragdoll Time, in miliseconds.
                },
                [2] = {
                    WalkstyleAnimation      = 'move_m@injured',         -- Walkstyle Animation for Blood Loss Effect Severity 2. (Lowest)
                    ScreenShakeIntensity    = 0.3,                      -- Screenshake Intensity for Blood Loss Effect Severity 2.
                    ShouldRagdoll           = true,                     -- Ragdoll Toggle for this Severity.
                    RagdollOdds             = 5000,                     -- 1 in X Ragdoll Odds.
                    RagdollTiming           = {0, 500}                  -- Min & Max Values for Ragdoll Time, in miliseconds.
                },
                [3] = {
                    WalkstyleAnimation      = 'move_m@injured',         -- Walkstyle Animation for Blood Loss Effect Severity 3. (Lowest)
                    ScreenShakeIntensity    = 0.6,                      -- Screenshake Intensity for Blood Loss Effect Severity 3.
                    ShouldRagdoll           = true,                     -- Ragdoll Toggle for this Severity.
                    RagdollOdds             = 4000,                     -- 1 in X Ragdoll Odds.
                    RagdollTiming           = {0, 500}                  -- Min & Max Values for Ragdoll Time, in miliseconds.
                },
                [4] = {
                    WalkstyleAnimation      = 'move_m@injured',         -- Walkstyle Animation for Blood Loss Effect Severity 4. (Lowest)
                    ScreenShakeIntensity    = 0.9,                      -- Screenshake Intensity for Blood Loss Effect Severity 4.
                    ShouldRagdoll           = true,                     -- Ragdoll Toggle for this Severity.
                    RagdollOdds             = 2500,                     -- 1 in X Ragdoll Odds.
                    RagdollTiming           = {0, 500}                  -- Min & Max Values for Ragdoll Time, in miliseconds.
                },
                [5] = {
                    WalkstyleAnimation      = 'move_m@injured',         -- Walkstyle Animation for Blood Loss Effect Severity 5. (Lowest)
                    ScreenShakeIntensity    = 1.0,                      -- Screenshake Intensity for Blood Loss Effect Severity 5.
                    ShouldRagdoll           = false,                    -- Ragdoll Toggle for this Severity.
                    RagdollOdds             = 1000,                     -- 1 in X Ragdoll Odds.
                    RagdollTiming           = {0, 500}                  -- Min & Max Values for Ragdoll Time, in miliseconds.
                }
            },
            EntityFrequency = 5,                                        -- Delay between Bleedout Effect Entities. Lower means more Accurate, but more client cpu usage.
            WoundFrequency = 5,                                         -- Delay between Bleedout Effect Wounds. Lower means more Accurate, but more client cpu usage.
            ParticleFx = {
                Dict = "core",                                          -- Particle Fx Dictionary for Bleeding Fx
                Ptfx = "ped_blood_drips"                                -- Particle Fx Name for Bleeding Fx
            }
        },
        Concussion = {
            RThreadDelay = 1000,                                        -- Delay for the Ragdoll Iteration Thread. Lower Values = More Calls to Ragdoll to ensure.
        },
        Paralyzation = {
            RThreadDelay = 100,                                         -- Delay for the Ragdoll Iteration Thread. Lower Values = More Calls to Ragdoll to ensure.
        },
        Shock = {
            AuditoryEffects = true,                                     -- Enable Auditory Effects?
            DisableControls = true,                                     -- Disable Player Controls?
        },
        TBI = {
            S1Delay = 1000,                                             -- Execution Delay for Stage 1
            S2Delay = 10000,                                            -- Execution Delay for Stage 2
            S3Delay = 10000,                                            -- Execution Delay for Stage 3
        },
        TunnelVision = {
            TimeMultiplier = 2000,                                      -- Time Multiplier, Default = 2000, Lower = Less Time, Higher = More Time.
            AlphaChange = 15,                                           -- Alpha to add upon call, Higher Values = Quicker Darken.
            BlackoutDisableControls = true,                             -- Disable Controls if the player blacks out from this effect.
            BlackoutEnableAuditoryEffects = true,                       -- Enable Audio Effects if the player blacks out from this effect.
        },
    },
    Systems = {
        Main = {
            BlackoutRequiresHeadHit = true,                             -- If true, to trigger a blackout the hit must be to the head.
            ConcussionRequiresHeadHit = true,                           -- If true, to trigger a concussion the hit must be the head.
            MakeInjuredPedsPersistent = true,                           -- Makes injured peds persistent no matter the damage.
        },
        BloodTrail = {
            RemovalTime = 1800000.0,                                    -- Time it takes for the trail to decay.
        },
        Utils = {
            DDWeaponDamage = true,                                      -- Disable Default Weapon Damage for every damage in Sorting.lua (Datasets)
            DHealthRegen = true,                                        -- Disable Health Regen
        },
        MFunct = {
            NDPMinDist = 2,                                             -- Minimum Distance Required for a Return Ped on GetNearestDeadPed() (Death/Revival Dependency)
            NPMinDist = 2,                                              -- Minimum Distance Required for a Return Ped on GetNearestPed() (Medical Dependency)
        },
        Medical = {
            Enable = true,                                              -- Enable Medical System
            ExamineStopEndMessages = false, --< QBCORE SPECIFIC         -- Enable Medical Examination Stop & End Messages. If you have default qb notifications, this may look odd.
        },
        DeathSys = {
            Enabled = true,                                             -- Enable the Death System // IMPORTANT This requires a server restart in certain situations. By Default, GSW Disables Autorespawning.
                                                                            --If you do not have another death system, or your other want wants autorespawning on and doesn't set it itself, you will have to restart the server.
            PlayersCanReviveThemselves = true,                          -- Toggle for If Players can Revive Themselves.
            BaseSeverity = 0.0,                                         -- Base Severity for Survivability Calculations. (Higher = Lower Odds of Survival)
            BaseSurvivability = 100,                                    -- Base Survivability for Calculations. (Higher = Higher Odds of Survival)
            HeadshotAdditor = 9999999.0,                                -- Severity Additor for a Firearm Headshot.
            AuditoryEffects = true,                                     -- Enable Auditory Effects?
            ODRespawnCoords = vector3(247.6453, -1361.458, 30.55175),   -- Respawn Coords for the Deceased. (Coroners Office by Default)
            ARHeightAdditor = 1.0,                                      -- Height Additor for Alive Revival.
            RTimeout = 10000,                                           -- Revival Timeout (In MS)
            RTime = 5000,                                               -- Time it Takes for the Revive to Finalize (e.i. animation length) (In MS)
            DeathRGBA = vector4(255, 255, 255, 255),                    -- RGBA for the death effect.
            ResetPlayerOnSuccessfulRevive = false,                      -- Do we clear all effects upon a successful revive?
            DisableControls = true,                                     -- Disables Player Controls when Dead.
            StillAllowMainMenu = true,                                  -- Still Allows Player to access the main menu if Disable Controls is active.
            RevivalDistance = 2.0,                                      -- How close the player must be after pressing E (revival keymap) to trigger revival animations and functions.
            SurvivalOddsAccuracyRounds = 25, --< QBCORE SPECIFIC        -- How many rounds for Survival Odds Accuracy, Higher is more accurate, but more performance expensive.

            -- IMPORTANT !! --
            -- If you set this to true, character deletion is non-reverseable, unless you backup your SQL Database often.
            DeleteCharacterOnDeath = true, --< QBCORE SPECIFIC          -- Do we delete the character upon death?
        },
        DetHand = {
            WeaponIndexerGroup = {
                [0] = {
                    WoundSeverityMultiplier = 0.5,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Small Bruise',                              -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = false,                            -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [1] = {
                    WoundSeverityMultiplier = 0.55,                     -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Medium Bruise',                             -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = false,                            -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [2] = {
                    WoundSeverityMultiplier = 0.6,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Large Bruise',                              -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = false,                            -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [3] = {
                    WoundSeverityMultiplier = 0.7,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Small Laceration',                          -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = false,                            -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [4] = {
                    WoundSeverityMultiplier = 0.8,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Large Laceration',                          -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = true,                             -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [5] = {
                    WoundSeverityMultiplier = 1.0,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Small GSW',                                 -- PTRW = Plain Text Wound
                    ShouldHaveImpact = true,                            -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = true,                             -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [6] = {
                    WoundSeverityMultiplier = 1.25,                     -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Medium GSW',                                -- PTRW = Plain Text Wound
                    ShouldHaveImpact = true,                            -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = true,                             -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [7] = {
                    WoundSeverityMultiplier = 2.0,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Large GSW',                                 -- PTRW = Plain Text Wound
                    ShouldHaveImpact = true,                            -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = true,                             -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [8] = {
                    WoundSeverityMultiplier = 1.15,                     -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Shotgun GSW',                               -- PTRW = Plain Text Wound
                    ShouldHaveImpact = true,                            -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = true,                             -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [9] = {
                    WoundSeverityMultiplier = 3.0,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Small Explosive Damage',                    -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = true,                             -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [10] = {
                    WoundSeverityMultiplier = 4.0,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Large Explosive Damage',                    -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = true,                             -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [11] = {
                    WoundSeverityMultiplier = 0.5,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Small Burns',                               -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = false,                            -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [12] = {
                    WoundSeverityMultiplier = 0.6,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Large Burns',                               -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = false,                            -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [13] = {
                    WoundSeverityMultiplier = 0.1,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Taser Cartrige Laceration',                 -- PTRW = Plain Text Wound
                    ShouldHaveImpact = true,                            -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = true,                             -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [14] = {
                    WoundSeverityMultiplier = 0.3,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Multiple Small Lacerations',                -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = false,                            -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
                [15] = {
                    WoundSeverityMultiplier = 0.5,                      -- Used for Death/Revival Odds Calculations, Higher Severity means lower odds of successful revival.
                    PTRW = 'Lung Damage',                               -- PTRW = Plain Text Wound
                    ShouldHaveImpact = false,                           -- Should this indexer group have a impact coord? Turn this on for firearms.
                    IsFatalHeadshot = false,                            -- Should a Headshot from this indexer group be fatal? Only used by Revival Odd Calculations.
                },
            },
            BoneIndexerGroup = {
                [0] = { -- Head
                    WoundSeverity = 900.0,                              -- Wound Severity Multiplier. Used by Revival Odds Calculations only. Higher Severity means lower odds of successful revival.
                    PTRW = 'Head',                                      -- PTRW = Plain Text Wound
                },
                [1] = { -- Neck
                    WoundSeverity = 9.5,                                -- Wound Severity Multiplier. Used by Revival Odds Calculations only. Higher Severity means lower odds of successful revival.
                    PTRW = 'Neck',                                      -- PTRW = Plain Text Wound
                },
                [2] = { -- Upper Chest
                    WoundSeverity = 10.0,                               -- Wound Severity Multiplier. Used by Revival Odds Calculations only. Higher Severity means lower odds of successful revival.
                    PTRW = 'Chest',                                     -- PTRW = Plain Text Wound
                },
                [3] = { -- Lower Chest
                    WoundSeverity = 5.0,                                -- Wound Severity Multiplier. Used by Revival Odds Calculations only. Higher Severity means lower odds of successful revival.
                    PTRW = 'Stomach',                                   -- PTRW = Plain Text Wound
                },
                [4] = { -- Upper Arms
                    WoundSeverity = 5.0,                                -- Wound Severity Multiplier. Used by Revival Odds Calculations only. Higher Severity means lower odds of successful revival.
                    PTRW = 'Upper Arm',                                 -- PTRW = Plain Text Wound
                },
                [5] = { -- Lower Arms
                    WoundSeverity = 2.5,                                -- Wound Severity Multiplier. Used by Revival Odds Calculations only. Higher Severity means lower odds of successful revival.
                    PTRW = 'Lower Arm',                                 -- PTRW = Plain Text Wound
                },
                [6] = { -- Hands
                    WoundSeverity = 2.0,                                -- Wound Severity Multiplier. Used by Revival Odds Calculations only. Higher Severity means lower odds of successful revival.
                    PTRW = 'Hand',                                      -- PTRW = Plain Text Wound
                },
                [7] = { -- Upper Legs
                    WoundSeverity = 5.0,                                -- Wound Severity Multiplier. Used by Revival Odds Calculations only. Higher Severity means lower odds of successful revival.
                    PTRW = 'Upper Leg',                                 -- PTRW = Plain Text Wound
                },
                [8] = { -- Lower Legs
                    WoundSeverity = 2.5,                                -- Wound Severity Multiplier. Used by Revival Odds Calculations only. Higher Severity means lower odds of successful revival.
                    PTRW = 'Lower Leg',                                 -- PTRW = Plain Text Wound
                },
                [9] = { -- Unkown/Other
                    WoundSeverity = 1.0,                                -- Wound Severity Multiplier. Used by Revival Odds Calculations only. Higher Severity means lower odds of successful revival.
                    PTRW = 'Unknown',                                   -- PTRW = Plain Text Wound
                },
            }
        },
        Hospitals = {
            Enable = true,                                              -- Enables Hospitals
            HACoords = vector3(152.96, -736.28, 242.15),                -- Coords to Teleport the Player Too upon Hospital Admission (by default FIB Interior), purpose is to hide the player away.
            GlobalWTMulti = 4.0,                                        -- Global Hospital Worktime Multiplier.

            -- QB CORE SECTION --
            BasePrice = 1000,                                           -- Base Price for a Hospital Admission, is Multiplied by Work Time / 1000.
            Email = {
                "San Andreas Medical Services",                         -- 1, Sender
                "Invoice for your Hospital Visit",                      -- 2, Subject
                "You have been charged ${MONEY} for your last Hospital Visit.", -- 3, Message
            },
            Insurance = {
                ["police"] = 0.0,                                       -- Job, and Insurance Coverage %, 0.0 for 100% off, 0.5 for 50% off, 1.0 for 0% off
            },
            InsuranceManagement = { -- Requires qb-management
                ["police"] = "police"                                   -- Job, and what management account to take from.
            },
            PayTo = "ambulance" -- Requires qb-management               -- What management account to give payment to. Nil to disable.
        },
        MedicalExamination = { --< ONLY USED BY QBCORE
            [0] = true,                                                 -- Allow /GSW_Examine to tell the user about this effect being active. (Blackout)
            [1] = true,                                                 -- Allow /GSW_Examine to tell the user about this effect being active. (Bleedout)
            [2] = true,                                                 -- Allow /GSW_Examine to tell the user about this effect being active. (Bone Fracture)
            [3] = true,                                                 -- Allow /GSW_Examine to tell the user about this effect being active. (Concussion)
            [4] = true,                                                 -- Allow /GSW_Examine to tell the user about this effect being active. (Paralyzation)
            [5] = true,                                                 -- Allow /GSW_Examine to tell the user about this effect being active. (Shock)
            [6] = true,                                                 -- Allow /GSW_Examine to tell the user about this effect being active. (TBI/Brain Injury)
        },
        Localization = {
            Active = "EN",
            ["EN"] = {
                [1] = "Attemping to Revive ",
                [2] = "Your Alive. ",
                [3] = "Your Dead. ",
                [4] = "Please walk up to the ped. ",
                [5] = "Revival Timed Out. ",
                [6] = "Attempting to Revive. ",
                [7] = "This person is alive. ",
                [8] = "This person is deceased. ",

                -- STANDALONE SECTION --
                [27] = "No Injuries Found.",
                [28] = "{WPTRW} x{COUNT}",

                -- QB CORE SECTION --
                [9] = "Applying {Item} to {You/Near}. ",
                [10] = "Used {Item}. ",
                [11] = "Unable to Use {Item}. ",
                [12] = "Start of Wounds. ",
                [13] = "{You/Them} have {Count}X {Wound} to the {BodyPart}. ",
                [14] = "End of Wounds. ",
                [15] = "{You/Them} have no wounds. ",
                [16] = "yourself.",
                [17] = "to the person nearest to you.", 
                [18] = "They",
                [19] = "You",
                [20] = "There is no one to heal.",
                [21] = "x {Weapon} to the {bone}",
                [22] = ", ",
                [23] = ", and ",
                [24] = "Blood Levels: {BloodLevels} MLs",
                [25] = "Active Smpytons: {Sym}",
                [26] = "Survival Chances: {Odds}%",
            }
        }
    }
}