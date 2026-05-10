---@diagnostic disable: err-nonstandard-symbol
--[[
    GSW | DamageGroups.lua (Realism-focused pass)
    -------------------------------------------------------------------
    Notes:
    - Effect structures are preserved. New effect keys are only added where useful.
    - Each wound group includes plain_text_medical so your UI/handler can compose
      strings like: "9mm Gunshot Wound to the Left Arm".
    - Times are "natural" (no treatment), and represent in-world gameplay durations.
    - Odds are integers where lower = more likely in your handler.
    - Zone indices (0..9): Head, Neck, Upper Chest, Lower Chest, Upper Arms,
      Lower Arms, Hands, Upper Legs, Lower Legs, Feet/Unknown (per your system).
]] --

Wounds = {
    --------------------------------------------------------------------
    -- ELECTRICAL
    --------------------------------------------------------------------
    ["electrical"] = {
        plain_text_medical = "Electrical Injury",
        number_of_wounds = 1,   -- V2 // This can be set to a table, of Min/Max {1, 5} for stuff like birdshot.
        penetrating_force = 5,  -- V2 // The keneit force of the damage, used to determine how deep it will travel into the body
        projectile_width = 1.0, -- V2 // Base Multiplier. Higher values means its more likely to hit a artery, organ, or bone.
        EffectSettings = {
            -- V2
            -- Effect Config, effects expect case sensitive indexes, if the index for that effect is not present in the damage config
            -- than the effect will not trigger for that damage. Usual for not having a bunch of effects unused by a certain damage needing to be defined.

            -- Base Damage, applied to players health, or if they're wearing armor and it protects against this hit, damage to the armors durability
            Damage = {
                Base = 4,     -- Base Amount of Damage
                Jitter = 1.5, -- +/- Random Variation in Damage
                BoneMultis = {
                    -- Indexed by Bone Group
                    [0] = 10.0 -- Damage Multiplier for that Bone Group
                    -- Any undefined bone group is default damage
                }
            },

            -- Fragmentation, if a damage fragments, than it can travel to other areas of the body and apply new unique hits.
            Fragmentation = {
                Chance = 0,          -- Base chance of a hit causing a fragment, 1 in X
                BoneHitBias = 0.0,   -- +/- to Chance if the hit includes a bone being struck
                OverPenBias = 0.0,   -- +/- to Chance if the hit overpentrates the body
                NumOfFrags = { 0, 0 }, -- Min/Max random variation to how many fragments to spawn
                DamageGroup = ""     -- Name of the Fragmentation Damage Group
            },

            -- Bleeding
            Bleeding = {
                Chance = 0,      -- Base chance of a hit causing bleeding, 1 in X
                Rate = 5,        -- Rate of bleeding, in MLs/Second
                BoneMultis = {}, -- Same as in Damage, table, indexes are bone groups, values are multis
                -- 2nd Internal Bleeding
                SecondInternal = {
                    Chance = 0,      -- Base chance of a hit causing 2nd internal bleeding, 1 in X
                    Rate = 5,        -- Rate of internal bleeding, in MLs/Second
                    BoneMultis = {}, -- Same as in Damage, table, indexes are bone groups, values are multis
                },
                -- 3rd bleeding, if a hit over-penetrates the body, this is if the exit wound bleeds
                ExitWound = {
                    Chance = 0,      -- Base chance of a hit causing 2nd internal bleeding, 1 in X
                    Rate = 5,        -- Rate of internal bleeding, in MLs/Second
                    BoneMultis = {}, -- Same as in Damage, table, indexes are bone groups, values are multis
                }
            },
        }
    },

    --------------------------------------------------------------------
    -- BLUNT FORCE TRAUMA
    --------------------------------------------------------------------
    ["minor-blunt"] = {
        plain_text_medical = "Minor Blunt Force Trauma",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 50,
                Times = {
                    [0] = { 1, 3 },
                    [1] = { 0, 1 },
                    [2] = { 0, 0 },
                    [3] = { 0, 0 },
                    [4] = { 0, 0 },
                    [5] = { 0, 0 },
                    [6] = { 0, 0 },
                    [7] = { 0, 0 },
                    [8] = { 0, 0 },
                    [9] = { 0, 0 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 25,
                ArtieralDivider = 10,
                InternalChange = 5,
                Normal = {
                    [0] = { 1, 5000, 100, 50 },
                    [1] = { 1, 8000, 200, 100 },
                    [2] = { 1, 10000, 250, 80 },
                    [3] = { 1, 10000, 300, 70 },
                    [4] = { 1, 12000, 400, 100 },
                    [5] = { 1, 12000, 400, 100 },
                    [6] = { 1, 10000, 400, 100 },
                    [7] = { 1, 12000, 400, 100 },
                    [8] = { 1, 12000, 400, 100 },
                    [9] = { 1, 10000, 400, 100 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 100,
                Times = {
                    [0] = { 0, 0 },
                    [1] = { 0, 0 },
                    [2] = { 15, 30 },
                    [3] = { 15, 30 },
                    [4] = { 10, 20 },
                    [5] = { 10, 20 },
                    [6] = { 20, 40 },
                    [7] = { 10, 20 },
                    [8] = { 10, 20 },
                    [9] = { 15, 30 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 40,
                Times = {
                    [0] = { 5, 15 },
                    [1] = { 2, 10 },
                    [2] = { 1, 5 },
                    [3] = { 1, 5 },
                    [4] = { 0, 0 },
                    [5] = { 0, 0 },
                    [6] = { 0, 0 },
                    [7] = { 0, 0 },
                    [8] = { 0, 0 },
                    [9] = { 0, 0 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 5, [1] = 3, [2] = 2, [3] = 2, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 10,
                Times = {
                    [0] = { 300, 800 },
                    [1] = { 200, 600 },
                    [2] = { 200, 500 },
                    [3] = { 200, 500 },
                    [4] = { 100, 400 },
                    [5] = { 100, 300 },
                    [6] = { 50, 200 },
                    [7] = { 150, 450 },
                    [8] = { 100, 400 },
                    [9] = { 100, 300 }
                }
            },
            Shock = { Enabled = true, Odds = 100, Intensity = 0.05 },
            TBI = { Enabled = false },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 500, 1500 },
                    [1] = { 300, 1000 },
                    [2] = { 200, 800 },
                    [3] = { 200, 800 },
                    [4] = { 100, 500 },
                    [5] = { 100, 400 },
                    [6] = { 50, 300 },
                    [7] = { 100, 500 },
                    [8] = { 100, 400 },
                    [9] = { 50, 300 }
                }
            }
        }
    },

    ["mid-blunt"] = {
        plain_text_medical = "Moderate Blunt Force Trauma",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 15,
                Times = {
                    [0] = { 3, 10 },
                    [1] = { 2, 8 },
                    [2] = { 2, 6 },
                    [3] = { 1, 5 },
                    [4] = { 0, 2 },
                    [5] = { 0, 1 },
                    [6] = { 0, 0 },
                    [7] = { 0, 1 },
                    [8] = { 0, 1 },
                    [9] = { 0, 0 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 8,
                ArtieralDivider = 8,
                InternalChange = 3,
                Normal = {
                    [0] = { 5, 3000, 50, 20 },
                    [1] = { 4, 4000, 80, 30 },
                    [2] = { 3, 5000, 100, 15 },
                    [3] = { 3, 5000, 120, 10 },
                    [4] = { 2, 6000, 150, 25 },
                    [5] = { 2, 7000, 180, 30 },
                    [6] = { 1, 8000, 200, 40 },
                    [7] = { 2, 6000, 150, 25 },
                    [8] = { 2, 7000, 180, 30 },
                    [9] = { 1, 8000, 200, 40 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 10,
                Times = {
                    [0] = { 30, 90 },
                    [1] = { 45, 120 },
                    [2] = { 60, 180 },
                    [3] = { 60, 180 },
                    [4] = { 80, 200 },
                    [5] = { 80, 200 },
                    [6] = { 40, 100 },
                    [7] = { 100, 240 },
                    [8] = { 100, 240 },
                    [9] = { 50, 120 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 10,
                Times = {
                    [0] = { 15, 60 },
                    [1] = { 10, 45 },
                    [2] = { 10, 30 },
                    [3] = { 5, 25 },
                    [4] = { 2, 10 },
                    [5] = { 1, 8 },
                    [6] = { 0, 5 },
                    [7] = { 1, 8 },
                    [8] = { 1, 8 },
                    [9] = { 0, 5 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 25, [1] = 18, [2] = 15, [3] = 12, [4] = 10, [5] = 8, [6] = 6, [7] = 10, [8] = 8, [9] = 6 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 3,
                Times = {
                    [0] = { 1000, 2500 },
                    [1] = { 800, 2000 },
                    [2] = { 800, 1800 },
                    [3] = { 800, 1800 },
                    [4] = { 600, 1500 },
                    [5] = { 500, 1200 },
                    [6] = { 400, 1000 },
                    [7] = { 700, 1600 },
                    [8] = { 600, 1400 },
                    [9] = { 500, 1100 }
                }
            },
            Shock = { Enabled = true, Odds = 20, Intensity = 0.3 },
            TBI = {
                Enabled = true,
                Odds = 30,
                Times = { [0] = 60, [1] = 45, [2] = 30, [3] = 25, [4] = 15, [5] = 10, [6] = 5, [7] = 15, [8] = 10, [9] = 5 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 2000, 6000 },
                    [1] = { 1500, 5000 },
                    [2] = { 1500, 4500 },
                    [3] = { 1200, 4000 },
                    [4] = { 1000, 3000 },
                    [5] = { 800, 2500 },
                    [6] = { 600, 2000 },
                    [7] = { 1000, 3000 },
                    [8] = { 800, 2500 },
                    [9] = { 600, 2000 }
                }
            }
        }
    },

    ["heavy-blunt"] = {
        plain_text_medical = "Severe Blunt Force Trauma",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 3,
                Times = {
                    [0] = { 10, 30 },
                    [1] = { 8, 25 },
                    [2] = { 5, 20 },
                    [3] = { 5, 15 },
                    [4] = { 2, 10 },
                    [5] = { 1, 8 },
                    [6] = { 0, 5 },
                    [7] = { 2, 10 },
                    [8] = { 1, 8 },
                    [9] = { 0, 5 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 2,
                ArtieralDivider = 6,
                InternalChange = 1.5,
                Normal = {
                    [0] = { 15, 1500, 20, 5 },
                    [1] = { 12, 2000, 30, 8 },
                    [2] = { 10, 2500, 40, 3 },
                    [3] = { 10, 2500, 50, 2 },
                    [4] = { 8, 3000, 60, 10 },
                    [5] = { 6, 3500, 80, 15 },
                    [6] = { 4, 4000, 100, 20 },
                    [7] = { 9, 2800, 50, 8 },
                    [8] = { 7, 3200, 70, 12 },
                    [9] = { 5, 3800, 90, 18 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 2,
                Times = {
                    [0] = { 90, 240 },
                    [1] = { 120, 300 },
                    [2] = { 180, 480 },
                    [3] = { 180, 480 },
                    [4] = { 200, 500 },
                    [5] = { 200, 500 },
                    [6] = { 100, 300 },
                    [7] = { 240, 600 },
                    [8] = { 240, 600 },
                    [9] = { 120, 360 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 2,
                Times = {
                    [0] = { 45, 120 },
                    [1] = { 30, 90 },
                    [2] = { 20, 75 },
                    [3] = { 15, 60 },
                    [4] = { 10, 40 },
                    [5] = { 8, 30 },
                    [6] = { 5, 20 },
                    [7] = { 10, 40 },
                    [8] = { 8, 30 },
                    [9] = { 5, 20 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 60, [1] = 45, [2] = 40, [3] = 35, [4] = 30, [5] = 25, [6] = 20, [7] = 30, [8] = 25, [9] = 20 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 3000, 6000 },
                    [1] = { 2500, 5000 },
                    [2] = { 2500, 5000 },
                    [3] = { 2500, 5000 },
                    [4] = { 2000, 4000 },
                    [5] = { 1800, 3600 },
                    [6] = { 1500, 3000 },
                    [7] = { 2200, 4500 },
                    [8] = { 2000, 4000 },
                    [9] = { 1600, 3200 }
                }
            },
            Shock = { Enabled = true, Odds = 1, Intensity = 0.8 },
            TBI = {
                Enabled = true,
                Odds = 5,
                Times = { [0] = 180, [1] = 150, [2] = 120, [3] = 100, [4] = 60, [5] = 50, [6] = 40, [7] = 60, [8] = 50, [9] = 40 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 6000, 15000 },
                    [1] = { 5000, 12000 },
                    [2] = { 4000, 10000 },
                    [3] = { 4000, 9000 },
                    [4] = { 3000, 7000 },
                    [5] = { 2500, 6000 },
                    [6] = { 2000, 5000 },
                    [7] = { 3000, 7000 },
                    [8] = { 2500, 6000 },
                    [9] = { 2000, 5000 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- SHARP TRAUMA
    --------------------------------------------------------------------
    ["minor-sharp"] = {
        plain_text_medical = "Minor Incised Wound",
        EffectSettings = {
            Blackout = { Enabled = false },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 15,
                InternalChange = 10,
                Normal = {
                    [0] = { 1, 2000, 500, 500 },
                    [1] = { 1, 3000, 500, 500 },
                    [2] = { 1, 4000, 500, 500 },
                    [3] = { 1, 4000, 500, 500 },
                    [4] = { 1, 5000, 500, 500 },
                    [5] = { 1, 5000, 500, 500 },
                    [6] = { 2, 3000, 500, 500 },
                    [7] = { 1, 5000, 500, 500 },
                    [8] = { 1, 5000, 500, 500 },
                    [9] = { 1, 4000, 500, 500 }
                }
            },
            BoneFracture = { Enabled = false },
            Concussion = { Enabled = false },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 1, [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1 }
            },
            Ragdoll = { Enabled = false },
            Shock = { Enabled = false },
            TBI = { Enabled = false },
            TunnelVision = { Enabled = false }
        }
    },

    ["mid-sharp"] = {
        plain_text_medical = "Deep Laceration / Stab Wound",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 60,
                Times = {
                    [0] = { 0, 2 },
                    [1] = { 1, 5 },
                    [2] = { 0, 3 },
                    [3] = { 0, 2 },
                    [4] = { 0, 2 },
                    [5] = { 0, 1 },
                    [6] = { 0, 1 },
                    [7] = { 0, 3 },
                    [8] = { 0, 1 },
                    [9] = { 0, 1 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 3,
                InternalChange = 4,
                Normal = {
                    [0] = { 8, 1000, 15, 30 },
                    [1] = { 15, 800, 5, 20 },
                    [2] = { 12, 1200, 8, 10 },
                    [3] = { 10, 1500, 12, 8 },
                    [4] = { 10, 1000, 7, 25 },
                    [5] = { 8, 1200, 10, 30 },
                    [6] = { 6, 1500, 15, 40 },
                    [7] = { 18, 700, 4, 20 },
                    [8] = { 9, 1100, 9, 28 },
                    [9] = { 7, 1300, 14, 35 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 50,
                Times = {
                    [0] = { 20, 60 },
                    [1] = { 0, 0 },
                    [2] = { 30, 90 },
                    [3] = { 30, 90 },
                    [4] = { 40, 100 },
                    [5] = { 40, 100 },
                    [6] = { 30, 80 },
                    [7] = { 50, 120 },
                    [8] = { 50, 120 },
                    [9] = { 40, 90 }
                }
            },
            Concussion = { Enabled = false },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 15, [1] = 25, [2] = 20, [3] = 18, [4] = 12, [5] = 10, [6] = 8, [7] = 15, [8] = 12, [9] = 10 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 8,
                Times = {
                    [0] = { 500, 1500 },
                    [1] = { 800, 2000 },
                    [2] = { 700, 1800 },
                    [3] = { 600, 1600 },
                    [4] = { 500, 1400 },
                    [5] = { 400, 1200 },
                    [6] = { 300, 1000 },
                    [7] = { 700, 1800 },
                    [8] = { 500, 1500 },
                    [9] = { 400, 1300 }
                }
            },
            Shock = { Enabled = true, Odds = 15, Intensity = 0.4 },
            TBI = { Enabled = false },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 1500, 5000 },
                    [1] = { 2000, 6000 },
                    [2] = { 1800, 5500 },
                    [3] = { 1600, 5000 },
                    [4] = { 1400, 4000 },
                    [5] = { 1200, 3500 },
                    [6] = { 1000, 3000 },
                    [7] = { 1800, 5500 },
                    [8] = { 1500, 4500 },
                    [9] = { 1200, 3800 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- EXPLOSIVES
    --------------------------------------------------------------------
    ["small-explosive"] = {
        plain_text_medical = "Small Explosive Blast Injury",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 2,
                Times = {
                    [0] = { 5, 20 },
                    [1] = { 4, 18 },
                    [2] = { 4, 15 },
                    [3] = { 3, 12 },
                    [4] = { 2, 10 },
                    [5] = { 2, 8 },
                    [6] = { 1, 6 },
                    [7] = { 2, 10 },
                    [8] = { 2, 8 },
                    [9] = { 1, 6 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 3,
                InternalChange = 1.5,
                Normal = {
                    [0] = { 25, 800, 5, 3 },
                    [1] = { 20, 1000, 4, 4 },
                    [2] = { 18, 1200, 6, 2 },
                    [3] = { 15, 1400, 8, 2 },
                    [4] = { 12, 1600, 10, 5 },
                    [5] = { 10, 1800, 12, 6 },
                    [6] = { 8, 2000, 15, 8 },
                    [7] = { 14, 1500, 9, 4 },
                    [8] = { 11, 1700, 11, 6 },
                    [9] = { 9, 1900, 14, 7 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 3,
                Times = {
                    [0] = { 60, 180 },
                    [1] = { 90, 240 },
                    [2] = { 120, 360 },
                    [3] = { 120, 360 },
                    [4] = { 150, 400 },
                    [5] = { 150, 400 },
                    [6] = { 100, 300 },
                    [7] = { 180, 450 },
                    [8] = { 180, 450 },
                    [9] = { 110, 330 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 30, 90 },
                    [1] = { 25, 80 },
                    [2] = { 20, 70 },
                    [3] = { 15, 60 },
                    [4] = { 10, 40 },
                    [5] = { 10, 35 },
                    [6] = { 8, 30 },
                    [7] = { 10, 40 },
                    [8] = { 10, 35 },
                    [9] = { 8, 30 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 70, [1] = 55, [2] = 50, [3] = 45, [4] = 35, [5] = 30, [6] = 25, [7] = 40, [8] = 35, [9] = 30 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 4000, 8000 },
                    [1] = { 3500, 7000 },
                    [2] = { 3500, 7000 },
                    [3] = { 3500, 7000 },
                    [4] = { 3000, 6000 },
                    [5] = { 2500, 5000 },
                    [6] = { 2000, 4000 },
                    [7] = { 3200, 6500 },
                    [8] = { 2800, 5500 },
                    [9] = { 2200, 4500 }
                }
            },
            Shock = { Enabled = true, Odds = 1, Intensity = 0.9 },
            TBI = {
                Enabled = true,
                Odds = 3,
                Times = { [0] = 150, [1] = 120, [2] = 100, [3] = 90, [4] = 70, [5] = 60, [6] = 50, [7] = 70, [8] = 60, [9] = 50 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 8000, 20000 },
                    [1] = { 7000, 18000 },
                    [2] = { 6000, 16000 },
                    [3] = { 6000, 15000 },
                    [4] = { 5000, 12000 },
                    [5] = { 4000, 10000 },
                    [6] = { 3000, 8000 },
                    [7] = { 5000, 12000 },
                    [8] = { 4000, 10000 },
                    [9] = { 3000, 8000 }
                }
            }
        }
    },

    ["large-explosive"] = {
        plain_text_medical = "Large Explosive Blast Injury",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 30, 90 },
                    [1] = { 25, 80 },
                    [2] = { 20, 70 },
                    [3] = { 20, 60 },
                    [4] = { 15, 50 },
                    [5] = { 15, 45 },
                    [6] = { 10, 40 },
                    [7] = { 15, 50 },
                    [8] = { 15, 45 },
                    [9] = { 10, 40 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 2,
                InternalChange = 1,
                Normal = {
                    [0] = { 50, 500, 2, 1 },
                    [1] = { 40, 600, 1, 1 },
                    [2] = { 35, 700, 2, 1 },
                    [3] = { 30, 800, 3, 1 },
                    [4] = { 25, 900, 4, 2 },
                    [5] = { 20, 1000, 5, 2 },
                    [6] = { 18, 1100, 6, 3 },
                    [7] = { 28, 850, 3, 1 },
                    [8] = { 22, 950, 4, 2 },
                    [9] = { 19, 1050, 5, 3 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 180, 600 },
                    [1] = { 240, 720 },
                    [2] = { 300, 900 },
                    [3] = { 300, 900 },
                    [4] = { 360, 1000 },
                    [5] = { 360, 1000 },
                    [6] = { 240, 800 },
                    [7] = { 400, 1200 },
                    [8] = { 400, 1200 },
                    [9] = { 300, 900 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 90, 240 },
                    [1] = { 80, 200 },
                    [2] = { 70, 180 },
                    [3] = { 60, 160 },
                    [4] = { 50, 140 },
                    [5] = { 45, 130 },
                    [6] = { 40, 120 },
                    [7] = { 50, 140 },
                    [8] = { 45, 130 },
                    [9] = { 40, 120 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 200, [1] = 150, [2] = 120, [3] = 100, [4] = 80, [5] = 70, [6] = 60, [7] = 90, [8] = 80, [9] = 70 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 8000, 15000 },
                    [1] = { 7000, 14000 },
                    [2] = { 7000, 14000 },
                    [3] = { 7000, 14000 },
                    [4] = { 6000, 12000 },
                    [5] = { 5000, 10000 },
                    [6] = { 4000, 8000 },
                    [7] = { 6500, 13000 },
                    [8] = { 5500, 11000 },
                    [9] = { 4500, 9000 }
                }
            },
            Shock = { Enabled = true, Odds = 1, Intensity = 1.5 },
            TBI = {
                Enabled = true,
                Odds = 1,
                Times = { [0] = 300, [1] = 240, [2] = 200, [3] = 180, [4] = 150, [5] = 140, [6] = 120, [7] = 150, [8] = 140, [9] = 120 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 15000, 40000 },
                    [1] = { 14000, 38000 },
                    [2] = { 12000, 35000 },
                    [3] = { 12000, 34000 },
                    [4] = { 10000, 30000 },
                    [5] = { 9000, 28000 },
                    [6] = { 8000, 25000 },
                    [7] = { 10000, 30000 },
                    [8] = { 9000, 28000 },
                    [9] = { 8000, 25000 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- SHOTGUN (12 GAUGE BUCK)
    --------------------------------------------------------------------
    ["12g-GSW"] = {
        plain_text_medical = "12-Gauge Buckshot Gunshot Wound",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 2,
                Times = {
                    [0] = { 15, 45 },
                    [1] = { 10, 30 },
                    [2] = { 8, 25 },
                    [3] = { 6, 20 },
                    [4] = { 5, 18 },
                    [5] = { 4, 15 },
                    [6] = { 3, 12 },
                    [7] = { 5, 18 },
                    [8] = { 4, 15 },
                    [9] = { 3, 12 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 2,
                InternalChange = 1.5,
                Normal = {
                    [0] = { 40, 600, 3, 2 },
                    [1] = { 35, 700, 2, 2 },
                    [2] = { 30, 800, 4, 1 },
                    [3] = { 25, 900, 5, 1 },
                    [4] = { 20, 1000, 7, 3 },
                    [5] = { 18, 1200, 9, 4 },
                    [6] = { 15, 1400, 12, 5 },
                    [7] = { 22, 950, 6, 2 },
                    [8] = { 19, 1100, 8, 3 },
                    [9] = { 16, 1300, 11, 4 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 120, 360 },
                    [1] = { 150, 400 },
                    [2] = { 180, 500 },
                    [3] = { 180, 500 },
                    [4] = { 200, 600 },
                    [5] = { 200, 600 },
                    [6] = { 150, 450 },
                    [7] = { 240, 700 },
                    [8] = { 240, 700 },
                    [9] = { 180, 550 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 2,
                Times = {
                    [0] = { 40, 100 },
                    [1] = { 30, 90 },
                    [2] = { 25, 80 },
                    [3] = { 20, 70 },
                    [4] = { 15, 60 },
                    [5] = { 12, 50 },
                    [6] = { 10, 40 },
                    [7] = { 15, 60 },
                    [8] = { 12, 50 },
                    [9] = { 10, 40 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Falloff = 30,
                Amounts = { [0] = 250, [1] = 180, [2] = 150, [3] = 120, [4] = 90, [5] = 80, [6] = 70, [7] = 100, [8] = 90, [9] = 75 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 5000, 9000 },
                    [1] = { 4000, 8000 },
                    [2] = { 4000, 8000 },
                    [3] = { 3500, 7000 },
                    [4] = { 3000, 6000 },
                    [5] = { 2500, 5000 },
                    [6] = { 2000, 4000 },
                    [7] = { 3500, 7000 },
                    [8] = { 3000, 6000 },
                    [9] = { 2500, 5000 }
                }
            },
            Shock = { Enabled = true, Odds = 1, Intensity = 1.2 },
            TBI = {
                Enabled = true,
                Odds = 10,
                Times = { [0] = 120, [1] = 100, [2] = 90, [3] = 80, [4] = 60, [5] = 50, [6] = 40, [7] = 70, [8] = 60, [9] = 50 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 10000, 30000 },
                    [1] = { 8000, 25000 },
                    [2] = { 7000, 22000 },
                    [3] = { 6000, 20000 },
                    [4] = { 5000, 18000 },
                    [5] = { 4000, 16000 },
                    [6] = { 3000, 14000 },
                    [7] = { 6000, 20000 },
                    [8] = { 5000, 18000 },
                    [9] = { 4000, 16000 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- HANDGUNS / PDW CALIBERS
    --------------------------------------------------------------------
    ["9MM-GSW"] = {
        plain_text_medical = "9mm Gunshot Wound",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 20,
                Times = {
                    [0] = { 2, 10 },
                    [1] = { 1, 8 },
                    [2] = { 1, 6 },
                    [3] = { 1, 5 },
                    [4] = { 0, 3 },
                    [5] = { 0, 2 },
                    [6] = { 0, 1 },
                    [7] = { 0, 3 },
                    [8] = { 0, 2 },
                    [9] = { 0, 1 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 5,
                InternalChange = 3,
                Normal = {
                    [0] = { 15, 1500, 10, 8 },
                    [1] = { 12, 1800, 6, 10 },
                    [2] = { 10, 2200, 8, 5 },
                    [3] = { 8, 2500, 10, 4 },
                    [4] = { 6, 3000, 15, 12 },
                    [5] = { 5, 3500, 20, 15 },
                    [6] = { 4, 4000, 25, 20 },
                    [7] = { 7, 2800, 12, 10 },
                    [8] = { 5, 3200, 18, 14 },
                    [9] = { 4, 3800, 22, 18 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 15,
                Times = {
                    [0] = { 30, 90 },
                    [1] = { 45, 120 },
                    [2] = { 60, 180 },
                    [3] = { 60, 180 },
                    [4] = { 80, 200 },
                    [5] = { 70, 190 },
                    [6] = { 50, 150 },
                    [7] = { 90, 220 },
                    [8] = { 80, 210 },
                    [9] = { 60, 160 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 25,
                Times = {
                    [0] = { 10, 40 },
                    [1] = { 5, 20 },
                    [2] = { 3, 15 },
                    [3] = { 2, 10 },
                    [4] = { 1, 5 },
                    [5] = { 1, 4 },
                    [6] = { 0, 2 },
                    [7] = { 1, 5 },
                    [8] = { 1, 4 },
                    [9] = { 0, 2 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 100, [1] = 40, [2] = 30, [3] = 25, [4] = 20, [5] = 18, [6] = 15, [7] = 22, [8] = 19, [9] = 16 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 8,
                Times = {
                    [0] = { 400, 1200 },
                    [1] = { 300, 1000 },
                    [2] = { 300, 900 },
                    [3] = { 250, 800 },
                    [4] = { 200, 600 },
                    [5] = { 150, 500 },
                    [6] = { 100, 400 },
                    [7] = { 250, 700 },
                    [8] = { 200, 600 },
                    [9] = { 150, 450 }
                }
            },
            Shock = { Enabled = true, Odds = 30, Intensity = 0.25 },
            TBI = {
                Enabled = true,
                Odds = 50,
                Times = { [0] = 45, [1] = 25, [2] = 20, [3] = 18, [4] = 12, [5] = 10, [6] = 8, [7] = 15, [8] = 12, [9] = 10 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 1200, 4000 },
                    [1] = { 900, 3000 },
                    [2] = { 800, 2500 },
                    [3] = { 700, 2200 },
                    [4] = { 600, 2000 },
                    [5] = { 500, 1800 },
                    [6] = { 400, 1500 },
                    [7] = { 700, 2200 },
                    [8] = { 600, 2000 },
                    [9] = { 500, 1800 }
                }
            }
        }
    },

    ["45c-GSW"] = {
        plain_text_medical = ".45 ACP Gunshot Wound",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 18,
                Times = {
                    [0] = { 3, 12 },
                    [1] = { 2, 9 },
                    [2] = { 2, 7 },
                    [3] = { 1, 6 },
                    [4] = { 0, 3 },
                    [5] = { 0, 2 },
                    [6] = { 0, 1 },
                    [7] = { 0, 3 },
                    [8] = { 0, 2 },
                    [9] = { 0, 1 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 4,
                InternalChange = 2.8,
                Normal = {
                    [0] = { 18, 1400, 9, 8 },
                    [1] = { 15, 1700, 6, 10 },
                    [2] = { 12, 2100, 8, 5 },
                    [3] = { 10, 2400, 10, 4 },
                    [4] = { 8, 2900, 14, 12 },
                    [5] = { 7, 3300, 18, 15 },
                    [6] = { 5, 3800, 22, 20 },
                    [7] = { 9, 2700, 12, 10 },
                    [8] = { 7, 3100, 17, 14 },
                    [9] = { 5, 3700, 21, 18 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 20,
                Times = {
                    [0] = { 40, 110 },
                    [1] = { 55, 130 },
                    [2] = { 70, 190 },
                    [3] = { 70, 190 },
                    [4] = { 90, 210 },
                    [5] = { 80, 200 },
                    [6] = { 60, 170 },
                    [7] = { 100, 230 },
                    [8] = { 90, 220 },
                    [9] = { 70, 180 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 28,
                Times = {
                    [0] = { 12, 45 },
                    [1] = { 6, 22 },
                    [2] = { 4, 16 },
                    [3] = { 3, 12 },
                    [4] = { 1, 6 },
                    [5] = { 1, 5 },
                    [6] = { 0, 2 },
                    [7] = { 1, 6 },
                    [8] = { 1, 5 },
                    [9] = { 0, 2 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 110, [1] = 45, [2] = 34, [3] = 28, [4] = 24, [5] = 20, [6] = 16, [7] = 24, [8] = 21, [9] = 18 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 7,
                Times = {
                    [0] = { 450, 1300 },
                    [1] = { 350, 1100 },
                    [2] = { 300, 1000 },
                    [3] = { 260, 900 },
                    [4] = { 220, 650 },
                    [5] = { 160, 520 },
                    [6] = { 100, 420 },
                    [7] = { 260, 750 },
                    [8] = { 210, 630 },
                    [9] = { 160, 500 }
                }
            },
            Shock = { Enabled = true, Odds = 28, Intensity = 0.3 },
            TBI = {
                Enabled = true,
                Odds = 55,
                Times = { [0] = 50, [1] = 28, [2] = 22, [3] = 19, [4] = 13, [5] = 11, [6] = 8, [7] = 16, [8] = 13, [9] = 11 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 1400, 4500 },
                    [1] = { 1000, 3200 },
                    [2] = { 900, 2700 },
                    [3] = { 800, 2400 },
                    [4] = { 650, 2200 },
                    [5] = { 550, 2000 },
                    [6] = { 450, 1600 },
                    [7] = { 800, 2400 },
                    [8] = { 650, 2200 },
                    [9] = { 550, 2000 }
                }
            }
        }
    },

    ["10MM-GSW"] = {
        plain_text_medical = "10mm Auto Gunshot Wound",
        EffectSettings = {
            -- Sits between .45 and 5.56 for cavitation/penetration. More tissue damage than 9mm.
            Blackout = {
                Enabled = true,
                Odds = 16,
                Times = {
                    [0] = { 4, 14 },
                    [1] = { 2, 10 },
                    [2] = { 2, 8 },
                    [3] = { 1, 7 },
                    [4] = { 0, 3 },
                    [5] = { 0, 2 },
                    [6] = { 0, 1 },
                    [7] = { 0, 3 },
                    [8] = { 0, 2 },
                    [9] = { 0, 1 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 4,
                InternalChange = 2.4,
                Normal = {
                    [0] = { 20, 1400, 9, 7 },
                    [1] = { 16, 1700, 6, 9 },
                    [2] = { 13, 2100, 8, 5 },
                    [3] = { 11, 2400, 10, 4 },
                    [4] = { 9, 2900, 14, 11 },
                    [5] = { 8, 3300, 18, 14 },
                    [6] = { 6, 3800, 22, 18 },
                    [7] = { 10, 2700, 12, 9 },
                    [8] = { 8, 3100, 17, 13 },
                    [9] = { 6, 3600, 20, 16 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 22,
                Times = {
                    [0] = { 45, 120 },
                    [1] = { 55, 140 },
                    [2] = { 75, 200 },
                    [3] = { 75, 200 },
                    [4] = { 95, 220 },
                    [5] = { 85, 210 },
                    [6] = { 60, 180 },
                    [7] = { 105, 240 },
                    [8] = { 95, 230 },
                    [9] = { 70, 190 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 30,
                Times = {
                    [0] = { 14, 50 },
                    [1] = { 7, 24 },
                    [2] = { 5, 18 },
                    [3] = { 4, 14 },
                    [4] = { 1, 7 },
                    [5] = { 1, 6 },
                    [6] = { 0, 2 },
                    [7] = { 1, 7 },
                    [8] = { 1, 6 },
                    [9] = { 0, 2 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 120, [1] = 50, [2] = 38, [3] = 32, [4] = 26, [5] = 22, [6] = 18, [7] = 26, [8] = 23, [9] = 20 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 7,
                Times = {
                    [0] = { 500, 1400 },
                    [1] = { 380, 1150 },
                    [2] = { 320, 1050 },
                    [3] = { 280, 950 },
                    [4] = { 230, 700 },
                    [5] = { 170, 560 },
                    [6] = { 110, 450 },
                    [7] = { 280, 800 },
                    [8] = { 230, 680 },
                    [9] = { 170, 520 }
                }
            },
            Shock = { Enabled = true, Odds = 26, Intensity = 0.32 },
            TBI = {
                Enabled = true,
                Odds = 60,
                Times = { [0] = 55, [1] = 30, [2] = 24, [3] = 21, [4] = 14, [5] = 12, [6] = 9, [7] = 17, [8] = 14, [9] = 12 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 1500, 5000 },
                    [1] = { 1100, 3500 },
                    [2] = { 950, 2900 },
                    [3] = { 850, 2600 },
                    [4] = { 700, 2300 },
                    [5] = { 600, 2100 },
                    [6] = { 470, 1700 },
                    [7] = { 850, 2600 },
                    [8] = { 700, 2300 },
                    [9] = { 600, 2100 }
                }
            }
        }
    },

    ["57-GSW"] = {
        plain_text_medical = "5.7×28mm Gunshot Wound",
        EffectSettings = {
            -- High penetration potential; small permanent cavity but significant internal risk.
            Blackout = {
                Enabled = true,
                Odds = 15,
                Times = {
                    [0] = { 3, 12 },
                    [1] = { 2, 9 },
                    [2] = { 2, 7 },
                    [3] = { 1, 6 },
                    [4] = { 0, 2 },
                    [5] = { 0, 2 },
                    [6] = { 0, 1 },
                    [7] = { 0, 2 },
                    [8] = { 0, 2 },
                    [9] = { 0, 1 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 5,
                InternalChange = 2.6,
                Normal = {
                    [0] = { 14, 1500, 9, 7 },
                    [1] = { 12, 1700, 6, 9 },
                    [2] = { 11, 2100, 9, 5 },
                    [3] = { 9, 2400, 11, 4 },
                    [4] = { 6, 3000, 15, 12 },
                    [5] = { 5, 3400, 19, 15 },
                    [6] = { 4, 3800, 24, 18 },
                    [7] = { 7, 2800, 12, 9 },
                    [8] = { 5, 3200, 17, 13 },
                    [9] = { 4, 3600, 21, 16 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 12,
                Times = {
                    [0] = { 25, 85 },
                    [1] = { 40, 110 },
                    [2] = { 55, 160 },
                    [3] = { 55, 160 },
                    [4] = { 75, 190 },
                    [5] = { 65, 180 },
                    [6] = { 45, 140 },
                    [7] = { 85, 210 },
                    [8] = { 75, 200 },
                    [9] = { 55, 160 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 20,
                Times = {
                    [0] = { 9, 35 },
                    [1] = { 5, 18 },
                    [2] = { 3, 14 },
                    [3] = { 2, 10 },
                    [4] = { 1, 4 },
                    [5] = { 1, 4 },
                    [6] = { 0, 1 },
                    [7] = { 1, 5 },
                    [8] = { 1, 4 },
                    [9] = { 0, 1 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 95, [1] = 38, [2] = 30, [3] = 24, [4] = 18, [5] = 16, [6] = 14, [7] = 21, [8] = 18, [9] = 15 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 8,
                Times = {
                    [0] = { 380, 1100 },
                    [1] = { 300, 950 },
                    [2] = { 280, 850 },
                    [3] = { 240, 780 },
                    [4] = { 200, 560 },
                    [5] = { 150, 480 },
                    [6] = { 100, 380 },
                    [7] = { 240, 700 },
                    [8] = { 200, 600 },
                    [9] = { 150, 450 }
                }
            },
            Shock = { Enabled = true, Odds = 26, Intensity = 0.22 },
            TBI = {
                Enabled = true,
                Odds = 45,
                Times = { [0] = 42, [1] = 23, [2] = 19, [3] = 17, [4] = 11, [5] = 9, [6] = 7, [7] = 14, [8] = 11, [9] = 9 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 1100, 3600 },
                    [1] = { 850, 2800 },
                    [2] = { 760, 2400 },
                    [3] = { 690, 2100 },
                    [4] = { 560, 1900 },
                    [5] = { 520, 1800 },
                    [6] = { 420, 1500 },
                    [7] = { 690, 2100 },
                    [8] = { 560, 1900 },
                    [9] = { 520, 1800 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- INTERMEDIATE RIFLES (5.56×45)
    --------------------------------------------------------------------
    ["556-GSW"] = {
        plain_text_medical = "5.56×45mm Gunshot Wound",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 10,
                Times = {
                    [0] = { 6, 20 },
                    [1] = { 4, 14 },
                    [2] = { 3, 10 },
                    [3] = { 2, 8 },
                    [4] = { 0, 3 },
                    [5] = { 0, 2 },
                    [6] = { 0, 1 },
                    [7] = { 0, 3 },
                    [8] = { 0, 2 },
                    [9] = { 0, 1 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 3,
                InternalChange = 2.0,
                Normal = {
                    [0] = { 20, 1200, 7, 5 },
                    [1] = { 18, 1400, 5, 6 },
                    [2] = { 16, 1700, 6, 4 },
                    [3] = { 14, 1900, 7, 3 },
                    [4] = { 10, 2200, 10, 9 },
                    [5] = { 9, 2500, 12, 11 },
                    [6] = { 7, 3000, 16, 14 },
                    [7] = { 12, 1900, 8, 6 },
                    [8] = { 10, 2200, 11, 9 },
                    [9] = { 8, 2600, 14, 12 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 35,
                Times = {
                    [0] = { 60, 150 },
                    [1] = { 70, 170 },
                    [2] = { 90, 220 },
                    [3] = { 90, 220 },
                    [4] = { 110, 250 },
                    [5] = { 100, 240 },
                    [6] = { 70, 190 },
                    [7] = { 120, 270 },
                    [8] = { 110, 260 },
                    [9] = { 80, 210 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 30,
                Times = {
                    [0] = { 16, 60 },
                    [1] = { 9, 28 },
                    [2] = { 7, 22 },
                    [3] = { 6, 20 },
                    [4] = { 2, 8 },
                    [5] = { 2, 7 },
                    [6] = { 1, 3 },
                    [7] = { 2, 8 },
                    [8] = { 2, 7 },
                    [9] = { 1, 3 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 140, [1] = 65, [2] = 52, [3] = 44, [4] = 34, [5] = 30, [6] = 24, [7] = 36, [8] = 32, [9] = 26 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 6,
                Times = {
                    [0] = { 650, 1600 },
                    [1] = { 520, 1300 },
                    [2] = { 460, 1200 },
                    [3] = { 400, 1100 },
                    [4] = { 300, 900 },
                    [5] = { 240, 800 },
                    [6] = { 180, 650 },
                    [7] = { 360, 950 },
                    [8] = { 300, 900 },
                    [9] = { 240, 800 }
                }
            },
            Shock = { Enabled = true, Odds = 22, Intensity = 0.4 },
            TBI = {
                Enabled = true,
                Odds = 65,
                Times = { [0] = 70, [1] = 38, [2] = 31, [3] = 27, [4] = 18, [5] = 15, [6] = 12, [7] = 22, [8] = 18, [9] = 15 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 2000, 6500 },
                    [1] = { 1500, 5200 },
                    [2] = { 1300, 4300 },
                    [3] = { 1100, 3800 },
                    [4] = { 900, 3200 },
                    [5] = { 800, 3000 },
                    [6] = { 650, 2400 },
                    [7] = { 1100, 3800 },
                    [8] = { 900, 3200 },
                    [9] = { 800, 3000 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- FULL-POWER RIFLES / LMG (7.62)
    --------------------------------------------------------------------
    ["762-GSW"] = {
        plain_text_medical = "7.62mm Gunshot Wound",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 7,
                Times = {
                    [0] = { 8, 24 },
                    [1] = { 6, 18 },
                    [2] = { 5, 14 },
                    [3] = { 4, 12 },
                    [4] = { 0, 4 },
                    [5] = { 0, 3 },
                    [6] = { 0, 2 },
                    [7] = { 0, 4 },
                    [8] = { 0, 3 },
                    [9] = { 0, 2 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 2.5,
                InternalChange = 1.6,
                Normal = {
                    [0] = { 24, 1100, 6, 4 },
                    [1] = { 20, 1300, 5, 5 },
                    [2] = { 19, 1500, 5, 3 },
                    [3] = { 17, 1700, 6, 3 },
                    [4] = { 13, 2000, 9, 8 },
                    [5] = { 11, 2300, 11, 10 },
                    [6] = { 9, 2700, 15, 13 },
                    [7] = { 15, 1700, 7, 5 },
                    [8] = { 13, 2000, 10, 8 },
                    [9] = { 10, 2400, 13, 10 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 45,
                Times = {
                    [0] = { 80, 190 },
                    [1] = { 90, 200 },
                    [2] = { 110, 250 },
                    [3] = { 110, 250 },
                    [4] = { 130, 280 },
                    [5] = { 120, 270 },
                    [6] = { 90, 220 },
                    [7] = { 140, 300 },
                    [8] = { 130, 290 },
                    [9] = { 100, 240 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 35,
                Times = {
                    [0] = { 18, 65 },
                    [1] = { 10, 30 },
                    [2] = { 8, 24 },
                    [3] = { 7, 22 },
                    [4] = { 3, 10 },
                    [5] = { 2, 9 },
                    [6] = { 1, 4 },
                    [7] = { 3, 10 },
                    [8] = { 2, 9 },
                    [9] = { 1, 4 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 170, [1] = 78, [2] = 62, [3] = 54, [4] = 42, [5] = 36, [6] = 30, [7] = 45, [8] = 40, [9] = 32 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 5,
                Times = {
                    [0] = { 750, 1800 },
                    [1] = { 600, 1500 },
                    [2] = { 520, 1400 },
                    [3] = { 460, 1250 },
                    [4] = { 340, 1000 },
                    [5] = { 270, 900 },
                    [6] = { 200, 720 },
                    [7] = { 420, 1100 },
                    [8] = { 340, 1000 },
                    [9] = { 270, 900 }
                }
            },
            Shock = { Enabled = true, Odds = 20, Intensity = 0.48 },
            TBI = {
                Enabled = true,
                Odds = 70,
                Times = { [0] = 85, [1] = 45, [2] = 36, [3] = 31, [4] = 22, [5] = 18, [6] = 14, [7] = 25, [8] = 21, [9] = 18 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 2400, 7600 },
                    [1] = { 1800, 6000 },
                    [2] = { 1500, 5200 },
                    [3] = { 1300, 4700 },
                    [4] = { 1000, 3800 },
                    [5] = { 900, 3400 },
                    [6] = { 700, 2600 },
                    [7] = { 1300, 4700 },
                    [8] = { 1000, 3800 },
                    [9] = { 900, 3400 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- .50 CAL SPLIT
    --------------------------------------------------------------------
    ["50AE-GSW"] = {
        plain_text_medical = ".50 AE Gunshot Wound",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 8,
                Times = {
                    [0] = { 8, 24 },
                    [1] = { 6, 18 },
                    [2] = { 5, 14 },
                    [3] = { 4, 12 },
                    [4] = { 1, 4 },
                    [5] = { 1, 3 },
                    [6] = { 0, 2 },
                    [7] = { 1, 4 },
                    [8] = { 1, 3 },
                    [9] = { 0, 2 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 2.8,
                InternalChange = 1.8,
                Normal = {
                    [0] = { 26, 1200, 6, 4 },
                    [1] = { 22, 1400, 5, 5 },
                    [2] = { 20, 1650, 6, 3 },
                    [3] = { 18, 1850, 7, 3 },
                    [4] = { 14, 2200, 10, 8 },
                    [5] = { 12, 2500, 12, 10 },
                    [6] = { 10, 3000, 16, 13 },
                    [7] = { 16, 1800, 8, 5 },
                    [8] = { 14, 2100, 11, 8 },
                    [9] = { 11, 2500, 14, 11 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 55,
                Times = {
                    [0] = { 90, 210 },
                    [1] = { 100, 230 },
                    [2] = { 120, 260 },
                    [3] = { 120, 260 },
                    [4] = { 140, 290 },
                    [5] = { 130, 280 },
                    [6] = { 95, 230 },
                    [7] = { 150, 310 },
                    [8] = { 140, 300 },
                    [9] = { 110, 250 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 36,
                Times = {
                    [0] = { 20, 70 },
                    [1] = { 11, 34 },
                    [2] = { 9, 28 },
                    [3] = { 8, 26 },
                    [4] = { 3, 12 },
                    [5] = { 3, 10 },
                    [6] = { 1, 4 },
                    [7] = { 3, 12 },
                    [8] = { 3, 10 },
                    [9] = { 1, 4 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 220, [1] = 95, [2] = 76, [3] = 66, [4] = 50, [5] = 44, [6] = 36, [7] = 56, [8] = 50, [9] = 40 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 5,
                Times = {
                    [0] = { 900, 2000 },
                    [1] = { 720, 1700 },
                    [2] = { 620, 1550 },
                    [3] = { 540, 1400 },
                    [4] = { 410, 1200 },
                    [5] = { 330, 1050 },
                    [6] = { 250, 900 },
                    [7] = { 520, 1300 },
                    [8] = { 420, 1200 },
                    [9] = { 330, 1050 }
                }
            },
            Shock = { Enabled = true, Odds = 16, Intensity = 0.6 },
            TBI = {
                Enabled = true,
                Odds = 78,
                Times = { [0] = 120, [1] = 60, [2] = 48, [3] = 41, [4] = 28, [5] = 24, [6] = 18, [7] = 34, [8] = 28, [9] = 24 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 3200, 9800 },
                    [1] = { 2500, 7600 },
                    [2] = { 2100, 6400 },
                    [3] = { 1800, 5800 },
                    [4] = { 1400, 4600 },
                    [5] = { 1200, 4200 },
                    [6] = { 950, 3400 },
                    [7] = { 1800, 5800 },
                    [8] = { 1400, 4600 },
                    [9] = { 1200, 4200 }
                }
            }
        }
    },

    ["50BMG-GSW"] = {
        plain_text_medical = ".50 BMG Gunshot Wound",
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 20, 60 },
                    [1] = { 16, 48 },
                    [2] = { 12, 36 },
                    [3] = { 10, 30 },
                    [4] = { 4, 12 },
                    [5] = { 3, 10 },
                    [6] = { 2, 8 },
                    [7] = { 4, 12 },
                    [8] = { 3, 10 },
                    [9] = { 2, 8 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 2,
                InternalChange = 1.0,
                Normal = {
                    [0] = { 60, 700, 2, 1 },
                    [1] = { 50, 800, 2, 1 },
                    [2] = { 45, 900, 2, 1 },
                    [3] = { 40, 1000, 3, 1 },
                    [4] = { 32, 1100, 4, 1 },
                    [5] = { 28, 1200, 5, 1 },
                    [6] = { 24, 1300, 6, 2 },
                    [7] = { 36, 1000, 3, 1 },
                    [8] = { 30, 1100, 4, 1 },
                    [9] = { 26, 1200, 5, 2 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 200, 480 },
                    [1] = { 220, 520 },
                    [2] = { 260, 600 },
                    [3] = { 260, 600 },
                    [4] = { 320, 700 },
                    [5] = { 300, 680 },
                    [6] = { 220, 520 },
                    [7] = { 360, 760 },
                    [8] = { 340, 740 },
                    [9] = { 260, 600 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 60, 160 },
                    [1] = { 40, 120 },
                    [2] = { 32, 96 },
                    [3] = { 28, 84 },
                    [4] = { 20, 60 },
                    [5] = { 18, 54 },
                    [6] = { 14, 42 },
                    [7] = { 24, 70 },
                    [8] = { 20, 60 },
                    [9] = { 18, 54 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 400, [1] = 240, [2] = 200, [3] = 170, [4] = 140, [5] = 120, [6] = 100, [7] = 160, [8] = 140, [9] = 120 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 1,
                Times = {
                    [0] = { 5000, 11000 },
                    [1] = { 4500, 10000 },
                    [2] = { 4000, 9000 },
                    [3] = { 3600, 8000 },
                    [4] = { 2800, 6500 },
                    [5] = { 2400, 5800 },
                    [6] = { 2000, 5000 },
                    [7] = { 3200, 7200 },
                    [8] = { 2800, 6500 },
                    [9] = { 2400, 5800 }
                }
            },
            Shock = { Enabled = true, Odds = 1, Intensity = 1.35 },
            TBI = {
                Enabled = true,
                Odds = 1,
                Times = { [0] = 240, [1] = 160, [2] = 130, [3] = 110, [4] = 80, [5] = 70, [6] = 55, [7] = 95, [8] = 80, [9] = 70 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 8000, 22000 },
                    [1] = { 6800, 20000 },
                    [2] = { 6000, 18000 },
                    [3] = { 5400, 16000 },
                    [4] = { 4400, 14000 },
                    [5] = { 3800, 12000 },
                    [6] = { 3200, 10000 },
                    [7] = { 5400, 16000 },
                    [8] = { 4400, 14000 },
                    [9] = { 3800, 12000 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- .357 MAGNUM (REVOLVERS)
    --------------------------------------------------------------------
    ["357MAG-GSW"] = {
        plain_text_medical = ".357 Magnum Gunshot Wound",
        EffectSettings = {
            -- Deeper penetration than .45; sits between .45 and 10mm for trauma.
            Blackout = {
                Enabled = true,
                Odds = 17,
                Times = {
                    [0] = { 4, 14 },
                    [1] = { 2, 10 },
                    [2] = { 2, 8 },
                    [3] = { 1, 7 },
                    [4] = { 0, 3 },
                    [5] = { 0, 2 },
                    [6] = { 0, 1 },
                    [7] = { 0, 3 },
                    [8] = { 0, 2 },
                    [9] = { 0, 1 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 4,
                InternalChange = 2.5,
                Normal = {
                    [0] = { 19, 1400, 9, 7 },
                    [1] = { 16, 1700, 6, 9 },
                    [2] = { 13, 2100, 9, 5 },
                    [3] = { 11, 2400, 11, 4 },
                    [4] = { 8, 2900, 14, 11 },
                    [5] = { 7, 3300, 18, 14 },
                    [6] = { 5, 3700, 22, 18 },
                    [7] = { 10, 2700, 12, 9 },
                    [8] = { 8, 3100, 17, 13 },
                    [9] = { 6, 3600, 20, 16 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 22,
                Times = {
                    [0] = { 45, 120 },
                    [1] = { 55, 140 },
                    [2] = { 75, 200 },
                    [3] = { 75, 200 },
                    [4] = { 95, 220 },
                    [5] = { 85, 210 },
                    [6] = { 60, 180 },
                    [7] = { 105, 240 },
                    [8] = { 95, 230 },
                    [9] = { 70, 190 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 29,
                Times = {
                    [0] = { 13, 48 },
                    [1] = { 7, 22 },
                    [2] = { 5, 17 },
                    [3] = { 4, 13 },
                    [4] = { 1, 6 },
                    [5] = { 1, 5 },
                    [6] = { 0, 2 },
                    [7] = { 1, 6 },
                    [8] = { 1, 5 },
                    [9] = { 0, 2 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 115, [1] = 48, [2] = 36, [3] = 30, [4] = 25, [5] = 21, [6] = 17, [7] = 25, [8] = 22, [9] = 19 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 7,
                Times = {
                    [0] = { 480, 1350 },
                    [1] = { 360, 1100 },
                    [2] = { 310, 1000 },
                    [3] = { 270, 920 },
                    [4] = { 220, 680 },
                    [5] = { 160, 540 },
                    [6] = { 110, 440 },
                    [7] = { 270, 800 },
                    [8] = { 220, 680 },
                    [9] = { 160, 520 }
                }
            },
            Shock = { Enabled = true, Odds = 27, Intensity = 0.31 },
            TBI = {
                Enabled = true,
                Odds = 58,
                Times = { [0] = 52, [1] = 29, [2] = 23, [3] = 20, [4] = 14, [5] = 12, [6] = 9, [7] = 17, [8] = 14, [9] = 12 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 1450, 4700 },
                    [1] = { 1050, 3300 },
                    [2] = { 900, 2800 },
                    [3] = { 820, 2500 },
                    [4] = { 670, 2250 },
                    [5] = { 560, 2050 },
                    [6] = { 460, 1650 },
                    [7] = { 820, 2500 },
                    [8] = { 670, 2250 },
                    [9] = { 560, 2050 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- .300 AAC BLACKOUT (MCX VIRTUS / SBR)
    --------------------------------------------------------------------
    ["300BLK-GSW"] = {
        plain_text_medical = ".300 AAC Blackout Gunshot Wound",
        EffectSettings = {
            -- Supersonic duty loads behave between 5.56 and 7.62×39; deeper than 5.56.
            Blackout = {
                Enabled = true,
                Odds = 9,
                Times = {
                    [0] = { 7, 22 },
                    [1] = { 5, 16 },
                    [2] = { 4, 12 },
                    [3] = { 3, 10 },
                    [4] = { 0, 3 },
                    [5] = { 0, 2 },
                    [6] = { 0, 1 },
                    [7] = { 0, 3 },
                    [8] = { 0, 2 },
                    [9] = { 0, 1 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 2.8,
                InternalChange = 1.8,
                Normal = {
                    [0] = { 22, 1150, 7, 5 },
                    [1] = { 19, 1350, 5, 6 },
                    [2] = { 17, 1650, 6, 4 },
                    [3] = { 15, 1850, 7, 3 },
                    [4] = { 11, 2150, 10, 9 },
                    [5] = { 10, 2450, 12, 11 },
                    [6] = { 8, 2900, 16, 14 },
                    [7] = { 13, 1850, 8, 6 },
                    [8] = { 11, 2150, 11, 9 },
                    [9] = { 9, 2550, 14, 12 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 40,
                Times = {
                    [0] = { 70, 170 },
                    [1] = { 80, 180 },
                    [2] = { 100, 230 },
                    [3] = { 100, 230 },
                    [4] = { 120, 260 },
                    [5] = { 110, 250 },
                    [6] = { 80, 200 },
                    [7] = { 130, 280 },
                    [8] = { 120, 270 },
                    [9] = { 90, 220 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 32,
                Times = {
                    [0] = { 17, 62 },
                    [1] = { 10, 30 },
                    [2] = { 8, 24 },
                    [3] = { 6, 22 },
                    [4] = { 2, 9 },
                    [5] = { 2, 8 },
                    [6] = { 1, 3 },
                    [7] = { 2, 9 },
                    [8] = { 2, 8 },
                    [9] = { 1, 3 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 155, [1] = 70, [2] = 56, [3] = 47, [4] = 36, [5] = 32, [6] = 26, [7] = 39, [8] = 34, [9] = 28 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 6,
                Times = {
                    [0] = { 700, 1700 },
                    [1] = { 560, 1350 },
                    [2] = { 490, 1250 },
                    [3] = { 420, 1150 },
                    [4] = { 320, 950 },
                    [5] = { 260, 830 },
                    [6] = { 200, 700 },
                    [7] = { 380, 1000 },
                    [8] = { 320, 950 },
                    [9] = { 260, 830 }
                }
            },
            Shock = { Enabled = true, Odds = 21, Intensity = 0.44 },
            TBI = {
                Enabled = true,
                Odds = 68,
                Times = { [0] = 78, [1] = 42, [2] = 34, [3] = 29, [4] = 20, [5] = 17, [6] = 13, [7] = 24, [8] = 20, [9] = 17 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 2100, 6800 },
                    [1] = { 1600, 5400 },
                    [2] = { 1400, 4500 },
                    [3] = { 1200, 4000 },
                    [4] = { 950, 3400 },
                    [5] = { 850, 3200 },
                    [6] = { 680, 2600 },
                    [7] = { 1200, 4000 },
                    [8] = { 950, 3400 },
                    [9] = { 850, 3200 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- .277 FURY / 6.8×51 (MCX SPEAR)
    --------------------------------------------------------------------
    ["277FURY-GSW"] = {
        plain_text_medical = ".277 Fury (6.8×51mm) Gunshot Wound",
        EffectSettings = {
            -- Hybrid pressure cartridge: terminally close to 7.62 NATO with slightly higher energy.
            Blackout = {
                Enabled = true,
                Odds = 8,
                Times = {
                    [0] = { 8, 24 },
                    [1] = { 6, 18 },
                    [2] = { 5, 14 },
                    [3] = { 4, 12 },
                    [4] = { 0, 4 },
                    [5] = { 0, 3 },
                    [6] = { 0, 2 },
                    [7] = { 0, 4 },
                    [8] = { 0, 3 },
                    [9] = { 0, 2 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 2.4,
                InternalChange = 1.5,
                Normal = {
                    [0] = { 25, 1080, 6, 4 },
                    [1] = { 21, 1280, 5, 5 },
                    [2] = { 20, 1450, 5, 3 },
                    [3] = { 18, 1650, 6, 3 },
                    [4] = { 14, 1950, 9, 8 },
                    [5] = { 12, 2250, 11, 10 },
                    [6] = { 10, 2600, 15, 13 },
                    [7] = { 16, 1650, 7, 5 },
                    [8] = { 14, 1950, 10, 8 },
                    [9] = { 11, 2350, 13, 10 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 46,
                Times = {
                    [0] = { 85, 195 },
                    [1] = { 95, 205 },
                    [2] = { 115, 255 },
                    [3] = { 115, 255 },
                    [4] = { 135, 285 },
                    [5] = { 125, 275 },
                    [6] = { 95, 225 },
                    [7] = { 145, 305 },
                    [8] = { 135, 295 },
                    [9] = { 105, 245 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 36,
                Times = {
                    [0] = { 19, 68 },
                    [1] = { 11, 32 },
                    [2] = { 9, 25 },
                    [3] = { 7, 23 },
                    [4] = { 3, 10 },
                    [5] = { 2, 9 },
                    [6] = { 1, 4 },
                    [7] = { 3, 10 },
                    [8] = { 2, 9 },
                    [9] = { 1, 4 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 178, [1] = 82, [2] = 65, [3] = 56, [4] = 44, [5] = 38, [6] = 32, [7] = 48, [8] = 42, [9] = 34 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 5,
                Times = {
                    [0] = { 780, 1850 },
                    [1] = { 620, 1550 },
                    [2] = { 540, 1450 },
                    [3] = { 480, 1300 },
                    [4] = { 360, 1050 },
                    [5] = { 280, 940 },
                    [6] = { 210, 760 },
                    [7] = { 440, 1150 },
                    [8] = { 360, 1050 },
                    [9] = { 280, 940 }
                }
            },
            Shock = { Enabled = true, Odds = 19, Intensity = 0.5 },
            TBI = {
                Enabled = true,
                Odds = 72,
                Times = { [0] = 88, [1] = 47, [2] = 38, [3] = 33, [4] = 24, [5] = 19, [6] = 15, [7] = 27, [8] = 23, [9] = 19 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 2200, 7000 },
                    [1] = { 1650, 5500 },
                    [2] = { 1450, 4650 },
                    [3] = { 1250, 4100 },
                    [4] = { 1000, 3500 },
                    [5] = { 900, 3200 },
                    [6] = { 720, 2600 },
                    [7] = { 1250, 4100 },
                    [8] = { 1000, 3500 },
                    [9] = { 900, 3200 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- .300 WINCHESTER MAGNUM (REM 700 PSR)
    --------------------------------------------------------------------
    ["300WM-GSW"] = {
        plain_text_medical = ".300 Winchester Magnum Gunshot Wound",
        EffectSettings = {
            -- Magnum precision round; heavier than 7.62/.277, below .338 LM.
            Blackout = {
                Enabled = true,
                Odds = 6,
                Times = {
                    [0] = { 10, 30 },
                    [1] = { 8, 24 },
                    [2] = { 6, 20 },
                    [3] = { 5, 16 },
                    [4] = { 2, 8 },
                    [5] = { 2, 7 },
                    [6] = { 1, 5 },
                    [7] = { 2, 8 },
                    [8] = { 2, 7 },
                    [9] = { 1, 5 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 2.2,
                InternalChange = 1.4,
                Normal = {
                    [0] = { 28, 1000, 5, 3 },
                    [1] = { 24, 1150, 4, 4 },
                    [2] = { 22, 1300, 5, 3 },
                    [3] = { 20, 1500, 6, 2 },
                    [4] = { 15, 1800, 8, 7 },
                    [5] = { 13, 2100, 10, 9 },
                    [6] = { 11, 2400, 14, 12 },
                    [7] = { 18, 1500, 7, 4 },
                    [8] = { 15, 1800, 9, 7 },
                    [9] = { 12, 2200, 12, 10 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 50,
                Times = {
                    [0] = { 95, 210 },
                    [1] = { 105, 220 },
                    [2] = { 125, 270 },
                    [3] = { 125, 270 },
                    [4] = { 145, 300 },
                    [5] = { 135, 290 },
                    [6] = { 100, 230 },
                    [7] = { 155, 320 },
                    [8] = { 145, 310 },
                    [9] = { 110, 250 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 38,
                Times = {
                    [0] = { 20, 72 },
                    [1] = { 12, 34 },
                    [2] = { 10, 27 },
                    [3] = { 8, 25 },
                    [4] = { 3, 11 },
                    [5] = { 3, 10 },
                    [6] = { 1, 4 },
                    [7] = { 3, 11 },
                    [8] = { 3, 10 },
                    [9] = { 1, 4 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 190, [1] = 88, [2] = 70, [3] = 60, [4] = 47, [5] = 41, [6] = 34, [7] = 51, [8] = 45, [9] = 36 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 4,
                Times = {
                    [0] = { 850, 2000 },
                    [1] = { 680, 1700 },
                    [2] = { 600, 1600 },
                    [3] = { 540, 1450 },
                    [4] = { 400, 1150 },
                    [5] = { 320, 1000 },
                    [6] = { 240, 820 },
                    [7] = { 480, 1250 },
                    [8] = { 400, 1150 },
                    [9] = { 320, 1000 }
                }
            },
            Shock = { Enabled = true, Odds = 17, Intensity = 0.58 },
            TBI = {
                Enabled = true,
                Odds = 75,
                Times = { [0] = 95, [1] = 50, [2] = 40, [3] = 35, [4] = 25, [5] = 21, [6] = 16, [7] = 29, [8] = 24, [9] = 20 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 2400, 7600 },
                    [1] = { 1750, 5800 },
                    [2] = { 1550, 5000 },
                    [3] = { 1350, 4400 },
                    [4] = { 1100, 3800 },
                    [5] = { 1000, 3500 },
                    [6] = { 780, 2900 },
                    [7] = { 1350, 4400 },
                    [8] = { 1100, 3800 },
                    [9] = { 1000, 3500 }
                }
            }
        }
    },

    --------------------------------------------------------------------
    -- .338 LAPUA MAGNUM (MRAD)
    --------------------------------------------------------------------
    ["338LM-GSW"] = {
        plain_text_medical = ".338 Lapua Magnum Gunshot Wound",
        EffectSettings = {
            -- Heavy precision/anti-materiel role; below .50 BMG but markedly higher than .300 WM.
            Blackout = {
                Enabled = true,
                Odds = 5,
                Times = {
                    [0] = { 12, 36 },
                    [1] = { 10, 30 },
                    [2] = { 8, 26 },
                    [3] = { 7, 22 },
                    [4] = { 3, 12 },
                    [5] = { 3, 11 },
                    [6] = { 2, 8 },
                    [7] = { 3, 12 },
                    [8] = { 3, 11 },
                    [9] = { 2, 8 }
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArtieralDivider = 2.0,
                InternalChange = 1.3,
                Normal = {
                    [0] = { 32, 900, 4, 2 },
                    [1] = { 28, 1050, 4, 3 },
                    [2] = { 25, 1200, 4, 2 },
                    [3] = { 23, 1350, 5, 2 },
                    [4] = { 17, 1650, 7, 6 },
                    [5] = { 15, 1950, 9, 8 },
                    [6] = { 13, 2250, 12, 10 },
                    [7] = { 20, 1400, 6, 3 },
                    [8] = { 17, 1650, 8, 6 },
                    [9] = { 14, 2000, 11, 9 }
                }
            },
            BoneFracture = {
                Enabled = true,
                Odds = 55,
                Times = {
                    [0] = { 110, 240 },
                    [1] = { 120, 250 },
                    [2] = { 140, 300 },
                    [3] = { 140, 300 },
                    [4] = { 160, 330 },
                    [5] = { 150, 320 },
                    [6] = { 110, 250 },
                    [7] = { 170, 340 },
                    [8] = { 160, 330 },
                    [9] = { 120, 270 }
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 40,
                Times = {
                    [0] = { 22, 80 },
                    [1] = { 13, 36 },
                    [2] = { 11, 30 },
                    [3] = { 9, 28 },
                    [4] = { 4, 12 },
                    [5] = { 3, 11 },
                    [6] = { 1, 5 },
                    [7] = { 4, 12 },
                    [8] = { 3, 11 },
                    [9] = { 1, 5 }
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = { [0] = 210, [1] = 100, [2] = 80, [3] = 68, [4] = 52, [5] = 46, [6] = 38, [7] = 58, [8] = 50, [9] = 40 }
            },
            Ragdoll = {
                Enabled = true,
                Odds = 3,
                Times = {
                    [0] = { 950, 2200 },
                    [1] = { 760, 1900 },
                    [2] = { 680, 1750 },
                    [3] = { 610, 1600 },
                    [4] = { 460, 1250 },
                    [5] = { 380, 1100 },
                    [6] = { 280, 900 },
                    [7] = { 540, 1350 },
                    [8] = { 460, 1250 },
                    [9] = { 380, 1100 }
                }
            },
            Shock = { Enabled = true, Odds = 16, Intensity = 0.65 },
            TBI = {
                Enabled = true,
                Odds = 78,
                Times = { [0] = 105, [1] = 55, [2] = 44, [3] = 38, [4] = 28, [5] = 24, [6] = 18, [7] = 32, [8] = 27, [9] = 22 }
            },
            TunnelVision = {
                Enabled = true,
                Times = {
                    [0] = { 2600, 8400 },
                    [1] = { 1900, 6200 },
                    [2] = { 1700, 5400 },
                    [3] = { 1500, 4800 },
                    [4] = { 1200, 4200 },
                    [5] = { 1100, 3800 },
                    [6] = { 850, 3200 },
                    [7] = { 1500, 4800 },
                    [8] = { 1200, 4200 },
                    [9] = { 1100, 3800 }
                }
            }
        }
    },
}
