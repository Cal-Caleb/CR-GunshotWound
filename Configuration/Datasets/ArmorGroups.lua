ArmorGroups = {
    ---------------------------------------------------------------------------
    -- SECTION I: HELMETS
    ---------------------------------------------------------------------------

    -- [0] Vintage Infantry Helmet: NOT bullet rated.
    [0] = {
        Name = "Vintage Infantry Helmet",
        ProtectsAgainst = {
            -- Indexed by BoneGroup
            [0] = {
                -- Indexed by DamageGroup
                ["minor-blunt"] = {
                    DamageMulti = 1.0,   -- Higher means more damage, lower means less damage
                    FragmentChance = 0,  -- 1 in X odds of a round fragmenting on the armor
                    NumOfFragments = {}, -- Min/Max random variation to how many fragments to spawn
                    DamageGroup = "",     -- Name of the Fragmentation Damage Group
                    AllowEffects = {},   -- Table of effect names (ex: "BoneFracture") to permit regardless of armor stopping the round
                }
            },
        }
    },

    -- [1] Tactical Bump Helmet: impact only.
    [1] = {
        Name = "Tactical Bump Helmet",
        ProtectsAgainst = {
            [0] = {
                ["minor-blunt"]     = { 2.6, 0.2 },
                ["mid-blunt"]       = { 2.0, 0.4 },
                ["small-explosive"] = { 1.6, 1.0 },
            },
        }
    },

    -- [2] Standard Ballistic Helmet (IIIA): pistols/buck only.
    [2] = {
        Name = "Standard Ballistic Helmet",
        ProtectsAgainst = {
            [0] = {
                ["mid-blunt"]       = { 3.0, 0.4 },
                ["small-explosive"] = { 2.2, 0.7 },
                ["large-explosive"] = { 1.2, 1.0 },

                ["12g-GSW"]         = { 3.0, 1.1 },
                ["9MM-GSW"]         = { 4.0, 0.9 },
                ["45c-GSW"]         = { 3.6, 1.0 },
                ["10MM-GSW"]        = { 3.2, 1.1 },
                ["357MAG-GSW"]      = { 4.2, 0.95 }, -- 115 head dmg → ~3.7 hits
                ["57-GSW"]          = { 2.6, 1.3 },
            },
        }
    },

    -- [3] Advanced Cut Helmet (modern IIIA).
    [3] = {
        Name = "Advanced Cut Helmet",
        ProtectsAgainst = {
            [0] = {
                ["mid-blunt"]       = { 3.2, 0.4 },
                ["small-explosive"] = { 2.4, 0.7 },
                ["large-explosive"] = { 1.25, 1.0 },

                ["12g-GSW"]         = { 3.2, 1.1 },
                ["9MM-GSW"]         = { 4.2, 0.9 },
                ["45c-GSW"]         = { 3.8, 1.0 },
                ["10MM-GSW"]        = { 3.4, 1.1 },
                ["357MAG-GSW"]      = { 4.5, 0.95 }, -- ~3.9 hits
                ["57-GSW"]          = { 2.8, 1.3 },
            },
        }
    },

    -- [4] Heavy Combat Helmet: strong IIIA.
    [4] = {
        Name = "Heavy Combat Helmet",
        ProtectsAgainst = {
            [0] = {
                ["mid-blunt"]       = { 3.8, 0.3 },
                ["small-explosive"] = { 2.8, 0.5 },
                ["large-explosive"] = { 1.4, 1.0 },

                ["12g-GSW"]         = { 3.4, 0.9 },
                ["9MM-GSW"]         = { 4.6, 0.7 },
                ["45c-GSW"]         = { 4.1, 0.8 },
                ["10MM-GSW"]        = { 3.6, 0.9 },
                ["357MAG-GSW"]      = { 4.8, 0.8 }, -- ~4.2 hits
                ["57-GSW"]          = { 3.0, 1.1 },
            },
        }
    },

    -- [5] Heavy Assault Helmet w/ Visor: best IIIA coverage; not rifle rated.
    [5] = {
        Name = "Heavy Assault Helmet w/ Visor",
        ProtectsAgainst = {
            [0] = {
                ["heavy-blunt"]     = { 4.2, 0.5 },
                ["minor-sharp"]     = { 5.0, 0.1 },
                ["small-explosive"] = { 3.2, 0.3 },
                ["large-explosive"] = { 1.5, 1.0 },

                ["12g-GSW"]         = { 4.5, 0.15 },
                ["9MM-GSW"]         = { 5.2, 0.10 },
                ["45c-GSW"]         = { 4.8, 0.10 },
                ["10MM-GSW"]        = { 4.2, 0.12 },
                ["357MAG-GSW"]      = { 5.2, 0.11 }, -- ~4.5 hits
                ["57-GSW"]          = { 3.4, 0.20 },
            },
        }
    },

    ---------------------------------------------------------------------------
    -- SECTION II: VESTS, CARRIERS, & BODY ARMOR
    ---------------------------------------------------------------------------

    -- [6] Stab-Proof Vest (anti-blade only).
    [6] = {
        Name = "Stab-Proof Vest",
        ProtectsAgainst = {
            [2] = { ["minor-blunt"] = { 2.6, 0.4 }, ["mid-blunt"] = { 2.0, 0.6 }, ["minor-sharp"] = { 5.0, 0.1 }, ["mid-sharp"] = { 4.2, 0.2 } },
            [3] = { ["minor-blunt"] = { 2.6, 0.4 }, ["mid-blunt"] = { 2.0, 0.6 }, ["minor-sharp"] = { 5.0, 0.1 }, ["mid-sharp"] = { 4.2, 0.2 } },
        }
    },

    -- [7] Light Concealable Vest (Level II): pistols only.
    [7] = {
        Name = "Light Concealable Vest",
        ProtectsAgainst = {
            [2] = {
                ["9MM-GSW"]    = { 2.2, 1.2 }, -- target ~6–8 hits (assumes 9mm torso ~28–30)
                ["45c-GSW"]    = { 2.0, 1.3 },
                ["10MM-GSW"]   = { 1.7, 1.4 },
                ["357MAG-GSW"] = { 1.8, 1.25 }, -- 36 torso → ~5 hits
            },
            [3] = {
                ["9MM-GSW"]    = { 2.2, 1.2 },
                ["45c-GSW"]    = { 2.0, 1.3 },
                ["10MM-GSW"]   = { 1.7, 1.4 },
                ["357MAG-GSW"] = { 1.8, 1.25 }, -- 30 abdomen → ~6 hits
            },
        }
    },

    -- [8] Standard Overt Soft Armor (Level IIIA): pistols + buck; conservative 5.7.
    [8] = {
        Name = "Standard Overt Soft Armor",
        ProtectsAgainst = {
            [2] = {
                ["small-explosive"] = { 2.6, 0.8 },
                ["12g-GSW"]         = { 2.6, 1.0 }, -- buck
                ["9MM-GSW"]         = { 2.8, 0.8 }, -- ~9–10 hits
                ["45c-GSW"]         = { 2.6, 0.9 },
                ["10MM-GSW"]        = { 2.4, 1.0 },
                ["357MAG-GSW"]      = { 2.5, 0.85 }, -- 36 torso → ~9 hits
                ["57-GSW"]          = { 2.2, 1.2 },
            },
            [3] = {
                ["small-explosive"] = { 2.6, 0.8 },
                ["12g-GSW"]         = { 2.6, 1.0 },
                ["9MM-GSW"]         = { 2.8, 0.8 },
                ["45c-GSW"]         = { 2.6, 0.9 },
                ["10MM-GSW"]        = { 2.4, 1.0 },
                ["357MAG-GSW"]      = { 2.4, 0.85 }, -- 30 abdomen → ~8 hits
                ["57-GSW"]          = { 2.2, 1.2 },
            },
        }
    },

    -- [9] Chest Rig w/ Front Plate (~Level III steel, front only).
    [9] = {
        Name = "Chest Rig w/ Front Plate",
        ProtectsAgainst = {
            [2] = {
                -- pistols
                ["9MM-GSW"]    = { 4.0, 0.1 },
                ["45c-GSW"]    = { 4.0, 0.1 },
                ["10MM-GSW"]   = { 3.6, 0.12 },
                ["357MAG-GSW"] = { 4.0, 0.1 },
                ["12g-GSW"]    = { 3.4, 0.1 },
                ["57-GSW"]     = { 3.2, 0.15 },
                ["50AE-GSW"]   = { 2.6, 0.8 },

                -- rifle (Level III ball threats only)
                ["556-GSW"]    = { 3.6, 2.2 },
                ["300BLK-GSW"] = { 3.5, 2.3 }, -- 56 torso → ~6.2 hits
                ["762-GSW"]    = { 3.2, 2.5 },

                -- no .277 Fury / magnum rifles / .50 BMG
            },
        }
    },

    -- [10] Slick Plate Carrier (lightweight III+). No .50 BMG.
    [10] = {
        Name = "Slick Plate Carrier",
        ProtectsAgainst = {
            [2] = {
                ["9MM-GSW"]    = { 5.0, 0.0 },
                ["45c-GSW"]    = { 5.0, 0.0 },
                ["10MM-GSW"]   = { 4.5, 0.05 },
                ["357MAG-GSW"] = { 5.0, 0.0 },
                ["12g-GSW"]    = { 4.4, 0.0 },
                ["57-GSW"]     = { 4.0, 0.10 },
                ["50AE-GSW"]   = { 3.0, 0.7 },

                ["556-GSW"]    = { 4.2, 1.7 },
                ["300BLK-GSW"] = { 4.0, 1.8 }, -- 56 torso → ~7.1 hits
                ["762-GSW"]    = { 3.8, 1.9 },

                -- no .277 Fury / magnum rifles / .50 BMG
            },
            [3] = {
                ["9MM-GSW"]    = { 5.0, 0.0 },
                ["45c-GSW"]    = { 5.0, 0.0 },
                ["10MM-GSW"]   = { 4.5, 0.05 },
                ["357MAG-GSW"] = { 5.0, 0.0 },
                ["12g-GSW"]    = { 4.4, 0.0 },
                ["57-GSW"]     = { 4.0, 0.10 },
                ["50AE-GSW"]   = { 3.0, 0.7 },

                ["556-GSW"]    = { 4.2, 1.7 },
                ["300BLK-GSW"] = { 4.0, 1.8 },
                ["762-GSW"]    = { 3.8, 1.9 },
            },
        }
    },

    -- [11] Tactical Plate Carrier (Level III steel). No magnum rifles.
    [11] = {
        Name = "Tactical Plate Carrier",
        ProtectsAgainst = {
            [2] = {
                ["9MM-GSW"]    = { 4.6, 0.1 },
                ["45c-GSW"]    = { 4.6, 0.1 },
                ["10MM-GSW"]   = { 4.2, 0.12 },
                ["357MAG-GSW"] = { 4.6, 0.1 },
                ["12g-GSW"]    = { 4.0, 0.1 },
                ["57-GSW"]     = { 3.6, 0.20 },
                ["50AE-GSW"]   = { 2.8, 0.8 },

                ["556-GSW"]    = { 4.0, 2.1 },
                ["300BLK-GSW"] = { 3.8, 2.2 },
                ["762-GSW"]    = { 3.5, 2.4 },
            },
            [3] = {
                ["9MM-GSW"]    = { 4.6, 0.1 },
                ["45c-GSW"]    = { 4.6, 0.1 },
                ["10MM-GSW"]   = { 4.2, 0.12 },
                ["357MAG-GSW"] = { 4.6, 0.1 },
                ["12g-GSW"]    = { 4.0, 0.1 },
                ["57-GSW"]     = { 3.6, 0.20 },
                ["50AE-GSW"]   = { 2.8, 0.8 },

                ["556-GSW"]    = { 4.0, 2.1 },
                ["300BLK-GSW"] = { 3.8, 2.2 },
                ["762-GSW"]    = { 3.5, 2.4 },
            },
        }
    },

    -- [12] Advanced Plate Carrier (Level IV ceramic): adds .277 Fury.
    [12] = {
        Name = "Advanced Plate Carrier",
        ProtectsAgainst = {
            [2] = {
                ["heavy-blunt"]     = { 5.2, 0.0 },
                ["mid-sharp"]       = { 5.2, 0.0 },
                ["small-explosive"] = { 4.4, 0.1 },
                ["large-explosive"] = { 1.8, 0.9 },

                ["9MM-GSW"]         = { 6.0, 0.0 },
                ["45c-GSW"]         = { 6.0, 0.0 },
                ["10MM-GSW"]        = { 5.4, 0.05 },
                ["357MAG-GSW"]      = { 6.0, 0.0 },
                ["12g-GSW"]         = { 5.2, 0.0 },
                ["57-GSW"]          = { 4.8, 0.05 },
                ["50AE-GSW"]        = { 3.2, 0.6 },

                ["556-GSW"]         = { 5.0, 1.5 },
                ["300BLK-GSW"]      = { 4.8, 1.6 }, -- 56 torso → ~8.6 hits
                ["762-GSW"]         = { 4.5, 1.7 },
                ["277FURY-GSW"]     = { 3.8, 1.9 }, -- 65 torso → ~5.9 hits

                -- no .300 WM / .338 LM / .50 BMG
            },
            [3] = {
                ["heavy-blunt"]     = { 5.2, 0.0 },
                ["mid-sharp"]       = { 5.2, 0.0 },
                ["small-explosive"] = { 4.4, 0.1 },
                ["large-explosive"] = { 1.8, 0.9 },

                ["9MM-GSW"]         = { 6.0, 0.0 },
                ["45c-GSW"]         = { 6.0, 0.0 },
                ["10MM-GSW"]        = { 5.4, 0.05 },
                ["357MAG-GSW"]      = { 6.0, 0.0 },
                ["12g-GSW"]         = { 5.2, 0.0 },
                ["57-GSW"]          = { 4.8, 0.05 },
                ["50AE-GSW"]        = { 3.2, 0.6 },

                ["556-GSW"]         = { 5.0, 1.5 },
                ["300BLK-GSW"]      = { 4.8, 1.6 },
                ["762-GSW"]         = { 4.5, 1.7 },
                ["277FURY-GSW"]     = { 3.8, 1.9 },
            },
        }
    },

    -- [13] Heavy Assault Armor (IV plates + IIIA coverage).
    [13] = {
        Name = "Heavy Assault Armor",
        ProtectsAgainst = {
            [1] = { -- Neck soft (IIIA-like)
                ["small-explosive"] = { 2.6, 0.8 },
                ["12g-GSW"]         = { 2.6, 1.0 },
                ["9MM-GSW"]         = { 2.8, 0.8 },
                ["45c-GSW"]         = { 2.6, 0.9 },
                ["10MM-GSW"]        = { 2.4, 1.0 },
                ["357MAG-GSW"]      = { 2.5, 0.9 },
            },
            [2] = { -- Torso plates (hard, Level IV)
                ["heavy-blunt"]     = { 5.2, 0.0 },
                ["mid-sharp"]       = { 5.2, 0.0 },
                ["small-explosive"] = { 4.4, 0.1 },

                ["9MM-GSW"]         = { 6.2, 0.0 },
                ["45c-GSW"]         = { 6.2, 0.0 },
                ["10MM-GSW"]        = { 5.6, 0.05 },
                ["357MAG-GSW"]      = { 6.4, 0.0 },
                ["12g-GSW"]         = { 5.4, 0.0 },
                ["57-GSW"]          = { 5.0, 0.08 },
                ["50AE-GSW"]        = { 3.2, 0.6 },

                ["556-GSW"]         = { 5.0, 1.5 },
                ["300BLK-GSW"]      = { 4.8, 1.6 },
                ["762-GSW"]         = { 4.5, 1.7 },
                ["277FURY-GSW"]     = { 3.8, 1.9 },
            },
            [3] = { -- Abdomen/Groin (soft IIIA)
                ["small-explosive"] = { 2.6, 0.8 },
                ["12g-GSW"]         = { 2.6, 1.0 },
                ["9MM-GSW"]         = { 2.8, 0.8 },
                ["45c-GSW"]         = { 2.6, 0.9 },
                ["10MM-GSW"]        = { 2.4, 1.0 },
                ["357MAG-GSW"]      = { 2.4, 0.9 },
            },
            [4] = { -- Shoulders/Upper Arms (soft IIIA)
                ["small-explosive"] = { 2.6, 0.8 },
                ["9MM-GSW"]         = { 2.8, 0.8 },
                ["45c-GSW"]         = { 2.6, 0.9 },
                ["10MM-GSW"]        = { 2.4, 1.0 },
                ["357MAG-GSW"]      = { 2.4, 0.9 },
            },
            [5] = { -- Lower Arms (soft IIIA)
                ["small-explosive"] = { 2.6, 0.8 },
                ["9MM-GSW"]         = { 2.8, 0.8 },
                ["45c-GSW"]         = { 2.6, 0.9 },
                ["10MM-GSW"]        = { 2.4, 1.0 },
                ["357MAG-GSW"]      = { 2.4, 0.9 },
            },
        }
    },

    -- [14] EOD Suit: blast-focused; no ballistic guarantees.
    [14] = {
        Name = "EOD Suit",
        ProtectsAgainst = {
            [0] = { ["heavy-blunt"] = { 5.0, 0.1 }, ["small-explosive"] = { 5.6, 0.0 }, ["large-explosive"] = { 2.6, 0.2 } },
            [1] = { ["heavy-blunt"] = { 5.0, 0.1 }, ["small-explosive"] = { 5.6, 0.0 }, ["large-explosive"] = { 2.6, 0.2 } },
            [2] = { ["heavy-blunt"] = { 5.0, 0.1 }, ["mid-sharp"] = { 4.4, 0.1 }, ["small-explosive"] = { 5.6, 0.0 }, ["large-explosive"] = { 2.6, 0.2 } },
            [3] = { ["heavy-blunt"] = { 5.0, 0.1 }, ["mid-sharp"] = { 4.4, 0.1 }, ["small-explosive"] = { 5.6, 0.0 }, ["large-explosive"] = { 2.6, 0.2 } },
            [4] = { ["heavy-blunt"] = { 5.0, 0.1 }, ["small-explosive"] = { 5.6, 0.0 }, ["large-explosive"] = { 2.6, 0.2 } },
            [5] = { ["heavy-blunt"] = { 5.0, 0.1 }, ["small-explosive"] = { 5.6, 0.0 }, ["large-explosive"] = { 2.6, 0.2 } },
            [6] = { ["heavy-blunt"] = { 5.0, 0.1 }, ["small-explosive"] = { 5.6, 0.0 }, ["large-explosive"] = { 2.6, 0.2 } },
            [7] = { ["heavy-blunt"] = { 5.0, 0.1 }, ["small-explosive"] = { 5.6, 0.0 }, ["large-explosive"] = { 2.6, 0.2 } },
        }
    },
}
