---@diagnostic disable: err-nonstandard-symbol
GDWeaponG0 = {
    [`WEAPON_UNARMED`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 3, -- Head
                [1] = 2, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Odds = 2, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 35, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 25, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 3, -- Head // In Seconds
                [1] = 2, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 0.2, -- Upper Arms // In Seconds
                [5] = 0.2, -- Lower Arms // In Seconds
                [6] = 0.1, -- Hands // In Seconds
                [7] = 0.5, -- Upper Legs // In Seconds
                [8] = 0.5, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            LegsBypass = false, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 3, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 120, -- In Seconds
                MaximumTime = 600 -- In Seconds
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 15, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`WEAPON_NIGHTSTICK`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 5, -- Head
                [1] = 3, -- Neck
                [2] = 2, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 11, -- Neck // In Seconds
                [2] = 11, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 13, -- Upper Arms // In Seconds
                [5] = 12, -- Lower Arms // In Seconds
                [6] = 20, -- Hands // In Seconds
                [7] = 14, -- Upper Legs // In Seconds
                [8] = 13, -- Lower Legs // In Seconds
                [9] = 12, -- Unkown/Other // In Seconds
            },
            Odds = 40, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 40, -- Head // In Seconds
                [1] = 30, -- Neck // In Seconds
                [2] = 20, -- Upper Chest // In Seconds
                [3] = 20, -- Lower Chest // In Seconds
                [4] = 20, -- Upper Arms // In Seconds
                [5] = 20, -- Lower Arms // In Seconds
                [6] = 20, -- Hands // In Seconds
                [7] = 20, -- Upper Legs // In Seconds
                [8] = 20, -- Lower Legs // In Seconds
                [9] = 20, -- Unkown/Other // In Seconds
            },
            Odds = 22, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 4, -- Head // In Seconds
                [1] = 3, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 0.4, -- Upper Arms // In Seconds
                [5] = 0.4, -- Lower Arms // In Seconds
                [6] = 0.2, -- Hands // In Seconds
                [7] = 0.8, -- Upper Legs // In Seconds
                [8] = 0.8, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 4, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 120, -- In Seconds
                MaximumTime = 600 -- In Seconds
            },
            Odds = 27, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 13, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`WEAPON_GOLFCLUB`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 5, -- Head
                [1] = 3, -- Neck
                [2] = 2, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 11, -- Neck // In Seconds
                [2] = 11, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 13, -- Upper Arms // In Seconds
                [5] = 12, -- Lower Arms // In Seconds
                [6] = 20, -- Hands // In Seconds
                [7] = 14, -- Upper Legs // In Seconds
                [8] = 13, -- Lower Legs // In Seconds
                [9] = 12, -- Unkown/Other // In Seconds
            },
            Odds = 40, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 40, -- Head // In Seconds
                [1] = 30, -- Neck // In Seconds
                [2] = 20, -- Upper Chest // In Seconds
                [3] = 20, -- Lower Chest // In Seconds
                [4] = 20, -- Upper Arms // In Seconds
                [5] = 20, -- Lower Arms // In Seconds
                [6] = 20, -- Hands // In Seconds
                [7] = 20, -- Upper Legs // In Seconds
                [8] = 20, -- Lower Legs // In Seconds
                [9] = 20, -- Unkown/Other // In Seconds
            },
            Odds = 22, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 4, -- Head // In Seconds
                [1] = 3, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 0.4, -- Upper Arms // In Seconds
                [5] = 0.4, -- Lower Arms // In Seconds
                [6] = 0.2, -- Hands // In Seconds
                [7] = 0.8, -- Upper Legs // In Seconds
                [8] = 0.8, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 4, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 120, -- In Seconds
                MaximumTime = 600 -- In Seconds
            },
            Odds = 27, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 13, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`WEAPON_SNOWBALL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 2, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = false, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 35, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = false, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 25, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 3, -- Head // In Seconds
                [1] = 2, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 0.2, -- Upper Arms // In Seconds
                [5] = 0.2, -- Lower Arms // In Seconds
                [6] = 0.1, -- Hands // In Seconds
                [7] = 0.5, -- Upper Legs // In Seconds
                [8] = 0.5, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            LegsBypass = false, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 3, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = false, -- Enable this Module?
            Times = {
                MinimumTime = 120, -- In Seconds
                MaximumTime = 600 -- In Seconds
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = false, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 15, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`WEAPON_GARBAGEBAG`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 3, -- Head
                [1] = 2, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Odds = 2, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 35, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 25, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 3, -- Head // In Seconds
                [1] = 2, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 0.2, -- Upper Arms // In Seconds
                [5] = 0.2, -- Lower Arms // In Seconds
                [6] = 0.1, -- Hands // In Seconds
                [7] = 0.5, -- Upper Legs // In Seconds
                [8] = 0.5, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            LegsBypass = false, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 3, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 120, -- In Seconds
                MaximumTime = 600 -- In Seconds
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 15, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`WEAPON_POOLCUE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 5, -- Head
                [1] = 3, -- Neck
                [2] = 2, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 11, -- Neck // In Seconds
                [2] = 11, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 13, -- Upper Arms // In Seconds
                [5] = 12, -- Lower Arms // In Seconds
                [6] = 20, -- Hands // In Seconds
                [7] = 14, -- Upper Legs // In Seconds
                [8] = 13, -- Lower Legs // In Seconds
                [9] = 12, -- Unkown/Other // In Seconds
            },
            Odds = 40, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 40, -- Head // In Seconds
                [1] = 30, -- Neck // In Seconds
                [2] = 20, -- Upper Chest // In Seconds
                [3] = 20, -- Lower Chest // In Seconds
                [4] = 20, -- Upper Arms // In Seconds
                [5] = 20, -- Lower Arms // In Seconds
                [6] = 20, -- Hands // In Seconds
                [7] = 20, -- Upper Legs // In Seconds
                [8] = 20, -- Lower Legs // In Seconds
                [9] = 20, -- Unkown/Other // In Seconds
            },
            Odds = 22, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 4, -- Head // In Seconds
                [1] = 3, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 0.4, -- Upper Arms // In Seconds
                [5] = 0.4, -- Lower Arms // In Seconds
                [6] = 0.2, -- Hands // In Seconds
                [7] = 0.8, -- Upper Legs // In Seconds
                [8] = 0.8, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 4, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 120, -- In Seconds
                MaximumTime = 600 -- In Seconds
            },
            Odds = 27, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 13, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`WEAPON_BRIEFCASE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 3, -- Head
                [1] = 2, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Odds = 2, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 35, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 25, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 3, -- Head // In Seconds
                [1] = 2, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 0.2, -- Upper Arms // In Seconds
                [5] = 0.2, -- Lower Arms // In Seconds
                [6] = 0.1, -- Hands // In Seconds
                [7] = 0.5, -- Upper Legs // In Seconds
                [8] = 0.5, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            LegsBypass = false, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 3, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 120, -- In Seconds
                MaximumTime = 600 -- In Seconds
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 15, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`WEAPON_BRIEFCASE_02`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 3, -- Head
                [1] = 2, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Odds = 2, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 35, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 25, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 3, -- Head // In Seconds
                [1] = 2, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 0.2, -- Upper Arms // In Seconds
                [5] = 0.2, -- Lower Arms // In Seconds
                [6] = 0.1, -- Hands // In Seconds
                [7] = 0.5, -- Upper Legs // In Seconds
                [8] = 0.5, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            LegsBypass = false, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 3, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 120, -- In Seconds
                MaximumTime = 600 -- In Seconds
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 15, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`WEAPON_BALL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 2, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = false, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 35, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = false, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 25, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 3, -- Head // In Seconds
                [1] = 2, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 0.2, -- Upper Arms // In Seconds
                [5] = 0.2, -- Lower Arms // In Seconds
                [6] = 0.1, -- Hands // In Seconds
                [7] = 0.5, -- Upper Legs // In Seconds
                [8] = 0.5, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            LegsBypass = false, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 3, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = false, -- Enable this Module?
            Times = {
                MinimumTime = 120, -- In Seconds
                MaximumTime = 600 -- In Seconds
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = false, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 15, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`SNOWBALL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 2, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = false, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 35, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = false, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 25, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 3, -- Head // In Seconds
                [1] = 2, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 0.2, -- Upper Arms // In Seconds
                [5] = 0.2, -- Lower Arms // In Seconds
                [6] = 0.1, -- Hands // In Seconds
                [7] = 0.5, -- Upper Legs // In Seconds
                [8] = 0.5, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            LegsBypass = false, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 3, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = false, -- Enable this Module?
            Times = {
                MinimumTime = 120, -- In Seconds
                MaximumTime = 600 -- In Seconds
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = false, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 15, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    }
}
GDWeaponG1 = {
    [`WEAPON_HAMMER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 7, -- Head
                [1] = 5, -- Neck
                [2] = 4, -- Upper Chest
                [3] = 3, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 3, -- Unkown/Other
            },
            Odds = 2, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 9, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 60, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 5, -- Head // In Seconds
                [1] = 4, -- Neck // In Seconds
                [2] = 3.5, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 0.5, -- Upper Arms // In Seconds
                [5] = 0.3, -- Lower Arms // In Seconds
                [6] = 0.2, -- Hands // In Seconds
                [7] = 0.7, -- Upper Legs // In Seconds
                [8] = 0.5, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 3, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`WEAPON_BAT`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 7, -- Head
                [1] = 5, -- Neck
                [2] = 4, -- Upper Chest
                [3] = 3, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 3, -- Unkown/Other
            },
            Odds = 2, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 14, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 60, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 7, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 5, -- Head // In Seconds
                [1] = 4, -- Neck // In Seconds
                [2] = 3.5, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 0.5, -- Upper Arms // In Seconds
                [5] = 0.3, -- Lower Arms // In Seconds
                [6] = 0.2, -- Hands // In Seconds
                [7] = 0.7, -- Upper Legs // In Seconds
                [8] = 0.5, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 3, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    },
    [`WEAPON_KNUCKLE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 7, -- Head
                [1] = 5, -- Neck
                [2] = 4, -- Upper Chest
                [3] = 3, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 3, -- Unkown/Other
            },
            Odds = 2, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 9, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 60, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 5, -- Head // In Seconds
                [1] = 4, -- Neck // In Seconds
                [2] = 3.5, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 0.5, -- Upper Arms // In Seconds
                [5] = 0.3, -- Lower Arms // In Seconds
                [6] = 0.2, -- Hands // In Seconds
                [7] = 0.7, -- Upper Legs // In Seconds
                [8] = 0.5, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 3, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        }
    }
}
GDWeaponG2 = {
    [`WEAPON_WRENCH`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 13, -- Head
                [1] = 8, -- Neck
                [2] = 9, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 5, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 4, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 3, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        },
        TBI = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [1] = 90, -- Neck // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [2] = 60, -- Upper Chest // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [3] = 50, -- Lower Chest // In HoSecondsurs // How long we hover in Stage 2 TBI (Severe Stage)
                [4] = 50, -- Upper Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [5] = 40, -- Lower Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [6] = 30, -- Hands // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [7] = 50, -- Upper Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [8] = 40, -- Lower Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [9] = 50, -- Unkown/Other // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
            },
            Odds = 10, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_CROWBAR`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 13, -- Head
                [1] = 8, -- Neck
                [2] = 9, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 5, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 4, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 3, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        },
        TBI = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [1] = 90, -- Neck // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [2] = 60, -- Upper Chest // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [3] = 50, -- Lower Chest // In HoSecondsurs // How long we hover in Stage 2 TBI (Severe Stage)
                [4] = 50, -- Upper Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [5] = 40, -- Lower Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [6] = 30, -- Hands // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [7] = 50, -- Upper Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [8] = 40, -- Lower Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [9] = 50, -- Unkown/Other // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
            },
            Odds = 10, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_FALL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 13, -- Head
                [1] = 8, -- Neck
                [2] = 9, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 5, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 4, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 3, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        },
        TBI = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [1] = 90, -- Neck // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [2] = 60, -- Upper Chest // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [3] = 50, -- Lower Chest // In HoSecondsurs // How long we hover in Stage 2 TBI (Severe Stage)
                [4] = 50, -- Upper Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [5] = 40, -- Lower Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [6] = 30, -- Hands // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [7] = 50, -- Upper Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [8] = 40, -- Lower Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [9] = 50, -- Unkown/Other // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
            },
            Odds = 10, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_HIT_BY_WATER_CANNON`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 13, -- Head
                [1] = 8, -- Neck
                [2] = 9, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 5, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 4, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 3, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        },
        TBI = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [1] = 90, -- Neck // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [2] = 60, -- Upper Chest // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [3] = 50, -- Lower Chest // In HoSecondsurs // How long we hover in Stage 2 TBI (Severe Stage)
                [4] = 50, -- Upper Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [5] = 40, -- Lower Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [6] = 30, -- Hands // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [7] = 50, -- Upper Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [8] = 40, -- Lower Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [9] = 50, -- Unkown/Other // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
            },
            Odds = 10, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_RAMMED_BY_CAR`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 13, -- Head
                [1] = 8, -- Neck
                [2] = 9, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 5, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 8, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 3, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        },
        TBI = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [1] = 90, -- Neck // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [2] = 60, -- Upper Chest // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [3] = 50, -- Lower Chest // In HoSecondsurs // How long we hover in Stage 2 TBI (Severe Stage)
                [4] = 50, -- Upper Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [5] = 40, -- Lower Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [6] = 30, -- Hands // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [7] = 50, -- Upper Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [8] = 40, -- Lower Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [9] = 50, -- Unkown/Other // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
            },
            Odds = 10, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_RUN_OVER_BY_CAR`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 13, -- Head
                [1] = 8, -- Neck
                [2] = 9, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 5, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 8, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 3, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        },
        TBI = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [1] = 90, -- Neck // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [2] = 60, -- Upper Chest // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [3] = 50, -- Lower Chest // In HoSecondsurs // How long we hover in Stage 2 TBI (Severe Stage)
                [4] = 50, -- Upper Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [5] = 40, -- Lower Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [6] = 30, -- Hands // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [7] = 50, -- Upper Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [8] = 40, -- Lower Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [9] = 50, -- Unkown/Other // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
            },
            Odds = 10, -- Every X Hits, do this module.
        }
    },
    [`VEHICLE_WEAPON_WATER_CANNON`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 13, -- Head
                [1] = 8, -- Neck
                [2] = 9, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 5, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 4, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 3, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        },
        TBI = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [1] = 90, -- Neck // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [2] = 60, -- Upper Chest // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [3] = 50, -- Lower Chest // In HoSecondsurs // How long we hover in Stage 2 TBI (Severe Stage)
                [4] = 50, -- Upper Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [5] = 40, -- Lower Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [6] = 30, -- Hands // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [7] = 50, -- Upper Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [8] = 40, -- Lower Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [9] = 50, -- Unkown/Other // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
            },
            Odds = 10, -- Every X Hits, do this module.
        }
    },
    [`DIR_WATER_HYDRANT`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 13, -- Head
                [1] = 8, -- Neck
                [2] = 9, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 5, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 13, -- Neck // In Seconds
                [2] = 15, -- Upper Chest // In Seconds
                [3] = 15, -- Lower Chest // In Seconds
                [4] = 15, -- Upper Arms // In Seconds
                [5] = 15, -- Lower Arms // In Seconds
                [6] = 15, -- Hands // In Seconds
                [7] = 15, -- Upper Legs // In Seconds
                [8] = 15, -- Lower Legs // In Seconds
                [9] = 15, -- Unkown/Other // In Seconds
            },
            Odds = 4, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds
                [1] = 0, -- Neck // In Seconds
                [2] = 0, -- Upper Chest // In Seconds
                [3] = 0, -- Lower Chest // In Seconds
                [4] = 0, -- Upper Arms // In Seconds
                [5] = 0, -- Lower Arms // In Seconds
                [6] = 0, -- Hands // In Seconds
                [7] = 0, -- Upper Legs // In Seconds
                [8] = 0, -- Lower Legs // In Seconds
                [9] = 0, -- Unkown/Other // In Seconds
            },
            Odds = 5, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Concussion = {
            --[[
                NOTE
            ]]
            Enabled = true, -- Enable this Module?
            Times = {
                MinimumTime = 600, -- In Seconds
                MaximumTime = 1200 -- In Seconds
            },
            Odds = 3, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 4, -- Every X Hits, do this module.
        },
        Penetration = {
            ShallowPenetration = false,
            DeepPenetration = false
        },
        TBI = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 120, -- Head // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [1] = 90, -- Neck // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [2] = 60, -- Upper Chest // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [3] = 50, -- Lower Chest // In HoSecondsurs // How long we hover in Stage 2 TBI (Severe Stage)
                [4] = 50, -- Upper Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [5] = 40, -- Lower Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [6] = 30, -- Hands // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [7] = 50, -- Upper Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [8] = 40, -- Lower Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                [9] = 50, -- Unkown/Other // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
            },
            Odds = 10, -- Every X Hits, do this module.
        }
    }
}

GDWeaponG3 = {
    [`WEAPON_KNIFE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 1, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 45, -- Head
                [1] = 30, -- Neck
                [2] = 15, -- Upper Chest
                [3] = 3, -- Lower Chest
                [4] = 3, -- Upper Arms
                [5] = 3, -- Lower Arms
                [6] = 3, -- Hands
                [7] = 3, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 3, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 4, -- Upper Chest // In Seconds
                [3] = 6, -- Lower Chest // In Seconds
                [4] = 5, -- Upper Arms // In Seconds
                [5] = 6, -- Lower Arms // In Seconds
                [6] = 3, -- Hands // In Seconds
                [7] = 5, -- Upper Legs // In Seconds
                [8] = 6, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_ANIMAL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 1, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 45, -- Head
                [1] = 30, -- Neck
                [2] = 15, -- Upper Chest
                [3] = 3, -- Lower Chest
                [4] = 3, -- Upper Arms
                [5] = 3, -- Lower Arms
                [6] = 3, -- Hands
                [7] = 3, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 3, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 4, -- Upper Chest // In Seconds
                [3] = 6, -- Lower Chest // In Seconds
                [4] = 5, -- Upper Arms // In Seconds
                [5] = 6, -- Lower Arms // In Seconds
                [6] = 3, -- Hands // In Seconds
                [7] = 5, -- Upper Legs // In Seconds
                [8] = 6, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_COUGAR`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 1, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 45, -- Head
                [1] = 30, -- Neck
                [2] = 15, -- Upper Chest
                [3] = 3, -- Lower Chest
                [4] = 3, -- Upper Arms
                [5] = 3, -- Lower Arms
                [6] = 3, -- Hands
                [7] = 3, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 3, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 4, -- Upper Chest // In Seconds
                [3] = 6, -- Lower Chest // In Seconds
                [4] = 5, -- Upper Arms // In Seconds
                [5] = 6, -- Lower Arms // In Seconds
                [6] = 3, -- Hands // In Seconds
                [7] = 5, -- Upper Legs // In Seconds
                [8] = 6, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_BOTTLE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 1, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 45, -- Head
                [1] = 30, -- Neck
                [2] = 15, -- Upper Chest
                [3] = 3, -- Lower Chest
                [4] = 3, -- Upper Arms
                [5] = 3, -- Lower Arms
                [6] = 3, -- Hands
                [7] = 3, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 3, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 4, -- Upper Chest // In Seconds
                [3] = 6, -- Lower Chest // In Seconds
                [4] = 5, -- Upper Arms // In Seconds
                [5] = 6, -- Lower Arms // In Seconds
                [6] = 3, -- Hands // In Seconds
                [7] = 5, -- Upper Legs // In Seconds
                [8] = 6, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_DAGGER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 1, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 45, -- Head
                [1] = 30, -- Neck
                [2] = 15, -- Upper Chest
                [3] = 3, -- Lower Chest
                [4] = 3, -- Upper Arms
                [5] = 3, -- Lower Arms
                [6] = 3, -- Hands
                [7] = 3, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 3, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 4, -- Upper Chest // In Seconds
                [3] = 6, -- Lower Chest // In Seconds
                [4] = 5, -- Upper Arms // In Seconds
                [5] = 6, -- Lower Arms // In Seconds
                [6] = 3, -- Hands // In Seconds
                [7] = 5, -- Upper Legs // In Seconds
                [8] = 6, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_SWITCHBLADE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 1, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 45, -- Head
                [1] = 30, -- Neck
                [2] = 15, -- Upper Chest
                [3] = 3, -- Lower Chest
                [4] = 3, -- Upper Arms
                [5] = 3, -- Lower Arms
                [6] = 3, -- Hands
                [7] = 3, -- Upper Legs
                [8] = 3, -- Lower Legs
                [9] = 3, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 4, -- Upper Chest // In Seconds
                [3] = 6, -- Lower Chest // In Seconds
                [4] = 5, -- Upper Arms // In Seconds
                [5] = 6, -- Lower Arms // In Seconds
                [6] = 3, -- Hands // In Seconds
                [7] = 5, -- Upper Legs // In Seconds
                [8] = 6, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        }
    }
}

GDWeaponG4 = {
    [`WEAPON_BATTLEAXE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 2, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 50, -- Head
                [1] = 35, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 7, -- Upper Arms
                [5] = 7, -- Lower Arms
                [6] = 7, -- Hands
                [7] = 7, -- Upper Legs
                [8] = 7, -- Lower Legs
                [9] = 7, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 3, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 3, -- Lower Legs // In Seconds
                [9] = 3, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_HATCHET`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 2, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 50, -- Head
                [1] = 35, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 7, -- Upper Arms
                [5] = 7, -- Lower Arms
                [6] = 7, -- Hands
                [7] = 7, -- Upper Legs
                [8] = 7, -- Lower Legs
                [9] = 7, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 3, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 3, -- Lower Legs // In Seconds
                [9] = 3, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_MACHETE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 2, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 50, -- Head
                [1] = 35, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 7, -- Upper Arms
                [5] = 7, -- Lower Arms
                [6] = 7, -- Hands
                [7] = 7, -- Upper Legs
                [8] = 7, -- Lower Legs
                [9] = 7, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 3, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 3, -- Lower Legs // In Seconds
                [9] = 3, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        }
    },
    [`VEHICLE_WEAPON_ROTORS`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 2, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 50, -- Head
                [1] = 35, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 7, -- Upper Arms
                [5] = 7, -- Lower Arms
                [6] = 7, -- Hands
                [7] = 7, -- Upper Legs
                [8] = 7, -- Lower Legs
                [9] = 7, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 3, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 3, -- Lower Legs // In Seconds
                [9] = 3, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        }
    }
}

GDWeaponG5 = {
    [`WEAPON_PISTOL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_pistol_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_COMBATPISTOL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_APPISTOL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_MICROSMG`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_SMG`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_smg_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_ASSAULTSMG`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_SNSPISTOL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_snspistol_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_VINTAGEPISTOL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_COMBATPDW`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_MARKSMANPISTOL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_MINISMG`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_MUSKET`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_REVOLVER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_revolver_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_MACHINEPISTOL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_HEAVYPISTOL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_GUSENBERG`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 13, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 10, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 10, -- Lower Legs
                [9] = 10, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 5, -- Head
                [1] = 5, -- Neck
                [2] = 3, -- Upper Chest
                [3] = 2, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 5, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 16, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    }
}

GDWeaponG6 = {
    [`WEAPON_ASSAULTRIFLE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_CARBINERIFLE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_ADVANCEDRIFLE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_SNIPERRIFLE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_MARKSMANRIFLE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_COMPACTRIFLE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_SPECIALCARBINE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_BULLPUPRIFLE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_assaultrifle_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_carbinerifle_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_marksmanrifle_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_specialcarbine_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_bullpuprifle_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 4, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 50, -- Neck
                [2] = 40, -- Upper Chest
                [3] = 23, -- Lower Chest
                [4] = 20, -- Upper Arms
                [5] = 20, -- Lower Arms
                [6] = 10, -- Hands
                [7] = 20, -- Upper Legs
                [8] = 20, -- Lower Legs
                [9] = 20, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 10, -- Neck
                [2] = 6, -- Upper Chest
                [3] = 4, -- Lower Chest
                [4] = 2, -- Upper Arms
                [5] = 2, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 2, -- Upper Legs
                [8] = 2, -- Lower Legs
                [9] = 4, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 3, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    }
}

GDWeaponG7 = {
    [`WEAPON_PISTOL50`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_MG`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_COMBATMG`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_combatmg_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_HEAVYSNIPER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_heavysniper_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_REMOTESNIPER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_MINIGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`VEHICLE_WEAPON_TURRET_INSURGENT`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`VEHICLE_WEAPON_TURRET_TECHNICAL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`VEHICLE_WEAPON_NOSE_TURRET_VALKYRIE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`VEHICLE_WEAPON_TURRET_LIMO`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`VEHICLE_WEAPON_CANNON_BLAZER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`VEHICLE_WEAPON_TURRET_BOXVILLE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`VEHICLE_WEAPON_RUINER_BULLET`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 5, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 50, -- Lower Chest
                [4] = 30, -- Upper Arms
                [5] = 25, -- Lower Arms
                [6] = 20, -- Hands
                [7] = 30, -- Upper Legs
                [8] = 25, -- Lower Legs
                [9] = 40, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 20, -- Head
                [1] = 20, -- Neck
                [2] = 12, -- Upper Chest
                [3] = 8, -- Lower Chest
                [4] = 4, -- Upper Arms
                [5] = 4, -- Lower Arms
                [6] = 4, -- Hands
                [7] = 4, -- Upper Legs
                [8] = 4, -- Lower Legs
                [9] = 8, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 1, -- Lower Chest // In Seconds
                [4] = 1, -- Upper Arms // In Seconds
                [5] = 1, -- Lower Arms // In Seconds
                [6] = 1, -- Hands // In Seconds
                [7] = 1, -- Upper Legs // In Seconds
                [8] = 1, -- Lower Legs // In Seconds
                [9] = 1, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 2, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = true, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 2.0, -- How Intense is the Shock Effect
            Odds = 5, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    }
}

GDWeaponG8 = {
    [`WEAPON_PUMPSHOTGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 25, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 15, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.5 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 4, -- Upper Arms // In Seconds
                [5] = 5, -- Lower Arms // In Seconds
                [6] = 6, -- Hands // In Seconds
                [7] = 4, -- Upper Legs // In Seconds
                [8] = 5, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 10, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`weapon_pumpshotgun_mk2`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 25, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 15, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.5 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 4, -- Upper Arms // In Seconds
                [5] = 5, -- Lower Arms // In Seconds
                [6] = 6, -- Hands // In Seconds
                [7] = 4, -- Upper Legs // In Seconds
                [8] = 5, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 10, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_SAWNOFFSHOTGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 25, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 15, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 4, -- Upper Arms // In Seconds
                [5] = 5, -- Lower Arms // In Seconds
                [6] = 6, -- Hands // In Seconds
                [7] = 4, -- Upper Legs // In Seconds
                [8] = 5, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 10, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_ASSAULTSHOTGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 25, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 15, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.75 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 4, -- Upper Arms // In Seconds
                [5] = 5, -- Lower Arms // In Seconds
                [6] = 6, -- Hands // In Seconds
                [7] = 4, -- Upper Legs // In Seconds
                [8] = 5, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 10, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_BULLPUPSHOTGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 25, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 15, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.25 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 4, -- Upper Arms // In Seconds
                [5] = 5, -- Lower Arms // In Seconds
                [6] = 6, -- Hands // In Seconds
                [7] = 4, -- Upper Legs // In Seconds
                [8] = 5, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 10, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_HEAVYSHOTGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 25, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 15, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.8 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 4, -- Upper Arms // In Seconds
                [5] = 5, -- Lower Arms // In Seconds
                [6] = 6, -- Hands // In Seconds
                [7] = 4, -- Upper Legs // In Seconds
                [8] = 5, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 10, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_DBSHOTGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 25, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 15, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.6 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 4, -- Upper Arms // In Seconds
                [5] = 5, -- Lower Arms // In Seconds
                [6] = 6, -- Hands // In Seconds
                [7] = 4, -- Upper Legs // In Seconds
                [8] = 5, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 10, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_AUTOSHOTGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 25, -- Neck
                [2] = 20, -- Upper Chest
                [3] = 15, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.2 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 2, -- Upper Chest // In Seconds
                [3] = 3, -- Lower Chest // In Seconds
                [4] = 4, -- Upper Arms // In Seconds
                [5] = 5, -- Lower Arms // In Seconds
                [6] = 6, -- Hands // In Seconds
                [7] = 4, -- Upper Legs // In Seconds
                [8] = 5, -- Lower Legs // In Seconds
                [9] = 6, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 10, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 4.5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 1.5, -- Upper Arms // In Seconds
                [5] = 1.3, -- Lower Arms // In Seconds
                [6] = 1.2, -- Hands // In Seconds
                [7] = 1.7, -- Upper Legs // In Seconds
                [8] = 1.5, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Paralyzation = {
            Enabled = true, -- Enable this Module?
            DeepPenetration = false, -- Can this weapon paralyze from a front hit
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 20, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    }
}

GDWeaponG9 = {
    [`WEAPON_GRENADELAUNCHER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.5 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 5,
            NoOfBleedoutsMax = 10
        }
    },
    [`WEAPON_GRENADE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.5 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 5,
            NoOfBleedoutsMax = 10
        }
    },
    [`WEAPON_STICKYBOMB`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.25 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 5,
            NoOfBleedoutsMax = 10
        }
    },
    [`WEAPON_FIREWORK`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 90, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 20, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.25 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 2,
            NoOfBleedoutsMax = 5
        }
    },
    [`FIREWORK`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 90, -- Head
                [1] = 40, -- Neck
                [2] = 30, -- Upper Chest
                [3] = 20, -- Lower Chest
                [4] = 10, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 2, -- Hands
                [7] = 10, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 2, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.25 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 2,
            NoOfBleedoutsMax = 5
        }
    },
    [`WEAPON_PROXMINE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.25 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 5,
            NoOfBleedoutsMax = 10
        }
    },
    [`STICKYBOMB`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.25 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 5,
            NoOfBleedoutsMax = 10
        }
    },
    [`WEAPON_COMPACTLAUNCHER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.5 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 5,
            NoOfBleedoutsMax = 10
        }
    },
    [`WEAPON_PIPEBOMB`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.5 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 5,
            NoOfBleedoutsMax = 10
        }
    },
    [`GRENADE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.5 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 5,
            NoOfBleedoutsMax = 10
        }
    },
    [`GRENADELAUNCHER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.5 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 5,
            NoOfBleedoutsMax = 10
        }
    }
}

GDWeaponG10 = {
    [`WEAPON_RPG`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`WEAPON_PASSENGER_ROCKET`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`WEAPON_AIRSTRIKE_ROCKET`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`WEAPON_STINGER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`WEAPON_VEHICLE_ROCKET`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`WEAPON_EXPLOSION`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`WEAPON_HOMINGLAUNCHER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`WEAPON_RAILGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`WEAPON_AIR_DEFENCE_GUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`VEHICLE_WEAPON_TANK`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`VEHICLE_WEAPON_SPACE_ROCKET`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`VEHICLE_WEAPON_PLANE_ROCKET`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`VEHICLE_WEAPON_PLAYER_HUNTER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`ROCKET`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`TANKSHELL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`HI_OCTANE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`CAR`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`PLANE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`PETROL_PUMP`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`BIKE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`BOAT`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`SHIP_DESTROY`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`TRUCK`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 0.1 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`TRAIN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`BARREL`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`PROPANE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`BLIMP`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`TANKER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`PLANE_ROCKET`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`GAS_TANK`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`GAS_CANISTER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`PROXMINE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    },
    [`VALKYRIE_CANNON`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 3, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 200, -- Head
                [1] = 90, -- Neck
                [2] = 80, -- Upper Chest
                [3] = 60, -- Lower Chest
                [4] = 50, -- Upper Arms
                [5] = 40, -- Lower Arms
                [6] = 30, -- Hands
                [7] = 50, -- Upper Legs
                [8] = 40, -- Lower Legs
                [9] = 30, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
            DamageFalloffMulti = 1.0 -- Damage = Damage Amount / (Distance * Damage Falloff Multiplier)
            --[[
                Anything Below 1 will increase the damage above the set value if the distance is too close.
            ]]
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 10, -- Head
                [1] = 5, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 1, -- Head // In Seconds
                [1] = 1, -- Neck // In Seconds
                [2] = 1, -- Upper Chest // In Seconds
                [3] = 2, -- Lower Chest // In Seconds
                [4] = 3, -- Upper Arms // In Seconds
                [5] = 4, -- Lower Arms // In Seconds
                [6] = 5, -- Hands // In Seconds
                [7] = 3, -- Upper Legs // In Seconds
                [8] = 4, -- Lower Legs // In Seconds
                [9] = 5, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
            OddsOf2ndBleedout = 9999999, -- Every X Hits will half bleedout time
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 7, -- Head // In Seconds
                [1] = 5, -- Neck // In Seconds
                [2] = 5, -- Upper Chest // In Seconds
                [3] = 4, -- Lower Chest // In Seconds
                [4] = 2, -- Upper Arms // In Seconds
                [5] = 2, -- Lower Arms // In Seconds
                [6] = 2, -- Hands // In Seconds
                [7] = 2, -- Upper Legs // In Seconds
                [8] = 2, -- Lower Legs // In Seconds
                [9] = 2, -- Unkown/Other // In Seconds
            },
            LegsBypass = true, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.5, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        },
        BoneFracture = {
            Enabled = true, -- Do we enable this Module?
            AllowNaturalHealing = true,
            Times = {
                [0] = 2, -- Head // In Hours
                [1] = 1, -- Neck // In Hours
                [2] = 1, -- Upper Chest // In Hours
                [3] = 1, -- Lower Chest // In Hours
                [4] = 1, -- Upper Arms // In Hours
                [5] = 1, -- Lower Arms // In Hours
                [6] = 1, -- Hands // In Hours
                [7] = 1, -- Upper Legs // In Hours
                [8] = 1, -- Lower Legs // In Hours
                [9] = 1, -- Unkown/Other // In Hours
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        MultiBleed = {
            NoOfBleedoutsMin = 20,
            NoOfBleedoutsMax = 30
        }
    }
}

GDWeaponG11 = {
    [`WEAPON_MOLOTOV`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 8, -- Head
                [1] = 7, -- Neck
                [2] = 7, -- Upper Chest
                [3] = 6, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_FLARE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 8, -- Head
                [1] = 7, -- Neck
                [2] = 7, -- Upper Chest
                [3] = 6, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_FLAREGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 8, -- Head
                [1] = 7, -- Neck
                [2] = 7, -- Upper Chest
                [3] = 6, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`MOLOTOV`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 8, -- Head
                [1] = 7, -- Neck
                [2] = 7, -- Upper Chest
                [3] = 6, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`FLARE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 8, -- Head
                [1] = 7, -- Neck
                [2] = 7, -- Upper Chest
                [3] = 6, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    },
    [`DIR_STEAM`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 8, -- Head
                [1] = 7, -- Neck
                [2] = 7, -- Upper Chest
                [3] = 6, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        }
    }
}

GDWeaponG12 = {
    [`WEAPON_FIRE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        }
    },
    [`DIR_FLAME`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        }
    },
    [`DIR_FLAME_EXPLODE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 2, -- Every X Hits, do this module.
        }
    }
}

GDWeaponG13 = {
    [`WEAPON_STUNGUN`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 9, -- Neck // In Seconds
                [2] = 8, -- Upper Chest // In Seconds
                [3] = 7, -- Lower Chest // In Seconds
                [4] = 6, -- Upper Arms // In Seconds
                [5] = 5, -- Lower Arms // In Seconds
                [6] = 4, -- Hands // In Seconds
                [7] = 6, -- Upper Legs // In Seconds
                [8] = 5, -- Lower Legs // In Seconds
                [9] = 4, -- Unkown/Other // In Seconds
            },
            LegsBypass = false, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        }
    },
    [`WEAPON_ELECTRIC_FENCE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Ragdoll = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 10, -- Head // In Seconds
                [1] = 9, -- Neck // In Seconds
                [2] = 8, -- Upper Chest // In Seconds
                [3] = 7, -- Lower Chest // In Seconds
                [4] = 6, -- Upper Arms // In Seconds
                [5] = 5, -- Lower Arms // In Seconds
                [6] = 4, -- Hands // In Seconds
                [7] = 6, -- Upper Legs // In Seconds
                [8] = 5, -- Lower Legs // In Seconds
                [9] = 4, -- Unkown/Other // In Seconds
            },
            LegsBypass = false, -- Do we bypass Odds if the hit was in the Legs?
            Odds = 1, -- Every X Hits, do this module.
        },
        Shock = {
            Enabled = true, -- Enable this Module?
            Intensity = 1.0, -- How Intense is the Shock Effect
            Odds = 10, -- Every X Hits, do this module.
        }
    }
}

GDWeaponG14 = {
    [`WEAPON_BARBED_WIRE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 0, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 1, -- Every X Hits, do this module.
        },
        Bleedout = {
            Enabled = true, -- Enable this Module?
            --[[
                Amount is how many ML of blood we take out,
                Time is how often we take that amount of blood out.
            ]]
            Amounts = {
                [0] = 1, -- Head
                [1] = 1, -- Neck
                [2] = 1, -- Upper Chest
                [3] = 1, -- Lower Chest
                [4] = 1, -- Upper Arms
                [5] = 1, -- Lower Arms
                [6] = 1, -- Hands
                [7] = 1, -- Upper Legs
                [8] = 1, -- Lower Legs
                [9] = 1, -- Unkown/Other
            },
            Times = {
                [0] = 20, -- Head // In Seconds
                [1] = 22, -- Neck // In Seconds
                [2] = 24, -- Upper Chest // In Seconds
                [3] = 26, -- Lower Chest // In Seconds
                [4] = 28, -- Upper Arms // In Seconds
                [5] = 29, -- Lower Arms // In Seconds
                [6] = 30, -- Hands // In Seconds
                [7] = 28, -- Upper Legs // In Seconds
                [8] = 29, -- Lower Legs // In Seconds
                [9] = 30, -- Unkown/Other // In Seconds
            },
            Odds = 1, -- Every X Hits, do this module.
        },
    }
}

GDWeaponG15 = {
    [`WEAPON_GRENADELAUNCHER_SMOKE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 9999999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 10, -- Every X Hits, do this module.
        },
    },
    [`WEAPON_SMOKEGRENADE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 9999999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 10, -- Every X Hits, do this module.
        },
    },
    [`WEAPON_BZGAS`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 9999999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 10, -- Every X Hits, do this module.
        },
    },
    [`DIR_GAS_CANISTER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 9999999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 10, -- Every X Hits, do this module.
        },
    },
    [`SMOKEGRENADELAUNCHER`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 9999999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 10, -- Every X Hits, do this module.
        },
    },
    [`SMOKEGRENADE`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 9999999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 10, -- Every X Hits, do this module.
        },
    },
    [`BZGAS`] = {
        Damage = {
            Enabled = true, -- Enable this Module?
            MaxArmorLevel = 9999999, -- The Max Level of Armor that can protect against this weapon.
            Damages = {
                [0] = 10, -- Head
                [1] = 9, -- Neck
                [2] = 8, -- Upper Chest
                [3] = 7, -- Lower Chest
                [4] = 6, -- Upper Arms
                [5] = 5, -- Lower Arms
                [6] = 5, -- Hands
                [7] = 6, -- Upper Legs
                [8] = 5, -- Lower Legs
                [9] = 5, -- Unkown/Other
            },
            Odds = 30, -- Every X Hits, do this module.
        },
        Blackout = {
            Enabled = true, -- Enable this Module?
            Times = {
                [0] = 30, -- Head // In Seconds
                [1] = 20, -- Neck // In Seconds
                [2] = 10, -- Upper Chest // In Seconds
                [3] = 10, -- Lower Chest // In Seconds
                [4] = 10, -- Upper Arms // In Seconds
                [5] = 10, -- Lower Arms // In Seconds
                [6] = 10, -- Hands // In Seconds
                [7] = 10, -- Upper Legs // In Seconds
                [8] = 10, -- Lower Legs // In Seconds
                [9] = 10, -- Unkown/Other // In Seconds
            },
            Odds = 10, -- Every X Hits, do this module.
        },
    }
}