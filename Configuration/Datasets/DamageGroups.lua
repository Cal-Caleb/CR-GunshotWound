---@diagnostic disable: err-nonstandard-symbol

Wounds = {
    ["electrical"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true,    -- Electrical shock can cause loss of consciousness.
                Odds = 15,         -- Moderate chance, depends on voltage/duration IRL.
                Times = {          -- Duration of unconsciousness (minutes, without treatment).
                    [0] = { 2, 8 }, -- Head (indirect effect)
                    [1] = { 2, 8 }, -- Neck (indirect effect)
                    [2] = { 3, 10 }, -- Upper Chest (heart proximity)
                    [3] = { 3, 10 }, -- Lower Chest (heart proximity)
                    [4] = { 1, 5 }, -- Upper Arms
                    [5] = { 1, 5 }, -- Lower Arms
                    [6] = { 1, 4 }, -- Hands (common entry/exit point)
                    [7] = { 1, 5 }, -- Upper Legs
                    [8] = { 1, 5 }, -- Lower Legs
                    [9] = { 1, 4 } -- Unknown/Feet (common entry/exit point)
                }
            },
            Bleedout = {
                Enabled = false, -- Typically causes burns, not external bleeding unless severe tissue damage occurs. Internal bleeding is rare.
            },
            BoneFracture = {
                Enabled = true,       -- Severe muscle contractions can cause fractures.
                Odds = 40,            -- Relatively uncommon unless very high voltage or fall occurs.
                Times = {             -- Natural healing time (minutes, without treatment).
                    [0] = { 60, 120 }, -- Head (usually from fall)
                    [1] = { 90, 180 }, -- Neck (usually from fall)
                    [2] = { 120, 240 }, -- Upper Chest (spasms/fall)
                    [3] = { 120, 240 }, -- Lower Chest (spasms/fall)
                    [4] = { 100, 200 }, -- Upper Arms
                    [5] = { 100, 200 }, -- Lower Arms
                    [6] = { 80, 160 }, -- Hands
                    [7] = { 120, 240 }, -- Upper Legs
                    [8] = { 120, 240 }, -- Lower Legs
                    [9] = { 100, 200 } -- Unknown/Feet
                }
            },
            Concussion = {
                Enabled = true,     -- Can result from the shock itself or a fall.
                Odds = 20,          -- Moderate chance.
                Times = {           -- Natural recovery time (minutes, without treatment).
                    [0] = { 15, 45 }, -- Head
                    [1] = { 10, 30 }, -- Neck
                    [2] = { 10, 25 }, -- Upper Chest
                    [3] = { 10, 25 }, -- Lower Chest
                    [4] = { 5, 15 }, -- Upper Arms
                    [5] = { 5, 15 }, -- Lower Arms
                    [6] = { 5, 10 }, -- Hands
                    [7] = { 5, 15 }, -- Upper Legs
                    [8] = { 5, 15 }, -- Lower Legs
                    [9] = { 5, 10 } -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true, -- Represents burns and tissue damage.
                Odds = 1,       -- Damage is guaranteed.
                Amounts = {     -- Damage amount (adjust based on game health system).
                    [0] = 15,   -- Head (indirect)
                    [1] = 20,   -- Neck (indirect)
                    [2] = 35,   -- Upper Chest (path through torso)
                    [3] = 30,   -- Lower Chest (path through torso)
                    [4] = 25,   -- Upper Arms (entry/exit path)
                    [5] = 20,   -- Lower Arms (entry/exit path)
                    [6] = 18,   -- Hands (common entry/exit)
                    [7] = 25,   -- Upper Legs (entry/exit path)
                    [8] = 20,   -- Lower Legs (entry/exit path)
                    [9] = 18    -- Unknown/Feet (common entry/exit)
                },
            },
            Ragdoll = {
                Enabled = true,          -- Muscle spasms cause ragdoll.
                Odds = 2,                -- High chance of immediate incapacitation/spasm.
                Times = {                -- Duration of ragdoll (milliseconds).
                    [0] = { 4000, 8000 }, -- Head
                    [1] = { 4000, 8000 }, -- Neck
                    [2] = { 5000, 10000 }, -- Upper Chest
                    [3] = { 5000, 10000 }, -- Lower Chest
                    [4] = { 3000, 6000 }, -- Upper Arms
                    [5] = { 3000, 6000 }, -- Lower Arms
                    [6] = { 2500, 5000 }, -- Hands
                    [7] = { 3000, 6000 }, -- Upper Legs
                    [8] = { 3000, 6000 }, -- Lower Legs
                    [9] = { 2500, 5000 } -- Unknown/Feet
                }
            },
            Shock = {           -- Represents cardiovascular/neurological shock.
                Enabled = true,
                Odds = 5,       -- High chance.
                Intensity = 0.7 -- Significant shock effect.
            },
            TBI = {
                Enabled = true, -- Neurological damage is possible.
                Odds = 30,      -- Moderate chance depending on severity.
                Times = {       -- Duration of severe symptoms (seconds).
                    [0] = 45,   -- Head
                    [1] = 40,   -- Neck
                    [2] = 35,   -- Upper Chest
                    [3] = 35,   -- Lower Chest
                    [4] = 20,   -- Upper Arms
                    [5] = 20,   -- Lower Arms
                    [6] = 15,   -- Hands
                    [7] = 20,   -- Upper Legs
                    [8] = 20,   -- Lower Legs
                    [9] = 15    -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,          -- Common symptom.
                Times = {                -- Duration (milliseconds).
                    [0] = { 3000, 8000 }, -- Head
                    [1] = { 3000, 8000 }, -- Neck
                    [2] = { 4000, 10000 }, -- Upper Chest
                    [3] = { 4000, 10000 }, -- Lower Chest
                    [4] = { 2000, 6000 }, -- Upper Arms
                    [5] = { 2000, 6000 }, -- Lower Arms
                    [6] = { 1500, 5000 }, -- Hands
                    [7] = { 2000, 6000 }, -- Upper Legs
                    [8] = { 2000, 6000 }, -- Lower Legs
                    [9] = { 1500, 5000 } -- Unknown/Feet
                }
            },
            Respiratory = {
                Enabled = true,
                PneumothoraxChance = {
                    [BoneGroups.Neck.Id] = 0.05,
                    [BoneGroups.UpperThorax.Id] = 0.12,
                    [BoneGroups.LowerThorax.Id] = 0.08,
                    Default = 0.0
                },
                DurationSeconds = {
                    [BoneGroups.UpperThorax.Id] = { 25, 70 },
                    [BoneGroups.LowerThorax.Id] = { 20, 50 },
                    Default = { 15, 25 }
                },
                MoveRate = { [BoneGroups.UpperThorax.Id] = 0.85, Default = 0.9 },
                GaspEveryMS = { [BoneGroups.UpperThorax.Id] = 2600, Default = 3200 },
                EscalateArrestChance = { [BoneGroups.UpperThorax.Id] = 0.004, Default = 0.0 }
            },

            CardiacArrest = {
                Enabled = true,
                -- electrical dysrhythmias: higher around chest/neck
                Chance = {
                    [BoneGroups.UpperThorax.Id] = 0.10,
                    [BoneGroups.LowerThorax.Id] = 0.06,
                    [BoneGroups.Neck.Id]        = 0.07,
                    Default                     = 0.01
                }
            },

            Pain = {
                Enabled = true,
                PainAdd = {
                    [BoneGroups.Hand.Id or BoneGroups.Wrist_Hand.Id] = 10,
                    [BoneGroups.Forearm.Id] = 12,
                    [BoneGroups.UpperArm.Id] = 14,
                    [BoneGroups.UpperThorax.Id] = 16,
                    [BoneGroups.LowerThorax.Id] = 14,
                    Default = 8
                }
            },

            Tinnitus = {
                Enabled = true,
                Chance = { [BoneGroups.Head.Id] = 0.25, Default = 0.10 },
                DurationMS = { [BoneGroups.Head.Id] = { 8000, 12000 }, Default = { 5000, 9000 } }
            },
        }
    },

    ["minor-blunt"] = { -- e.g., Fist fight, minor fall, bumping into things hard.
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 50,        -- Low chance unless hit hard in the head.
                Times = {         -- Duration (minutes, without treatment).
                    [0] = { 1, 3 }, -- Head
                    [1] = { 0, 1 }, -- Neck (unlikely)
                    [2] = { 0, 0 }, -- Upper Chest (very unlikely)
                    [3] = { 0, 0 }, -- Lower Chest (very unlikely)
                    [4] = { 0, 0 }, -- Upper Arms
                    [5] = { 0, 0 }, -- Lower Arms
                    [6] = { 0, 0 }, -- Hands
                    [7] = { 0, 0 }, -- Upper Legs
                    [8] = { 0, 0 }, -- Lower Legs
                    [9] = { 0, 0 } -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,                 -- Minor cuts/scrapes possible, minor internal bruising.
                Odds = 25,                      -- Low chance of significant bleeding.
                ArtieralDivider = 10,           -- Arterial bleed extremely unlikely.
                InternalChange = 5,             -- Internal bleed very minor/slow.
                Normal = {                      -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds }
                    [0] = { 1, 5000, 100, 50 }, -- Head (scalp bleeds easily, but minor amount)
                    [1] = { 1, 8000, 200, 100 }, -- Neck
                    [2] = { 1, 10000, 250, 80 }, -- Upper Chest
                    [3] = { 1, 10000, 300, 70 }, -- Lower Chest
                    [4] = { 1, 12000, 400, 100 }, -- Upper Arms
                    [5] = { 1, 12000, 400, 100 }, -- Lower Arms
                    [6] = { 1, 10000, 400, 100 }, -- Hands (scrapes)
                    [7] = { 1, 12000, 400, 100 }, -- Upper Legs
                    [8] = { 1, 12000, 400, 100 }, -- Lower Legs
                    [9] = { 1, 10000, 400, 100 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,
                Odds = 100,         -- Very unlikely from minor blunt force unless specific weak point hit (e.g., finger).
                Times = {           -- Natural healing time (minutes, without treatment). Significantly increased.
                    [0] = { 0, 0 }, -- Head (skull fracture very unlikely)
                    [1] = { 0, 0 }, -- Neck
                    [2] = { 15, 30 }, -- Upper Chest (maybe cracked rib if unlucky)
                    [3] = { 15, 30 }, -- Lower Chest (maybe cracked rib if unlucky)
                    [4] = { 10, 20 }, -- Upper Arms
                    [5] = { 10, 20 }, -- Lower Arms
                    [6] = { 20, 40 }, -- Hands (fingers potentially)
                    [7] = { 10, 20 }, -- Upper Legs
                    [8] = { 10, 20 }, -- Lower Legs
                    [9] = { 15, 30 } -- Unknown/Feet (toes potentially)
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 40,         -- Low chance, primarily from head impact.
                Times = {          -- Natural recovery time (minutes, without treatment). Increased.
                    [0] = { 5, 15 }, -- Head
                    [1] = { 2, 10 }, -- Neck (whiplash effect)
                    [2] = { 1, 5 }, -- Upper Chest (indirect)
                    [3] = { 1, 5 }, -- Lower Chest (indirect)
                    [4] = { 0, 0 }, -- Upper Arms
                    [5] = { 0, 0 }, -- Lower Arms
                    [6] = { 0, 0 }, -- Hands
                    [7] = { 0, 0 }, -- Upper Legs
                    [8] = { 0, 0 }, -- Lower Legs
                    [9] = { 0, 0 } -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true, -- Bruising, minor pain.
                Odds = 1,       -- Damage is guaranteed.
                Amounts = {     -- Damage amount. Reduced.
                    [0] = 5,    -- Head
                    [1] = 3,    -- Neck
                    [2] = 2,    -- Upper Chest
                    [3] = 2,    -- Lower Chest
                    [4] = 1,    -- Upper Arms
                    [5] = 1,    -- Lower Arms
                    [6] = 1,    -- Hands
                    [7] = 1,    -- Upper Legs
                    [8] = 1,    -- Lower Legs
                    [9] = 1     -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = true,       -- Stumble/brief fall.
                Odds = 10,            -- Moderate chance of being knocked off balance briefly.
                Times = {             -- Duration (milliseconds). Reduced.
                    [0] = { 300, 800 }, -- Head
                    [1] = { 200, 600 }, -- Neck
                    [2] = { 200, 500 }, -- Upper Chest
                    [3] = { 200, 500 }, -- Lower Chest
                    [4] = { 100, 400 }, -- Upper Arms
                    [5] = { 100, 300 }, -- Lower Arms
                    [6] = { 50, 200 }, -- Hands
                    [7] = { 150, 450 }, -- Upper Legs
                    [8] = { 100, 400 }, -- Lower Legs
                    [9] = { 100, 300 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 100,      -- Very low chance of clinical shock.
                Intensity = 0.05 -- Minimal effect.
            },
            TBI = {
                Enabled = false, -- Extremely unlikely from minor blunt trauma.
            },
            TunnelVision = {
                Enabled = true,        -- Brief visual disturbance possible from head hit.
                Times = {              -- Duration (milliseconds). Reduced.
                    [0] = { 500, 1500 }, -- Head
                    [1] = { 300, 1000 }, -- Neck
                    [2] = { 200, 800 }, -- Upper Chest
                    [3] = { 200, 800 }, -- Lower Chest
                    [4] = { 100, 500 }, -- Upper Arms
                    [5] = { 100, 400 }, -- Lower Arms
                    [6] = { 50, 300 }, -- Hands
                    [7] = { 100, 500 }, -- Upper Legs
                    [8] = { 100, 400 }, -- Lower Legs
                    [9] = { 50, 300 }  -- Unknown/Feet
                }
            }
        }
    },

    ["mid-blunt"] = { -- e.g., Baseball bat hit (moderate), significant fall, car crash (moderate speed).
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 15,         -- Moderate chance, especially head/chest.
                Times = {          -- Duration (minutes, without treatment). Increased.
                    [0] = { 3, 10 }, -- Head
                    [1] = { 2, 8 }, -- Neck
                    [2] = { 2, 6 }, -- Upper Chest
                    [3] = { 1, 5 }, -- Lower Chest
                    [4] = { 0, 2 }, -- Upper Arms
                    [5] = { 0, 1 }, -- Lower Arms
                    [6] = { 0, 0 }, -- Hands
                    [7] = { 0, 1 }, -- Upper Legs
                    [8] = { 0, 1 }, -- Lower Legs
                    [9] = { 0, 0 } -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,               -- Lacerations possible, moderate internal bleeding/bruising.
                Odds = 8,                     -- Moderate chance of noteworthy bleeding.
                ArtieralDivider = 8,          -- Arterial bleed still unlikely but possible with deep laceration.
                InternalChange = 3,           -- Moderate internal bleed potential.
                Normal = {                    -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds }
                    [0] = { 5, 3000, 50, 20 }, -- Head
                    [1] = { 4, 4000, 80, 30 }, -- Neck
                    [2] = { 3, 5000, 100, 15 }, -- Upper Chest
                    [3] = { 3, 5000, 120, 10 }, -- Lower Chest
                    [4] = { 2, 6000, 150, 25 }, -- Upper Arms
                    [5] = { 2, 7000, 180, 30 }, -- Lower Arms
                    [6] = { 1, 8000, 200, 40 }, -- Hands
                    [7] = { 2, 6000, 150, 25 }, -- Upper Legs
                    [8] = { 2, 7000, 180, 30 }, -- Lower Legs
                    [9] = { 1, 8000, 200, 40 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,
                Odds = 10,            -- Moderate chance, especially ribs, arms, legs, collarbone.
                Times = {             -- Natural healing time (minutes, without treatment). Increased significantly.
                    [0] = { 30, 90 }, -- Head (skull fracture possible)
                    [1] = { 45, 120 }, -- Neck (possible, serious)
                    [2] = { 60, 180 }, -- Upper Chest (ribs, clavicle)
                    [3] = { 60, 180 }, -- Lower Chest (ribs)
                    [4] = { 80, 200 }, -- Upper Arms (humerus)
                    [5] = { 80, 200 }, -- Lower Arms (radius/ulna)
                    [6] = { 40, 100 }, -- Hands
                    [7] = { 100, 240 }, -- Upper Legs (femur - less likely than arms/ribs unless severe)
                    [8] = { 100, 240 }, -- Lower Legs (tibia/fibula)
                    [9] = { 50, 120 } -- Unknown/Feet
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 10,          -- Good chance, especially from head/chest impact.
                Times = {           -- Natural recovery time (minutes, without treatment). Increased.
                    [0] = { 15, 60 }, -- Head
                    [1] = { 10, 45 }, -- Neck
                    [2] = { 10, 30 }, -- Upper Chest
                    [3] = { 5, 25 }, -- Lower Chest
                    [4] = { 2, 10 }, -- Upper Arms
                    [5] = { 1, 8 }, -- Lower Arms
                    [6] = { 0, 5 }, -- Hands
                    [7] = { 1, 8 }, -- Upper Legs
                    [8] = { 1, 8 }, -- Lower Legs
                    [9] = { 0, 5 }  -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true, -- Significant pain, tissue damage.
                Odds = 1,       -- Damage guaranteed.
                Amounts = {     -- Damage amount. Increased.
                    [0] = 25,   -- Head
                    [1] = 18,   -- Neck
                    [2] = 15,   -- Upper Chest
                    [3] = 12,   -- Lower Chest
                    [4] = 10,   -- Upper Arms
                    [5] = 8,    -- Lower Arms
                    [6] = 6,    -- Hands
                    [7] = 10,   -- Upper Legs
                    [8] = 8,    -- Lower Legs
                    [9] = 6     -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = true,         -- Likely to be knocked down.
                Odds = 3,               -- High chance.
                Times = {               -- Duration (milliseconds). Increased.
                    [0] = { 1000, 2500 }, -- Head
                    [1] = { 800, 2000 }, -- Neck
                    [2] = { 800, 1800 }, -- Upper Chest
                    [3] = { 800, 1800 }, -- Lower Chest
                    [4] = { 600, 1500 }, -- Upper Arms
                    [5] = { 500, 1200 }, -- Lower Arms
                    [6] = { 400, 1000 }, -- Hands
                    [7] = { 700, 1600 }, -- Upper Legs
                    [8] = { 600, 1400 }, -- Lower Legs
                    [9] = { 500, 1100 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 20,      -- Moderate chance of shock.
                Intensity = 0.3 -- Noticeable shock effect.
            },
            TBI = {
                Enabled = true,
                Odds = 30,    -- Moderate chance, especially head/severe chest impact.
                Times = {     -- Duration of severe symptoms (seconds). Increased.
                    [0] = 60, -- Head
                    [1] = 45, -- Neck
                    [2] = 30, -- Upper Chest
                    [3] = 25, -- Lower Chest
                    [4] = 15, -- Upper Arms
                    [5] = 10, -- Lower Arms
                    [6] = 5,  -- Hands
                    [7] = 15, -- Upper Legs
                    [8] = 10, -- Lower Legs
                    [9] = 5   -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,         -- Likely, especially with concussion/shock.
                Times = {               -- Duration (milliseconds). Increased.
                    [0] = { 2000, 6000 }, -- Head
                    [1] = { 1500, 5000 }, -- Neck
                    [2] = { 1500, 4500 }, -- Upper Chest
                    [3] = { 1200, 4000 }, -- Lower Chest
                    [4] = { 1000, 3000 }, -- Upper Arms
                    [5] = { 800, 2500 }, -- Lower Arms
                    [6] = { 600, 2000 }, -- Hands
                    [7] = { 1000, 3000 }, -- Upper Legs
                    [8] = { 800, 2500 }, -- Lower Legs
                    [9] = { 600, 2000 } -- Unknown/Feet
                }
            }
        }
    },

    ["heavy-blunt"] = { -- e.g., Sledgehammer hit, major fall, high-speed car crash, explosion proximity (blast wave).
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 3,           -- High chance of unconsciousness.
                Times = {           -- Duration (minutes, without treatment). Increased significantly.
                    [0] = { 10, 30 }, -- Head
                    [1] = { 8, 25 }, -- Neck
                    [2] = { 5, 20 }, -- Upper Chest
                    [3] = { 5, 15 }, -- Lower Chest
                    [4] = { 2, 10 }, -- Upper Arms
                    [5] = { 1, 8 }, -- Lower Arms
                    [6] = { 0, 5 }, -- Hands
                    [7] = { 2, 10 }, -- Upper Legs
                    [8] = { 1, 8 }, -- Lower Legs
                    [9] = { 0, 5 }  -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,               -- Significant internal bleeding likely, major lacerations possible.
                Odds = 2,                     -- High chance of severe bleeding (often internal).
                ArtieralDivider = 6,          -- Arterial rupture possible from severe trauma/fractures.
                InternalChange = 1.5,         -- Severe internal bleeding potential (faster/more volume).
                Normal = {                    -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds }
                    [0] = { 15, 1500, 20, 5 }, -- Head (internal)
                    [1] = { 12, 2000, 30, 8 }, -- Neck (internal/external)
                    [2] = { 10, 2500, 40, 3 }, -- Upper Chest (major internal)
                    [3] = { 10, 2500, 50, 2 }, -- Lower Chest (major internal)
                    [4] = { 8, 3000, 60, 10 }, -- Upper Arms (internal/compartment syndrome)
                    [5] = { 6, 3500, 80, 15 }, -- Lower Arms
                    [6] = { 4, 4000, 100, 20 }, -- Hands (crush)
                    [7] = { 9, 2800, 50, 8 }, -- Upper Legs (major internal)
                    [8] = { 7, 3200, 70, 12 }, -- Lower Legs
                    [9] = { 5, 3800, 90, 18 } -- Unknown/Feet (crush)
                },
            },
            BoneFracture = {
                Enabled = true,
                Odds = 2,             -- Very high chance of fractures.
                Times = {             -- Natural healing time (minutes, without treatment). Very long.
                    [0] = { 90, 240 }, -- Head (skull fracture likely)
                    [1] = { 120, 300 }, -- Neck (very likely, severe)
                    [2] = { 180, 480 }, -- Upper Chest (multiple ribs, sternum, clavicle)
                    [3] = { 180, 480 }, -- Lower Chest (multiple ribs, potential pelvic involvement)
                    [4] = { 200, 500 }, -- Upper Arms
                    [5] = { 200, 500 }, -- Lower Arms
                    [6] = { 100, 300 }, -- Hands (crush)
                    [7] = { 240, 600 }, -- Upper Legs (femur fracture likely)
                    [8] = { 240, 600 }, -- Lower Legs
                    [9] = { 120, 360 } -- Unknown/Feet (crush)
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 2,            -- Almost guaranteed, severe.
                Times = {            -- Natural recovery time (minutes, without treatment). Long duration.
                    [0] = { 45, 120 }, -- Head
                    [1] = { 30, 90 }, -- Neck
                    [2] = { 20, 75 }, -- Upper Chest
                    [3] = { 15, 60 }, -- Lower Chest
                    [4] = { 10, 40 }, -- Upper Arms
                    [5] = { 8, 30 }, -- Lower Arms
                    [6] = { 5, 20 }, -- Hands
                    [7] = { 10, 40 }, -- Upper Legs
                    [8] = { 8, 30 }, -- Lower Legs
                    [9] = { 5, 20 }  -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true, -- Massive trauma.
                Odds = 1,       -- Damage guaranteed.
                Amounts = {     -- Damage amount. High.
                    [0] = 60,   -- Head
                    [1] = 45,   -- Neck
                    [2] = 40,   -- Upper Chest
                    [3] = 35,   -- Lower Chest
                    [4] = 30,   -- Upper Arms
                    [5] = 25,   -- Lower Arms
                    [6] = 20,   -- Hands
                    [7] = 30,   -- Upper Legs
                    [8] = 25,   -- Lower Legs
                    [9] = 20    -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = true,         -- Forceful ragdoll, thrown.
                Odds = 1,               -- Guaranteed.
                Times = {               -- Duration (milliseconds). Long duration.
                    [0] = { 3000, 6000 }, -- Head
                    [1] = { 2500, 5000 }, -- Neck
                    [2] = { 2500, 5000 }, -- Upper Chest
                    [3] = { 2500, 5000 }, -- Lower Chest
                    [4] = { 2000, 4000 }, -- Upper Arms
                    [5] = { 1800, 3600 }, -- Lower Arms
                    [6] = { 1500, 3000 }, -- Hands
                    [7] = { 2200, 4500 }, -- Upper Legs
                    [8] = { 2000, 4000 }, -- Lower Legs
                    [9] = { 1600, 3200 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 1,       -- Guaranteed severe shock.
                Intensity = 0.8 -- High intensity shock.
            },
            TBI = {
                Enabled = true,
                Odds = 5,      -- High probability of TBI.
                Times = {      -- Duration of severe symptoms (seconds). Increased significantly.
                    [0] = 180, -- Head
                    [1] = 150, -- Neck
                    [2] = 120, -- Upper Chest
                    [3] = 100, -- Lower Chest
                    [4] = 60,  -- Upper Arms
                    [5] = 50,  -- Lower Arms
                    [6] = 40,  -- Hands
                    [7] = 60,  -- Upper Legs
                    [8] = 50,  -- Lower Legs
                    [9] = 40   -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,          -- Severe and prolonged.
                Times = {                -- Duration (milliseconds). Increased significantly.
                    [0] = { 6000, 15000 }, -- Head
                    [1] = { 5000, 12000 }, -- Neck
                    [2] = { 4000, 10000 }, -- Upper Chest
                    [3] = { 4000, 9000 }, -- Lower Chest
                    [4] = { 3000, 7000 }, -- Upper Arms
                    [5] = { 2500, 6000 }, -- Lower Arms
                    [6] = { 2000, 5000 }, -- Hands
                    [7] = { 3000, 7000 }, -- Upper Legs
                    [8] = { 2500, 6000 }, -- Lower Legs
                    [9] = { 2000, 5000 } -- Unknown/Feet
                }
            }
        }
    },

    ["minor-sharp"] = { -- e.g., Paper cut, small knife nick, thorn scratch.
        EffectSettings = {
            Blackout = {
                Enabled = false, -- Extremely unlikely.
            },
            Bleedout = {
                Enabled = true,                -- Primary effect.
                Odds = 1,                      -- Guaranteed minor bleeding.
                ArtieralDivider = 15,          -- Arterial involvement impossible.
                InternalChange = 10,           -- No significant internal bleeding.
                Normal = {                     -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds }
                    [0] = { 1, 2000, 500, 500 }, -- Head (minor scalp cut)
                    [1] = { 1, 3000, 500, 500 }, -- Neck (superficial)
                    [2] = { 1, 4000, 500, 500 }, -- Upper Chest
                    [3] = { 1, 4000, 500, 500 }, -- Lower Chest
                    [4] = { 1, 5000, 500, 500 }, -- Upper Arms
                    [5] = { 1, 5000, 500, 500 }, -- Lower Arms
                    [6] = { 2, 3000, 500, 500 }, -- Hands (papercuts bleed!)
                    [7] = { 1, 5000, 500, 500 }, -- Upper Legs
                    [8] = { 1, 5000, 500, 500 }, -- Lower Legs
                    [9] = { 1, 4000, 500, 500 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = false, -- Impossible.
            },
            Concussion = {
                Enabled = false, -- Impossible.
            },
            Damage = {
                Enabled = true, -- Minor pain/sting.
                Odds = 1,
                Amounts = {     -- Minimal damage.
                    [0] = 1,    -- Head
                    [1] = 1,    -- Neck
                    [2] = 1,    -- Upper Chest
                    [3] = 1,    -- Lower Chest
                    [4] = 1,    -- Upper Arms
                    [5] = 1,    -- Lower Arms
                    [6] = 1,    -- Hands
                    [7] = 1,    -- Upper Legs
                    [8] = 1,    -- Lower Legs
                    [9] = 1     -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = false, -- No ragdoll from a paper cut.
            },
            Shock = {
                Enabled = false, -- No clinical shock.
            },
            TBI = {
                Enabled = false, -- Impossible.
            },
            TunnelVision = {
                Enabled = false, -- Unlikely.
            }
        }
    },

    ["mid-sharp"] = { -- e.g., Moderate knife cut, deep laceration from broken glass.
        EffectSettings = {
            Blackout = {
                Enabled = true,   -- Possible from pain/rapid blood loss (rare).
                Odds = 60,        -- Low chance.
                Times = {         -- Duration (minutes, without treatment).
                    [0] = { 0, 2 }, -- Head
                    [1] = { 1, 5 }, -- Neck (carotid proximity)
                    [2] = { 0, 3 }, -- Upper Chest (major vessel proximity)
                    [3] = { 0, 2 }, -- Lower Chest
                    [4] = { 0, 2 }, -- Upper Arms (brachial artery)
                    [5] = { 0, 1 }, -- Lower Arms (radial/ulnar arteries)
                    [6] = { 0, 1 }, -- Hands
                    [7] = { 0, 3 }, -- Upper Legs (femoral artery)
                    [8] = { 0, 1 }, -- Lower Legs
                    [9] = { 0, 1 } -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,              -- Significant bleeding is the main concern.
                Odds = 1,                    -- Guaranteed significant bleeding.
                ArtieralDivider = 3,         -- Good chance of arterial involvement if deep enough in certain areas.
                InternalChange = 4,          -- Some internal bleeding if penetrates cavity.
                Normal = {                   -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds } - Increased rates/amounts
                    [0] = { 8, 1000, 15, 30 }, -- Head (deep scalp/facial)
                    [1] = { 15, 800, 5, 20 }, -- Neck (High risk)
                    [2] = { 12, 1200, 8, 10 }, -- Upper Chest (penetrating)
                    [3] = { 10, 1500, 12, 8 }, -- Lower Chest (penetrating)
                    [4] = { 10, 1000, 7, 25 }, -- Upper Arms (brachial)
                    [5] = { 8, 1200, 10, 30 }, -- Lower Arms (radial/ulnar)
                    [6] = { 6, 1500, 15, 40 }, -- Hands (deep cut)
                    [7] = { 18, 700, 4, 20 }, -- Upper Legs (femoral - VERY high risk)
                    [8] = { 9, 1100, 9, 28 }, -- Lower Legs
                    [9] = { 7, 1300, 14, 35 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,      -- Possible if hit bone with significant force (e.g., heavy cleaver).
                Odds = 50,           -- Low chance.
                Times = {            -- Natural healing time (minutes, without treatment).
                    [0] = { 20, 60 }, -- Head (chip fracture)
                    [1] = { 0, 0 },  -- Neck (unlikely)
                    [2] = { 30, 90 }, -- Upper Chest (rib chip)
                    [3] = { 30, 90 }, -- Lower Chest (rib chip)
                    [4] = { 40, 100 }, -- Upper Arms
                    [5] = { 40, 100 }, -- Lower Arms
                    [6] = { 30, 80 }, -- Hands
                    [7] = { 50, 120 }, -- Upper Legs
                    [8] = { 50, 120 }, -- Lower Legs
                    [9] = { 40, 90 } -- Unknown/Feet
                }
            },
            Concussion = {
                Enabled = false, -- Unlikely unless weapon used as blunt instrument or head struck secondarily.
            },
            Damage = {
                Enabled = true, -- Significant tissue damage.
                Odds = 1,
                Amounts = {     -- Increased damage values.
                    [0] = 15,   -- Head
                    [1] = 25,   -- Neck (critical area)
                    [2] = 20,   -- Upper Chest
                    [3] = 18,   -- Lower Chest
                    [4] = 12,   -- Upper Arms
                    [5] = 10,   -- Lower Arms
                    [6] = 8,    -- Hands
                    [7] = 15,   -- Upper Legs
                    [8] = 12,   -- Lower Legs
                    [9] = 10    -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = true,        -- Possible due to pain/shock.
                Odds = 8,              -- Moderate chance.
                Times = {              -- Duration (milliseconds). Moderate.
                    [0] = { 500, 1500 }, -- Head
                    [1] = { 800, 2000 }, -- Neck
                    [2] = { 700, 1800 }, -- Upper Chest
                    [3] = { 600, 1600 }, -- Lower Chest
                    [4] = { 500, 1400 }, -- Upper Arms
                    [5] = { 400, 1200 }, -- Lower Arms
                    [6] = { 300, 1000 }, -- Hands
                    [7] = { 700, 1800 }, -- Upper Legs
                    [8] = { 500, 1500 }, -- Lower Legs
                    [9] = { 400, 1300 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true, -- Possible due to blood loss/pain.
                Odds = 15,      -- Moderate chance.
                Intensity = 0.4 -- Moderate shock effect.
            },
            TBI = {
                Enabled = false, -- Unlikely unless head specifically targeted with severe force.
            },
            TunnelVision = {
                Enabled = true,         -- Likely due to pain/potential blood loss.
                Times = {               -- Duration (milliseconds). Moderate.
                    [0] = { 1500, 5000 }, -- Head
                    [1] = { 2000, 6000 }, -- Neck
                    [2] = { 1800, 5500 }, -- Upper Chest
                    [3] = { 1600, 5000 }, -- Lower Chest
                    [4] = { 1400, 4000 }, -- Upper Arms
                    [5] = { 1200, 3500 }, -- Lower Arms
                    [6] = { 1000, 3000 }, -- Hands
                    [7] = { 1800, 5500 }, -- Upper Legs
                    [8] = { 1500, 4500 }, -- Lower Legs
                    [9] = { 1200, 3800 } -- Unknown/Feet
                }
            }
        }
    },

    -- Note: Heavy Sharp (e.g., sword/axe deep wound) could be added, would be similar to mid-sharp but with higher damage, bleed rates, fracture chance, shock chance.

    ["small-explosive"] = { -- e.g., Grenade nearby, small pipe bomb. Includes blast wave and shrapnel effects.
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 2,          -- High chance from blast wave/trauma.
                Times = {          -- Duration (minutes, without treatment).
                    [0] = { 5, 20 }, -- Head
                    [1] = { 4, 18 }, -- Neck
                    [2] = { 4, 15 }, -- Upper Chest
                    [3] = { 3, 12 }, -- Lower Chest
                    [4] = { 2, 10 }, -- Upper Arms
                    [5] = { 2, 8 }, -- Lower Arms
                    [6] = { 1, 6 }, -- Hands
                    [7] = { 2, 10 }, -- Upper Legs
                    [8] = { 2, 8 }, -- Lower Legs
                    [9] = { 1, 6 } -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,              -- Shrapnel wounds + internal blast injuries.
                Odds = 1,                    -- Guaranteed bleeding.
                ArtieralDivider = 3,         -- High chance of arterial damage from shrapnel.
                InternalChange = 1.5,        -- High chance of internal bleeding from blast/shrapnel.
                Normal = {                   -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds } - High rates/multiple wounds simulated by rate.
                    [0] = { 25, 800, 5, 3 }, -- Head
                    [1] = { 20, 1000, 4, 4 }, -- Neck
                    [2] = { 18, 1200, 6, 2 }, -- Upper Chest
                    [3] = { 15, 1400, 8, 2 }, -- Lower Chest
                    [4] = { 12, 1600, 10, 5 }, -- Upper Arms
                    [5] = { 10, 1800, 12, 6 }, -- Lower Arms
                    [6] = { 8, 2000, 15, 8 }, -- Hands
                    [7] = { 14, 1500, 9, 4 }, -- Upper Legs
                    [8] = { 11, 1700, 11, 6 }, -- Lower Legs
                    [9] = { 9, 1900, 14, 7 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,       -- Blast wave + shrapnel impacts.
                Odds = 3,             -- High chance.
                Times = {             -- Natural healing time (minutes, without treatment). Long.
                    [0] = { 60, 180 }, -- Head
                    [1] = { 90, 240 }, -- Neck
                    [2] = { 120, 360 }, -- Upper Chest
                    [3] = { 120, 360 }, -- Lower Chest
                    [4] = { 150, 400 }, -- Upper Arms
                    [5] = { 150, 400 }, -- Lower Arms
                    [6] = { 100, 300 }, -- Hands
                    [7] = { 180, 450 }, -- Upper Legs
                    [8] = { 180, 450 }, -- Lower Legs
                    [9] = { 110, 330 } -- Unknown/Feet
                }
            },
            Concussion = {
                Enabled = true,     -- Blast wave effect.
                Odds = 1,           -- Guaranteed concussion.
                Times = {           -- Natural recovery time (minutes, without treatment). Significant.
                    [0] = { 30, 90 }, -- Head
                    [1] = { 25, 80 }, -- Neck
                    [2] = { 20, 70 }, -- Upper Chest
                    [3] = { 15, 60 }, -- Lower Chest
                    [4] = { 10, 40 }, -- Upper Arms
                    [5] = { 10, 35 }, -- Lower Arms
                    [6] = { 8, 30 }, -- Hands
                    [7] = { 10, 40 }, -- Upper Legs
                    [8] = { 10, 35 }, -- Lower Legs
                    [9] = { 8, 30 } -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true, -- Blast + shrapnel damage.
                Odds = 1,
                Amounts = {     -- High damage.
                    [0] = 70,   -- Head
                    [1] = 55,   -- Neck
                    [2] = 50,   -- Upper Chest
                    [3] = 45,   -- Lower Chest
                    [4] = 35,   -- Upper Arms
                    [5] = 30,   -- Lower Arms
                    [6] = 25,   -- Hands
                    [7] = 40,   -- Upper Legs
                    [8] = 35,   -- Lower Legs
                    [9] = 30    -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = true,         -- Thrown by blast.
                Odds = 1,               -- Guaranteed.
                Times = {               -- Duration (milliseconds). Significant.
                    [0] = { 4000, 8000 }, -- Head
                    [1] = { 3500, 7000 }, -- Neck
                    [2] = { 3500, 7000 }, -- Upper Chest
                    [3] = { 3500, 7000 }, -- Lower Chest
                    [4] = { 3000, 6000 }, -- Upper Arms
                    [5] = { 2500, 5000 }, -- Lower Arms
                    [6] = { 2000, 4000 }, -- Hands
                    [7] = { 3200, 6500 }, -- Upper Legs
                    [8] = { 2800, 5500 }, -- Lower Legs
                    [9] = { 2200, 4500 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 1,       -- Guaranteed.
                Intensity = 0.9 -- Severe shock.
            },
            TBI = {
                Enabled = true, -- Blast-induced TBI is common.
                Odds = 3,       -- High chance.
                Times = {       -- Duration of severe symptoms (seconds). Significant.
                    [0] = 150,  -- Head
                    [1] = 120,  -- Neck
                    [2] = 100,  -- Upper Chest
                    [3] = 90,   -- Lower Chest
                    [4] = 70,   -- Upper Arms
                    [5] = 60,   -- Lower Arms
                    [6] = 50,   -- Hands
                    [7] = 70,   -- Upper Legs
                    [8] = 60,   -- Lower Legs
                    [9] = 50    -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,          -- Blast effect, concussion, shock.
                Times = {                -- Duration (milliseconds). Long.
                    [0] = { 8000, 20000 }, -- Head
                    [1] = { 7000, 18000 }, -- Neck
                    [2] = { 6000, 16000 }, -- Upper Chest
                    [3] = { 6000, 15000 }, -- Lower Chest
                    [4] = { 5000, 12000 }, -- Upper Arms
                    [5] = { 4000, 10000 }, -- Lower Arms
                    [6] = { 3000, 8000 }, -- Hands
                    [7] = { 5000, 12000 }, -- Upper Legs
                    [8] = { 4000, 10000 }, -- Lower Legs
                    [9] = { 3000, 8000 } -- Unknown/Feet
                }
            }
        }
    },

    ["large-explosive"] = { -- e.g., C4, RPG impact nearby, car bomb. Catastrophic trauma.
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 1,           -- Guaranteed unconsciousness if not outright killed.
                Times = {           -- Duration (minutes, without treatment). Very long / potentially permanent in RP.
                    [0] = { 30, 90 }, -- Head
                    [1] = { 25, 80 }, -- Neck
                    [2] = { 20, 70 }, -- Upper Chest
                    [3] = { 20, 60 }, -- Lower Chest
                    [4] = { 15, 50 }, -- Upper Arms
                    [5] = { 15, 45 }, -- Lower Arms
                    [6] = { 10, 40 }, -- Hands
                    [7] = { 15, 50 }, -- Upper Legs
                    [8] = { 15, 45 }, -- Lower Legs
                    [9] = { 10, 40 } -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,             -- Massive trauma, multiple shrapnel wounds, blast injuries.
                Odds = 1,                   -- Guaranteed catastrophic bleeding.
                ArtieralDivider = 2,        -- Very high chance of multiple arterial injuries.
                InternalChange = 1,         -- Massive internal bleeding guaranteed.
                Normal = {                  -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds } - Extremely rapid blood loss.
                    [0] = { 50, 500, 2, 1 }, -- Head
                    [1] = { 40, 600, 1, 1 }, -- Neck
                    [2] = { 35, 700, 2, 1 }, -- Upper Chest
                    [3] = { 30, 800, 3, 1 }, -- Lower Chest
                    [4] = { 25, 900, 4, 2 }, -- Upper Arms
                    [5] = { 20, 1000, 5, 2 }, -- Lower Arms
                    [6] = { 18, 1100, 6, 3 }, -- Hands
                    [7] = { 28, 850, 3, 1 }, -- Upper Legs
                    [8] = { 22, 950, 4, 2 }, -- Lower Legs
                    [9] = { 19, 1050, 5, 3 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,        -- Multiple severe fractures, potential traumatic amputation.
                Odds = 1,              -- Guaranteed severe fractures.
                Times = {              -- Natural healing time (minutes, without treatment). Extremely long / RP amputation.
                    [0] = { 180, 600 }, -- Head
                    [1] = { 240, 720 }, -- Neck
                    [2] = { 300, 900 }, -- Upper Chest
                    [3] = { 300, 900 }, -- Lower Chest
                    [4] = { 360, 1000 }, -- Upper Arms (potential amputation)
                    [5] = { 360, 1000 }, -- Lower Arms (potential amputation)
                    [6] = { 240, 800 }, -- Hands (likely destroyed)
                    [7] = { 400, 1200 }, -- Upper Legs (potential amputation)
                    [8] = { 400, 1200 }, -- Lower Legs (potential amputation)
                    [9] = { 300, 900 } -- Unknown/Feet (likely destroyed)
                }
            },
            Concussion = {
                Enabled = true,      -- Guaranteed severe concussion / TBI.
                Odds = 1,
                Times = {            -- Natural recovery time (minutes, without treatment). Very long.
                    [0] = { 90, 240 }, -- Head
                    [1] = { 80, 200 }, -- Neck
                    [2] = { 70, 180 }, -- Upper Chest
                    [3] = { 60, 160 }, -- Lower Chest
                    [4] = { 50, 140 }, -- Upper Arms
                    [5] = { 45, 130 }, -- Lower Arms
                    [6] = { 40, 120 }, -- Hands
                    [7] = { 50, 140 }, -- Upper Legs
                    [8] = { 45, 130 }, -- Lower Legs
                    [9] = { 40, 120 } -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true, -- Catastrophic damage, likely lethal without immediate intervention (if survivable at all).
                Odds = 1,
                Amounts = {     -- Extremely high damage.
                    [0] = 200,  -- Head (Lethal)
                    [1] = 150,  -- Neck (Lethal)
                    [2] = 120,  -- Upper Chest (Likely Lethal)
                    [3] = 100,  -- Lower Chest (Likely Lethal)
                    [4] = 80,   -- Upper Arms
                    [5] = 70,   -- Lower Arms
                    [6] = 60,   -- Hands
                    [7] = 90,   -- Upper Legs
                    [8] = 80,   -- Lower Legs
                    [9] = 70    -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = true,          -- Violently thrown.
                Odds = 1,                -- Guaranteed.
                Times = {                -- Duration (milliseconds). Very long.
                    [0] = { 8000, 15000 }, -- Head
                    [1] = { 7000, 14000 }, -- Neck
                    [2] = { 7000, 14000 }, -- Upper Chest
                    [3] = { 7000, 14000 }, -- Lower Chest
                    [4] = { 6000, 12000 }, -- Upper Arms
                    [5] = { 5000, 10000 }, -- Lower Arms
                    [6] = { 4000, 8000 }, -- Hands
                    [7] = { 6500, 13000 }, -- Upper Legs
                    [8] = { 5500, 11000 }, -- Lower Legs
                    [9] = { 4500, 9000 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 1,       -- Guaranteed catastrophic shock.
                Intensity = 1.5 -- Max intensity (or higher if system allows).
            },
            TBI = {
                Enabled = true, -- Guaranteed severe TBI.
                Odds = 1,
                Times = {       -- Duration of severe symptoms (seconds). Very long.
                    [0] = 300,  -- Head
                    [1] = 240,  -- Neck
                    [2] = 200,  -- Upper Chest
                    [3] = 180,  -- Lower Chest
                    [4] = 150,  -- Upper Arms
                    [5] = 140,  -- Lower Arms
                    [6] = 120,  -- Hands
                    [7] = 150,  -- Upper Legs
                    [8] = 140,  -- Lower Legs
                    [9] = 120   -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,           -- Complete or near-complete loss of vision initially.
                Times = {                 -- Duration (milliseconds). Extremely long.
                    [0] = { 15000, 40000 }, -- Head
                    [1] = { 14000, 38000 }, -- Neck
                    [2] = { 12000, 35000 }, -- Upper Chest
                    [3] = { 12000, 34000 }, -- Lower Chest
                    [4] = { 10000, 30000 }, -- Upper Arms
                    [5] = { 9000, 28000 }, -- Lower Arms
                    [6] = { 8000, 25000 }, -- Hands
                    [7] = { 10000, 30000 }, -- Upper Legs
                    [8] = { 9000, 28000 }, -- Lower Legs
                    [9] = { 8000, 25000 } -- Unknown/Feet
                }
            }
        }
    },

    ["12g-GSW"] = { -- Shotgun blast (buckshot assumed primarily). Devastating at close range, less so at distance.
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 2,           -- High chance due to massive trauma/shock at close range.
                Times = {           -- Duration (minutes, without treatment). Highly variable based on range/hit location. These are mid-range estimates.
                    [0] = { 15, 45 }, -- Head (likely lethal)
                    [1] = { 10, 30 }, -- Neck (likely lethal)
                    [2] = { 8, 25 }, -- Upper Chest
                    [3] = { 6, 20 }, -- Lower Chest
                    [4] = { 5, 18 }, -- Upper Arms
                    [5] = { 4, 15 }, -- Lower Arms
                    [6] = { 3, 12 }, -- Hands
                    [7] = { 5, 18 }, -- Upper Legs
                    [8] = { 4, 15 }, -- Lower Legs
                    [9] = { 3, 12 } -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,              -- Multiple large wound channels.
                Odds = 1,                    -- Guaranteed severe bleeding at effective range.
                ArtieralDivider = 2,         -- High chance of hitting major vessels due to spread/pellet size.
                InternalChange = 1.5,        -- Significant internal damage likely.
                Normal = {                   -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds } - Simulates multiple pellets. Very high rate.
                    [0] = { 40, 600, 3, 2 }, -- Head
                    [1] = { 35, 700, 2, 2 }, -- Neck
                    [2] = { 30, 800, 4, 1 }, -- Upper Chest
                    [3] = { 25, 900, 5, 1 }, -- Lower Chest
                    [4] = { 20, 1000, 7, 3 }, -- Upper Arms
                    [5] = { 18, 1200, 9, 4 }, -- Lower Arms
                    [6] = { 15, 1400, 12, 5 }, -- Hands
                    [7] = { 22, 950, 6, 2 }, -- Upper Legs
                    [8] = { 19, 1100, 8, 3 }, -- Lower Legs
                    [9] = { 16, 1300, 11, 4 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,       -- High likelihood of shattering bone at close range.
                Odds = 1,             -- Almost guaranteed at close range.
                Times = {             -- Natural healing time (minutes, without treatment). Very long, complex fractures.
                    [0] = { 120, 360 }, -- Head (catastrophic)
                    [1] = { 150, 400 }, -- Neck (catastrophic)
                    [2] = { 180, 500 }, -- Upper Chest (multiple ribs, sternum)
                    [3] = { 180, 500 }, -- Lower Chest (multiple ribs)
                    [4] = { 200, 600 }, -- Upper Arms (shattered)
                    [5] = { 200, 600 }, -- Lower Arms (shattered)
                    [6] = { 150, 450 }, -- Hands (mangled)
                    [7] = { 240, 700 }, -- Upper Legs (shattered femur)
                    [8] = { 240, 700 }, -- Lower Legs (shattered tibia/fibula)
                    [9] = { 180, 550 } -- Unknown/Feet (mangled)
                }
            },
            Concussion = {
                Enabled = true,      -- Likely from sheer kinetic energy transfer/trauma.
                Odds = 2,            -- High chance.
                Times = {            -- Natural recovery time (minutes, without treatment). Significant.
                    [0] = { 40, 100 }, -- Head
                    [1] = { 30, 90 }, -- Neck
                    [2] = { 25, 80 }, -- Upper Chest
                    [3] = { 20, 70 }, -- Lower Chest
                    [4] = { 15, 60 }, -- Upper Arms
                    [5] = { 12, 50 }, -- Lower Arms
                    [6] = { 10, 40 }, -- Hands
                    [7] = { 15, 60 }, -- Upper Legs
                    [8] = { 12, 50 }, -- Lower Legs
                    [9] = { 10, 40 } -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true, -- Massive damage at close range.
                Odds = 1,
                Falloff = 30,   -- Effective range much shorter than rifles/pistols. Damage drops significantly beyond this range (adjust multiplier based on game units).
                Amounts = {     -- Damage amount. Very high base damage.
                    [0] = 250,  -- Head (Lethal)
                    [1] = 180,  -- Neck (Lethal)
                    [2] = 150,  -- Upper Chest (Likely Lethal)
                    [3] = 120,  -- Lower Chest (Likely Lethal)
                    [4] = 90,   -- Upper Arms
                    [5] = 80,   -- Lower Arms
                    [6] = 70,   -- Hands
                    [7] = 100,  -- Upper Legs
                    [8] = 90,   -- Lower Legs
                    [9] = 75    -- Unknown/Feet (Placeholder, adjust if needed)
                },
            },
            Ragdoll = {
                Enabled = true,         -- Significant knockback/ragdoll.
                Odds = 1,               -- Guaranteed at effective range.
                Times = {               -- Duration (milliseconds). Long.
                    [0] = { 5000, 9000 }, -- Head
                    [1] = { 4000, 8000 }, -- Neck
                    [2] = { 4000, 8000 }, -- Upper Chest
                    [3] = { 3500, 7000 }, -- Lower Chest
                    [4] = { 3000, 6000 }, -- Upper Arms
                    [5] = { 2500, 5000 }, -- Lower Arms
                    [6] = { 2000, 4000 }, -- Hands
                    [7] = { 3500, 7000 }, -- Upper Legs
                    [8] = { 3000, 6000 }, -- Lower Legs
                    [9] = { 2500, 5000 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 1,       -- Guaranteed severe shock at effective range.
                Intensity = 1.2 -- Very high intensity.
            },
            TBI = {
                Enabled = true, -- Possible from kinetic energy transfer.
                Odds = 10,      -- Moderate chance.
                Times = {       -- Duration of severe symptoms (seconds). Significant.
                    [0] = 120,  -- Head
                    [1] = 100,  -- Neck
                    [2] = 90,   -- Upper Chest
                    [3] = 80,   -- Lower Chest
                    [4] = 60,   -- Upper Arms
                    [5] = 50,   -- Lower Arms
                    [6] = 40,   -- Hands
                    [7] = 70,   -- Upper Legs
                    [8] = 60,   -- Lower Legs
                    [9] = 50    -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,           -- Very likely due to trauma/shock.
                Times = {                 -- Duration (milliseconds). Long.
                    [0] = { 10000, 30000 }, -- Head
                    [1] = { 8000, 25000 }, -- Neck
                    [2] = { 7000, 22000 }, -- Upper Chest
                    [3] = { 6000, 20000 }, -- Lower Chest
                    [4] = { 5000, 18000 }, -- Upper Arms
                    [5] = { 4000, 16000 }, -- Lower Arms
                    [6] = { 3000, 14000 }, -- Hands
                    [7] = { 6000, 20000 }, -- Upper Legs
                    [8] = { 5000, 18000 }, -- Lower Legs
                    [9] = { 4000, 16000 } -- Unknown/Feet
                }
            }
        }
    },

    ["9MM-GSW"] = { -- Common pistol round.
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 20,         -- Low-moderate chance, mainly head/chest hits causing shock.
                Times = {          -- Duration (minutes, without treatment).
                    [0] = { 2, 10 }, -- Head (if not lethal)
                    [1] = { 1, 8 }, -- Neck
                    [2] = { 1, 6 }, -- Upper Chest
                    [3] = { 1, 5 }, -- Lower Chest
                    [4] = { 0, 3 }, -- Upper Arms
                    [5] = { 0, 2 }, -- Lower Arms
                    [6] = { 0, 1 }, -- Hands
                    [7] = { 0, 3 }, -- Upper Legs
                    [8] = { 0, 2 }, -- Lower Legs
                    [9] = { 0, 1 } -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,                    -- Guaranteed bleeding.
                ArtieralDivider = 5,         -- Moderate chance depending on location.
                InternalChange = 3,          -- Moderate internal bleeding if torso hit.
                Normal = {                   -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds }
                    [0] = { 15, 1500, 10, 8 }, -- Head
                    [1] = { 12, 1800, 6, 10 }, -- Neck
                    [2] = { 10, 2200, 8, 5 }, -- Upper Chest
                    [3] = { 8, 2500, 10, 4 }, -- Lower Chest
                    [4] = { 6, 3000, 15, 12 }, -- Upper Arms
                    [5] = { 5, 3500, 20, 15 }, -- Lower Arms
                    [6] = { 4, 4000, 25, 20 }, -- Hands
                    [7] = { 7, 2800, 12, 10 }, -- Upper Legs
                    [8] = { 5, 3200, 18, 14 }, -- Lower Legs
                    [9] = { 4, 3800, 22, 18 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,
                Odds = 15,           -- Low-moderate chance, more likely on smaller bones (ribs, hands, feet, lower arm/leg).
                Times = {            -- Natural healing time (minutes, without treatment).
                    [0] = { 30, 90 }, -- Head (skull fracture possible but less likely than rifle)
                    [1] = { 45, 120 }, -- Neck (unlikely)
                    [2] = { 60, 180 }, -- Upper Chest (ribs)
                    [3] = { 60, 180 }, -- Lower Chest (ribs)
                    [4] = { 80, 200 }, -- Upper Arms (less likely)
                    [5] = { 70, 190 }, -- Lower Arms (more likely)
                    [6] = { 50, 150 }, -- Hands (likely)
                    [7] = { 90, 220 }, -- Upper Legs (unlikely)
                    [8] = { 80, 210 }, -- Lower Legs (more likely)
                    [9] = { 60, 160 } -- Unknown/Feet (likely)
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 25,          -- Low chance unless head hit directly.
                Times = {           -- Natural recovery time (minutes, without treatment).
                    [0] = { 10, 40 }, -- Head
                    [1] = { 5, 20 }, -- Neck
                    [2] = { 3, 15 }, -- Upper Chest
                    [3] = { 2, 10 }, -- Lower Chest
                    [4] = { 1, 5 }, -- Upper Arms
                    [5] = { 1, 4 }, -- Lower Arms
                    [6] = { 0, 2 }, -- Hands
                    [7] = { 1, 5 }, -- Upper Legs
                    [8] = { 1, 4 }, -- Lower Legs
                    [9] = { 0, 2 }  -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = {    -- Baseline pistol damage.
                    [0] = 100, -- Head (Lethal or near-lethal)
                    [1] = 40,  -- Neck
                    [2] = 30,  -- Upper Chest
                    [3] = 25,  -- Lower Chest
                    [4] = 20,  -- Upper Arms
                    [5] = 18,  -- Lower Arms
                    [6] = 15,  -- Hands
                    [7] = 22,  -- Upper Legs
                    [8] = 19,  -- Lower Legs
                    [9] = 16   -- Unknown/Feet (Placeholder)
                },
            },
            Ragdoll = {
                Enabled = true,        -- Minor stagger or brief fall.
                Odds = 8,              -- Moderate chance.
                Times = {              -- Duration (milliseconds). Short.
                    [0] = { 400, 1200 }, -- Head
                    [1] = { 300, 1000 }, -- Neck
                    [2] = { 300, 900 }, -- Upper Chest
                    [3] = { 250, 800 }, -- Lower Chest
                    [4] = { 200, 600 }, -- Upper Arms
                    [5] = { 150, 500 }, -- Lower Arms
                    [6] = { 100, 400 }, -- Hands
                    [7] = { 250, 700 }, -- Upper Legs
                    [8] = { 200, 600 }, -- Lower Legs
                    [9] = { 150, 450 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 30,       -- Moderate chance of shock.
                Intensity = 0.25 -- Mild-moderate shock.
            },
            TBI = {
                Enabled = true,
                Odds = 50,    -- Low chance unless direct headshot.
                Times = {     -- Duration of severe symptoms (seconds). Short.
                    [0] = 30, -- Head
                    [1] = 15, -- Neck
                    [2] = 10, -- Upper Chest
                    [3] = 8,  -- Lower Chest
                    [4] = 5,  -- Upper Arms
                    [5] = 4,  -- Lower Arms
                    [6] = 3,  -- Hands
                    [7] = 5,  -- Upper Legs
                    [8] = 4,  -- Lower Legs
                    [9] = 3   -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,         -- Possible with significant hits/shock.
                Times = {               -- Duration (milliseconds). Moderate.
                    [0] = { 1500, 5000 }, -- Head
                    [1] = { 1200, 4000 }, -- Neck
                    [2] = { 1000, 3500 }, -- Upper Chest
                    [3] = { 800, 3000 }, -- Lower Chest
                    [4] = { 600, 2500 }, -- Upper Arms
                    [5] = { 500, 2000 }, -- Lower Arms
                    [6] = { 400, 1500 }, -- Hands
                    [7] = { 700, 2800 }, -- Upper Legs
                    [8] = { 600, 2400 }, -- Lower Legs
                    [9] = { 500, 1800 } -- Unknown/Feet
                }
            }
        }
    },

    ["45c-GSW"] = { -- Larger pistol round, more stopping power than 9mm.
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 15,         -- Slightly higher chance than 9mm.
                Times = {          -- Duration (minutes, without treatment). Slightly longer than 9mm.
                    [0] = { 3, 12 }, -- Head
                    [1] = { 2, 9 }, -- Neck
                    [2] = { 2, 7 }, -- Upper Chest
                    [3] = { 1, 6 }, -- Lower Chest
                    [4] = { 1, 4 }, -- Upper Arms
                    [5] = { 0, 3 }, -- Lower Arms
                    [6] = { 0, 2 }, -- Hands
                    [7] = { 1, 4 }, -- Upper Legs
                    [8] = { 0, 3 }, -- Lower Legs
                    [9] = { 0, 2 } -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,
                Odds = 1,                    -- Guaranteed bleeding.
                ArtieralDivider = 4,         -- Slightly higher chance than 9mm.
                InternalChange = 2.5,        -- Slightly more internal bleeding potential.
                Normal = {                   -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds } - Slightly higher volume/rate than 9mm.
                    [0] = { 18, 1400, 8, 6 }, -- Head
                    [1] = { 15, 1700, 5, 8 }, -- Neck
                    [2] = { 12, 2100, 7, 4 }, -- Upper Chest
                    [3] = { 10, 2400, 9, 3 }, -- Lower Chest
                    [4] = { 8, 2900, 13, 10 }, -- Upper Arms
                    [5] = { 7, 3400, 18, 13 }, -- Lower Arms
                    [6] = { 5, 3900, 22, 18 }, -- Hands
                    [7] = { 9, 2700, 11, 8 }, -- Upper Legs
                    [8] = { 7, 3100, 16, 12 }, -- Lower Legs
                    [9] = { 5, 3700, 20, 16 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,
                Odds = 12,           -- Slightly higher chance than 9mm.
                Times = {            -- Natural healing time (minutes, without treatment). Similar to 9mm, maybe slightly longer.
                    [0] = { 35, 100 }, -- Head
                    [1] = { 50, 130 }, -- Neck
                    [2] = { 65, 190 }, -- Upper Chest
                    [3] = { 65, 190 }, -- Lower Chest
                    [4] = { 85, 210 }, -- Upper Arms
                    [5] = { 75, 200 }, -- Lower Arms
                    [6] = { 55, 160 }, -- Hands
                    [7] = { 95, 230 }, -- Upper Legs
                    [8] = { 85, 220 }, -- Lower Legs
                    [9] = { 65, 170 } -- Unknown/Feet
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 20,          -- Slightly higher chance than 9mm.
                Times = {           -- Natural recovery time (minutes, without treatment). Slightly longer.
                    [0] = { 12, 45 }, -- Head
                    [1] = { 7, 25 }, -- Neck
                    [2] = { 5, 18 }, -- Upper Chest
                    [3] = { 3, 12 }, -- Lower Chest
                    [4] = { 2, 7 }, -- Upper Arms
                    [5] = { 1, 5 }, -- Lower Arms
                    [6] = { 1, 3 }, -- Hands
                    [7] = { 2, 7 }, -- Upper Legs
                    [8] = { 1, 5 }, -- Lower Legs
                    [9] = { 1, 3 }  -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = {    -- Slightly higher damage than 9mm.
                    [0] = 110, -- Head (Lethal)
                    [1] = 45,  -- Neck
                    [2] = 35,  -- Upper Chest
                    [3] = 30,  -- Lower Chest
                    [4] = 24,  -- Upper Arms
                    [5] = 22,  -- Lower Arms
                    [6] = 18,  -- Hands
                    [7] = 26,  -- Upper Legs
                    [8] = 23,  -- Lower Legs
                    [9] = 19   -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = true,        -- More noticeable stagger/fall than 9mm.
                Odds = 6,              -- Higher chance than 9mm.
                Times = {              -- Duration (milliseconds). Slightly longer than 9mm.
                    [0] = { 500, 1400 }, -- Head
                    [1] = { 400, 1200 }, -- Neck
                    [2] = { 350, 1100 }, -- Upper Chest
                    [3] = { 300, 1000 }, -- Lower Chest
                    [4] = { 250, 800 }, -- Upper Arms
                    [5] = { 200, 700 }, -- Lower Arms
                    [6] = { 150, 500 }, -- Hands
                    [7] = { 300, 900 }, -- Upper Legs
                    [8] = { 250, 800 }, -- Lower Legs
                    [9] = { 200, 600 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 25,       -- Higher chance than 9mm.
                Intensity = 0.35 -- More intense shock than 9mm.
            },
            TBI = {
                Enabled = true,
                Odds = 40,    -- Slightly higher chance than 9mm.
                Times = {     -- Duration of severe symptoms (seconds). Slightly longer.
                    [0] = 40, -- Head
                    [1] = 20, -- Neck
                    [2] = 15, -- Upper Chest
                    [3] = 12, -- Lower Chest
                    [4] = 8,  -- Upper Arms
                    [5] = 6,  -- Lower Arms
                    [6] = 4,  -- Hands
                    [7] = 8,  -- Upper Legs
                    [8] = 6,  -- Lower Legs
                    [9] = 4   -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,         -- More likely than 9mm.
                Times = {               -- Duration (milliseconds). Slightly longer.
                    [0] = { 1800, 6000 }, -- Head
                    [1] = { 1500, 5000 }, -- Neck
                    [2] = { 1200, 4000 }, -- Upper Chest
                    [3] = { 1000, 3500 }, -- Lower Chest
                    [4] = { 800, 3000 }, -- Upper Arms
                    [5] = { 600, 2500 }, -- Lower Arms
                    [6] = { 500, 2000 }, -- Hands
                    [7] = { 900, 3200 }, -- Upper Legs
                    [8] = { 700, 2800 }, -- Lower Legs
                    [9] = { 600, 2200 } -- Unknown/Feet
                }
            }
        }
    },
	
	["57-GSW"] = { -- Larger pistol round, more stopping power than 9mm.
        EffectSettings = {
			Blackout = {
				Enabled = true,
				Odds = 20,          -- Slightly higher odds than .45c due to high-velocity shock
				Times = {
					[0] = { 2, 10 }, -- Head
					[1] = { 1, 8 },  -- Neck
					[2] = { 1, 6 },  -- Upper Chest
					[3] = { 0, 5 },  -- Lower Chest
					[4] = { 0, 3 },  -- Upper Arms
					[5] = { 0, 2 },  -- Lower Arms
					[6] = { 0, 1 },  -- Hands
					[7] = { 0, 3 },  -- Upper Legs
					[8] = { 0, 2 },  -- Lower Legs
					[9] = { 0, 1 }   -- Unknown/Feet
				}
			},
			Bleedout = {
				Enabled = true,
				Odds = 1,
				ArtieralDivider = 3,  -- Lower divider for a higher chance of arterial bleeding due to tumbling
				InternalChange = 3.0, -- Higher potential for internal bleeding from high-velocity tumbling
				Normal = {
					-- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds }
					[0] = { 20, 1300, 6, 5 },   -- Head
					[1] = { 17, 1600, 4, 7 },   -- Neck
					[2] = { 14, 2000, 6, 3 },   -- Upper Chest
					[3] = { 12, 2300, 8, 2 },   -- Lower Chest
					[4] = { 9, 2800, 12, 9 },   -- Upper Arms
					[5] = { 8, 3300, 17, 12 },  -- Lower Arms
					[6] = { 6, 3800, 21, 17 },  -- Hands
					[7] = { 10, 2600, 10, 7 },  -- Upper Legs
					[8] = { 8, 3000, 15, 11 },  -- Lower Legs
					[9] = { 6, 3600, 19, 15 }   -- Unknown/Feet
				},
			},
			BoneFracture = {
				Enabled = true,
				Odds = 18,          -- Lower odds than .45c as the smaller round is less likely to shatter bone
				Times = {
					[0] = { 30, 90 },   -- Head
					[1] = { 45, 120 },  -- Neck
					[2] = { 60, 180 },  -- Upper Chest
					[3] = { 60, 180 },  -- Lower Chest
					[4] = { 80, 200 },  -- Upper Arms
					[5] = { 70, 190 },  -- Lower Arms
					[6] = { 50, 150 },  -- Hands
					[7] = { 90, 220 },  -- Upper Legs
					[8] = { 80, 210 },  -- Lower Legs
					[9] = { 60, 160 }   -- Unknown/Feet
				}
			},
			Concussion = {
				Enabled = true,
				Odds = 25,          -- Higher odds due to the high-velocity impact
				Times = {
					[0] = { 15, 50 },  -- Head
					[1] = { 8, 28 },   -- Neck
					[2] = { 6, 20 },   -- Upper Chest
					[3] = { 4, 15 },   -- Lower Chest
					[4] = { 3, 8 },    -- Upper Arms
					[5] = { 2, 6 },    -- Lower Arms
					[6] = { 1, 4 },    -- Hands
					[7] = { 3, 8 },    -- Upper Legs
					[8] = { 2, 6 },    -- Lower Legs
					[9] = { 1, 4 }     -- Unknown/Feet
				}
			},
			Damage = {
				Enabled = true,
				Odds = 1,
				Amounts = {
					[0] = 100,         -- Head (Lethal)
					[1] = 40,          -- Neck
					[2] = 32,          -- Upper Chest
					[3] = 28,          -- Lower Chest
					[4] = 22,          -- Upper Arms
					[5] = 20,          -- Lower Arms
					[6] = 16,          -- Hands
					[7] = 24,          -- Upper Legs
					[8] = 21,          -- Lower Legs
					[9] = 17           -- Unknown/Feet
				},
			},
			Ragdoll = {
				Enabled = true,
				Odds = 8,           -- Lower odds than .45c as the lighter bullet imparts less momentum
				Times = {
					[0] = { 450, 1300 }, -- Head
					[1] = { 350, 1100 }, -- Neck
					[2] = { 300, 1000 }, -- Upper Chest
					[3] = { 250, 900 },  -- Lower Chest
					[4] = { 200, 700 },  -- Upper Arms
					[5] = { 150, 600 },  -- Lower Arms
					[6] = { 100, 400 },  -- Hands
					[7] = { 250, 800 },  -- Upper Legs
					[8] = { 200, 700 },  -- Lower Legs
					[9] = { 150, 500 }   -- Unknown/Feet
				}
			},
			Shock = {
				Enabled = true,
				Odds = 30,          -- Higher chance due to the high-velocity nature of the round
				Intensity = 0.40    -- More intense shock
			},
			TBI = {
				Enabled = true,
				Odds = 45,          -- Higher odds due to the "shock" effect of the high-velocity round
				Times = {
					[0] = 45,          -- Head
					[1] = 25,          -- Neck
					[2] = 18,          -- Upper Chest
					[3] = 15,          -- Lower Chest
					[4] = 10,          -- Upper Arms
					[5] = 8,           -- Lower Arms
					[6] = 5,           -- Hands
					[7] = 10,          -- Upper Legs
					[8] = 8,           -- Lower Legs
					[9] = 5            -- Unknown/Feet
				},
			},
			TunnelVision = {
				Enabled = true,
				Times = {
					[0] = { 2000, 6500 }, -- Head
					[1] = { 1700, 5500 }, -- Neck
					[2] = { 1400, 4500 }, -- Upper Chest
					[3] = { 1200, 4000 }, -- Lower Chest
					[4] = { 900, 3500 },  -- Upper Arms
					[5] = { 700, 3000 },  -- Lower Arms
					[6] = { 600, 2500 },  -- Hands
					[7] = { 1000, 3700 }, -- Upper Legs
					[8] = { 800, 3300 },  -- Lower Legs
					[9] = { 700, 2700 }   -- Unknown/Feet
				}
			}
		}
    },

    ["556-GSW"] = { -- Common rifle round (AR-15 platform). Higher velocity, fragmentation potential.
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 8,          -- Higher chance due to velocity/energy transfer.
                Times = {          -- Duration (minutes, without treatment).
                    [0] = { 5, 15 }, -- Head (Likely lethal)
                    [1] = { 4, 12 }, -- Neck (Likely lethal)
                    [2] = { 3, 10 }, -- Upper Chest
                    [3] = { 2, 8 }, -- Lower Chest
                    [4] = { 1, 6 }, -- Upper Arms
                    [5] = { 1, 5 }, -- Lower Arms
                    [6] = { 0, 3 }, -- Hands
                    [7] = { 1, 6 }, -- Upper Legs
                    [8] = { 1, 5 }, -- Lower Legs
                    [9] = { 0, 3 } -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,              -- Significant wound channel, potential fragmentation.
                Odds = 1,                    -- Guaranteed severe bleeding.
                ArtieralDivider = 3,         -- High chance of arterial damage.
                InternalChange = 1.5,        -- High potential for severe internal bleeding/cavitation.
                Normal = {                   -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds } - High rate/volume.
                    [0] = { 30, 1000, 4, 3 }, -- Head
                    [1] = { 25, 1200, 3, 4 }, -- Neck
                    [2] = { 20, 1500, 5, 2 }, -- Upper Chest
                    [3] = { 18, 1800, 7, 2 }, -- Lower Chest
                    [4] = { 15, 2000, 9, 5 }, -- Upper Arms
                    [5] = { 12, 2400, 12, 6 }, -- Lower Arms
                    [6] = { 10, 2800, 15, 8 }, -- Hands
                    [7] = { 16, 1900, 8, 4 }, -- Upper Legs
                    [8] = { 13, 2200, 11, 6 }, -- Lower Legs
                    [9] = { 11, 2600, 14, 7 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,
                Odds = 4,             -- High chance of fracturing bone due to velocity.
                Times = {             -- Natural healing time (minutes, without treatment). Long.
                    [0] = { 60, 180 }, -- Head (likely catastrophic)
                    [1] = { 90, 240 }, -- Neck (likely catastrophic)
                    [2] = { 120, 360 }, -- Upper Chest (ribs/sternum)
                    [3] = { 120, 360 }, -- Lower Chest (ribs)
                    [4] = { 150, 400 }, -- Upper Arms (humerus)
                    [5] = { 140, 380 }, -- Lower Arms (radius/ulna)
                    [6] = { 100, 300 }, -- Hands
                    [7] = { 180, 450 }, -- Upper Legs (femur)
                    [8] = { 160, 420 }, -- Lower Legs (tibia/fibula)
                    [9] = { 120, 330 } -- Unknown/Feet
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 10,          -- Moderate chance from energy transfer, high if head hit.
                Times = {           -- Natural recovery time (minutes, without treatment).
                    [0] = { 20, 60 }, -- Head
                    [1] = { 15, 45 }, -- Neck
                    [2] = { 10, 30 }, -- Upper Chest
                    [3] = { 8, 25 }, -- Lower Chest
                    [4] = { 5, 15 }, -- Upper Arms
                    [5] = { 4, 12 }, -- Lower Arms
                    [6] = { 3, 10 }, -- Hands
                    [7] = { 6, 18 }, -- Upper Legs
                    [8] = { 5, 14 }, -- Lower Legs
                    [9] = { 4, 11 } -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = {    -- Higher damage than pistols due to velocity/energy.
                    [0] = 150, -- Head (Lethal)
                    [1] = 70,  -- Neck (Likely Lethal)
                    [2] = 55,  -- Upper Chest
                    [3] = 50,  -- Lower Chest
                    [4] = 40,  -- Upper Arms
                    [5] = 35,  -- Lower Arms
                    [6] = 30,  -- Hands
                    [7] = 45,  -- Upper Legs
                    [8] = 40,  -- Lower Legs
                    [9] = 32   -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = true,        -- Noticeable impact/stumble/fall.
                Odds = 4,              -- High chance.
                Times = {              -- Duration (milliseconds). Longer than pistols.
                    [0] = { 800, 2000 }, -- Head
                    [1] = { 700, 1800 }, -- Neck
                    [2] = { 600, 1600 }, -- Upper Chest
                    [3] = { 500, 1500 }, -- Lower Chest
                    [4] = { 400, 1200 }, -- Upper Arms
                    [5] = { 350, 1000 }, -- Lower Arms
                    [6] = { 300, 800 }, -- Hands
                    [7] = { 500, 1400 }, -- Upper Legs
                    [8] = { 400, 1100 }, -- Lower Legs
                    [9] = { 300, 900 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 10,      -- High chance of significant shock.
                Intensity = 0.6 -- Significant shock effect.
            },
            TBI = {
                Enabled = true, -- Possible, especially with headshots or multiple torso hits.
                Odds = 25,      -- Moderate chance.
                Times = {       -- Duration of severe symptoms (seconds). Moderate.
                    [0] = 60,   -- Head
                    [1] = 40,   -- Neck
                    [2] = 30,   -- Upper Chest
                    [3] = 25,   -- Lower Chest
                    [4] = 15,   -- Upper Arms
                    [5] = 12,   -- Lower Arms
                    [6] = 10,   -- Hands
                    [7] = 20,   -- Upper Legs
                    [8] = 15,   -- Lower Legs
                    [9] = 12    -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,          -- Likely due to shock/trauma.
                Times = {                -- Duration (milliseconds). Significant.
                    [0] = { 3000, 10000 }, -- Head
                    [1] = { 2500, 8000 }, -- Neck
                    [2] = { 2000, 7000 }, -- Upper Chest
                    [3] = { 1800, 6000 }, -- Lower Chest
                    [4] = { 1500, 5000 }, -- Upper Arms
                    [5] = { 1200, 4000 }, -- Lower Arms
                    [6] = { 1000, 3000 }, -- Hands
                    [7] = { 1600, 5500 }, -- Upper Legs
                    [8] = { 1400, 4500 }, -- Lower Legs
                    [9] = { 1100, 3500 } -- Unknown/Feet
                }
            }
        }
    },

    ["762-GSW"] = { -- Larger rifle round (AK-47, battle rifles). More mass and energy than 5.56.
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 6,          -- Higher chance than 5.56.
                Times = {          -- Duration (minutes, without treatment). Longer than 5.56.
                    [0] = { 8, 20 }, -- Head (Lethal)
                    [1] = { 6, 18 }, -- Neck (Lethal)
                    [2] = { 5, 15 }, -- Upper Chest
                    [3] = { 4, 12 }, -- Lower Chest
                    [4] = { 2, 10 }, -- Upper Arms
                    [5] = { 2, 8 }, -- Lower Arms
                    [6] = { 1, 5 }, -- Hands
                    [7] = { 2, 10 }, -- Upper Legs
                    [8] = { 2, 8 }, -- Lower Legs
                    [9] = { 1, 5 } -- Unknown/Feet
                }
            },
            Bleedout = {
                Enabled = true,              -- Larger wound channel, more tissue destruction.
                Odds = 1,                    -- Guaranteed severe bleeding.
                ArtieralDivider = 2.5,       -- Very high chance of arterial damage.
                InternalChange = 1.2,        -- Very high potential for massive internal bleeding/cavitation.
                Normal = {                   -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds } - Very high rate/volume.
                    [0] = { 35, 900, 3, 2 }, -- Head
                    [1] = { 30, 1100, 2, 3 }, -- Neck
                    [2] = { 25, 1400, 4, 1 }, -- Upper Chest
                    [3] = { 22, 1700, 6, 1 }, -- Lower Chest
                    [4] = { 18, 1900, 8, 4 }, -- Upper Arms
                    [5] = { 15, 2300, 10, 5 }, -- Lower Arms
                    [6] = { 12, 2700, 13, 7 }, -- Hands
                    [7] = { 20, 1800, 7, 3 }, -- Upper Legs
                    [8] = { 16, 2100, 9, 5 }, -- Lower Legs
                    [9] = { 13, 2500, 12, 6 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,
                Odds = 2,             -- Very high chance of shattering bone.
                Times = {             -- Natural healing time (minutes, without treatment). Very long.
                    [0] = { 90, 240 }, -- Head (catastrophic)
                    [1] = { 120, 300 }, -- Neck (catastrophic)
                    [2] = { 150, 400 }, -- Upper Chest
                    [3] = { 150, 400 }, -- Lower Chest
                    [4] = { 180, 480 }, -- Upper Arms
                    [5] = { 170, 450 }, -- Lower Arms
                    [6] = { 120, 350 }, -- Hands
                    [7] = { 200, 550 }, -- Upper Legs
                    [8] = { 190, 500 }, -- Lower Legs
                    [9] = { 140, 380 } -- Unknown/Feet
                }
            },
            Concussion = {
                Enabled = true,
                Odds = 7,           -- High chance from energy transfer.
                Times = {           -- Natural recovery time (minutes, without treatment). Longer than 5.56.
                    [0] = { 25, 75 }, -- Head
                    [1] = { 20, 60 }, -- Neck
                    [2] = { 15, 45 }, -- Upper Chest
                    [3] = { 12, 35 }, -- Lower Chest
                    [4] = { 8, 25 }, -- Upper Arms
                    [5] = { 6, 20 }, -- Lower Arms
                    [6] = { 5, 15 }, -- Hands
                    [7] = { 10, 30 }, -- Upper Legs
                    [8] = { 7, 22 }, -- Lower Legs
                    [9] = { 6, 18 } -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true,
                Odds = 1,
                Amounts = {    -- Higher damage than 5.56.
                    [0] = 180, -- Head (Lethal)
                    [1] = 85,  -- Neck (Lethal)
                    [2] = 70,  -- Upper Chest (Likely Lethal)
                    [3] = 65,  -- Lower Chest (Likely Lethal)
                    [4] = 50,  -- Upper Arms
                    [5] = 45,  -- Lower Arms
                    [6] = 40,  -- Hands
                    [7] = 55,  -- Upper Legs
                    [8] = 50,  -- Lower Legs
                    [9] = 42   -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = true,         -- Significant impact, likely knockdown.
                Odds = 2,               -- Very high chance.
                Times = {               -- Duration (milliseconds). Longer than 5.56.
                    [0] = { 1200, 2500 }, -- Head
                    [1] = { 1000, 2200 }, -- Neck
                    [2] = { 900, 2000 }, -- Upper Chest
                    [3] = { 800, 1800 }, -- Lower Chest
                    [4] = { 600, 1500 }, -- Upper Arms
                    [5] = { 500, 1300 }, -- Lower Arms
                    [6] = { 400, 1000 }, -- Hands
                    [7] = { 700, 1700 }, -- Upper Legs
                    [8] = { 600, 1400 }, -- Lower Legs
                    [9] = { 500, 1100 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 5,       -- Very high chance of severe shock.
                Intensity = 0.8 -- Severe shock effect.
            },
            TBI = {
                Enabled = true, -- High probability, especially head/multiple torso hits.
                Odds = 15,      -- Higher chance than 5.56.
                Times = {       -- Duration of severe symptoms (seconds). Longer.
                    [0] = 90,   -- Head
                    [1] = 60,   -- Neck
                    [2] = 45,   -- Upper Chest
                    [3] = 40,   -- Lower Chest
                    [4] = 25,   -- Upper Arms
                    [5] = 20,   -- Lower Arms
                    [6] = 15,   -- Hands
                    [7] = 30,   -- Upper Legs
                    [8] = 25,   -- Lower Legs
                    [9] = 18    -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,          -- Almost guaranteed due to severe trauma/shock.
                Times = {                -- Duration (milliseconds). Longer than 5.56.
                    [0] = { 5000, 15000 }, -- Head
                    [1] = { 4000, 12000 }, -- Neck
                    [2] = { 3500, 10000 }, -- Upper Chest
                    [3] = { 3000, 9000 }, -- Lower Chest
                    [4] = { 2500, 7000 }, -- Upper Arms
                    [5] = { 2000, 6000 }, -- Lower Arms
                    [6] = { 1500, 4500 }, -- Hands
                    [7] = { 2800, 8000 }, -- Upper Legs
                    [8] = { 2200, 6500 }, -- Lower Legs
                    [9] = { 1800, 5000 } -- Unknown/Feet
                }
            }
        }
    },

    ["50c-GSW"] = { -- .50 Caliber round (Heavy sniper, HMG). Extreme energy and tissue destruction.
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 1,           -- Guaranteed if not instantly killed.
                Times = {           -- Duration (minutes, without treatment). Very long / RP permanent.
                    [0] = { 30, 90 }, -- Head (Obliterated)
                    [1] = { 25, 80 }, -- Neck (Obliterated)
                    [2] = { 20, 70 }, -- Upper Chest
                    [3] = { 18, 60 }, -- Lower Chest
                    [4] = { 15, 50 }, -- Upper Arms (Potential traumatic amputation)
                    [5] = { 12, 45 }, -- Lower Arms (Potential traumatic amputation)
                    [6] = { 10, 40 }, -- Hands (Obliterated)
                    [7] = { 15, 50 }, -- Upper Legs (Potential traumatic amputation)
                    [8] = { 12, 45 }, -- Lower Legs (Potential traumatic amputation)
                    [9] = { 10, 40 } -- Unknown/Feet (Obliterated)
                }
            },
            Bleedout = {
                Enabled = true,             -- Catastrophic hemorrhage.
                Odds = 1,                   -- Guaranteed.
                ArtieralDivider = 1,        -- Major arteries likely obliterated.
                InternalChange = 1,         -- Massive cavitation and internal destruction.
                Normal = {                  -- { BloodLoss_ML, Interval_ms, Arterial_Odds, InternalBleed_ArmorHit_Odds } - Extremely rapid, massive volume.
                    [0] = { 100, 400, 1, 1 }, -- Head
                    [1] = { 80, 500, 1, 1 }, -- Neck
                    [2] = { 70, 600, 1, 1 }, -- Upper Chest
                    [3] = { 60, 700, 2, 1 }, -- Lower Chest
                    [4] = { 50, 800, 2, 1 }, -- Upper Arms
                    [5] = { 40, 900, 3, 1 }, -- Lower Arms
                    [6] = { 35, 1000, 4, 2 }, -- Hands
                    [7] = { 55, 750, 2, 1 }, -- Upper Legs
                    [8] = { 45, 850, 3, 1 }, -- Lower Legs
                    [9] = { 38, 950, 4, 2 } -- Unknown/Feet
                },
            },
            BoneFracture = {
                Enabled = true,        -- Bone obliterated/shattered. Traumatic amputation highly likely for limbs.
                Odds = 1,              -- Guaranteed.
                Times = {              -- Natural healing time (minutes, without treatment). Effectively permanent / RP amputation.
                    [0] = { 300, 900 }, -- Head
                    [1] = { 300, 900 }, -- Neck
                    [2] = { 400, 1200 }, -- Upper Chest
                    [3] = { 400, 1200 }, -- Lower Chest
                    [4] = { 500, 1500 }, -- Upper Arms (Amputation)
                    [5] = { 500, 1500 }, -- Lower Arms (Amputation)
                    [6] = { 400, 1200 }, -- Hands (Amputation/Obliterated)
                    [7] = { 600, 1800 }, -- Upper Legs (Amputation)
                    [8] = { 600, 1800 }, -- Lower Legs (Amputation)
                    [9] = { 400, 1200 } -- Unknown/Feet (Amputation/Obliterated)
                }
            },
            Concussion = {
                Enabled = true,      -- Guaranteed severe concussion/TBI.
                Odds = 1,
                Times = {            -- Natural recovery time (minutes, without treatment). Extremely long.
                    [0] = { 90, 300 }, -- Head
                    [1] = { 80, 280 }, -- Neck
                    [2] = { 70, 250 }, -- Upper Chest
                    [3] = { 60, 220 }, -- Lower Chest
                    [4] = { 50, 200 }, -- Upper Arms
                    [5] = { 45, 180 }, -- Lower Arms
                    [6] = { 40, 160 }, -- Hands
                    [7] = { 50, 200 }, -- Upper Legs
                    [8] = { 45, 180 }, -- Lower Legs
                    [9] = { 40, 160 } -- Unknown/Feet
                }
            },
            Damage = {
                Enabled = true, -- Catastrophic, unsurvivable without plot armor.
                Odds = 1,
                Amounts = {     -- Max damage or near max.
                    [0] = 300,  -- Head (Lethal++)
                    [1] = 250,  -- Neck (Lethal++)
                    [2] = 200,  -- Upper Chest (Lethal++)
                    [3] = 180,  -- Lower Chest (Lethal++)
                    [4] = 150,  -- Upper Arms
                    [5] = 130,  -- Lower Arms
                    [6] = 110,  -- Hands
                    [7] = 160,  -- Upper Legs
                    [8] = 140,  -- Lower Legs
                    [9] = 120   -- Unknown/Feet
                },
            },
            Ragdoll = {
                Enabled = true,          -- Extreme force, thrown violently.
                Odds = 1,                -- Guaranteed.
                Times = {                -- Duration (milliseconds). Very long.
                    [0] = { 6000, 12000 }, -- Head
                    [1] = { 5000, 10000 }, -- Neck
                    [2] = { 5000, 10000 }, -- Upper Chest
                    [3] = { 4500, 9000 }, -- Lower Chest
                    [4] = { 4000, 8000 }, -- Upper Arms
                    [5] = { 3500, 7000 }, -- Lower Arms
                    [6] = { 3000, 6000 }, -- Hands
                    [7] = { 4500, 9000 }, -- Upper Legs
                    [8] = { 4000, 8000 }, -- Lower Legs
                    [9] = { 3500, 7000 } -- Unknown/Feet
                }
            },
            Shock = {
                Enabled = true,
                Odds = 1,       -- Guaranteed catastrophic shock.
                Intensity = 2.0 -- Maximum possible shock.
            },
            TBI = {
                Enabled = true, -- Guaranteed severe TBI.
                Odds = 1,
                Times = {       -- Duration of severe symptoms (seconds). Extremely long.
                    [0] = 300,  -- Head
                    [1] = 240,  -- Neck
                    [2] = 200,  -- Upper Chest
                    [3] = 180,  -- Lower Chest
                    [4] = 150,  -- Upper Arms
                    [5] = 140,  -- Lower Arms
                    [6] = 120,  -- Hands
                    [7] = 160,  -- Upper Legs
                    [8] = 150,  -- Lower Legs
                    [9] = 130   -- Unknown/Feet
                },
            },
            TunnelVision = {
                Enabled = true,           -- Complete blackout likely.
                Times = {                 -- Duration (milliseconds). Extremely long.
                    [0] = { 20000, 60000 }, -- Head
                    [1] = { 18000, 55000 }, -- Neck
                    [2] = { 16000, 50000 }, -- Upper Chest
                    [3] = { 15000, 48000 }, -- Lower Chest
                    [4] = { 12000, 40000 }, -- Upper Arms
                    [5] = { 10000, 35000 }, -- Lower Arms
                    [6] = { 9000, 30000 }, -- Hands
                    [7] = { 14000, 45000 }, -- Upper Legs
                    [8] = { 11000, 38000 }, -- Lower Legs
                    [9] = { 10000, 32000 } -- Unknown/Feet
                }
            }
        }
    }
}
