---@diagnostic disable: err-nonstandard-symbol

Wounds = {
    ["9MM-GSW"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {10, 15}, -- Head
                    [1] = {1, 2},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 2},   -- Upper Arms
                    [5] = {1, 2},   -- Lower Arms
                    [6] = {1, 2},   -- Hands
                    [7] = {1, 2},   -- Upper Legs
                    [8] = {1, 2},   -- Lower Legs
                    [9] = {1, 2}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.
                ArtieralDivider = 2, -- How much faster the arterial bleed is.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                            -- the third number is the arterial odds, 1 in X.
                    [0] = {20, 1000, 4},
                    [1] = {15, 1500, 6},
                    [2] = {10, 2000, 10},
                    [3] = {8, 2500, 12},
                    [4] = {5, 3000, 16},
                    [5] = {4, 3500, 20},
                    [6] = {2, 4000, 25},
                    [7] = {10, 2500, 12},
                    [8] = {8, 3000, 16},
                    [9] = {1, 5000, 50}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 90}, -- Head
                    [1] = {1, 120},   -- Neck
                    [2] = {1, 180},   -- Upper Chest
                    [3] = {1, 180},   -- Lower Chest
                    [4] = {1, 240},   -- Upper Arms
                    [5] = {1, 240},   -- Lower Arms
                    [6] = {1, 300},   -- Hands
                    [7] = {1, 300},   -- Upper Legs
                    [8] = {1, 360},   -- Lower Legs
                    [9] = {1, 360}    -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 120},   -- Head
                    [1] = {1, 180},   -- Neck
                    [2] = {1, 240},   -- Upper Chest
                    [3] = {1, 240},   -- Lower Chest
                    [4] = {1, 300},   -- Upper Arms
                    [5] = {1, 300},   -- Lower Arms
                    [6] = {1, 360},   -- Hands
                    [7] = {1, 360},   -- Upper Legs
                    [8] = {1, 420},   -- Lower Legs
                    [9] = {1, 420}    -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 0,   -- Head
                    [1] = 0,   -- Neck
                    [2] = 0,   -- Upper Chest
                    [3] = 0,   -- Lower Chest
                    [4] = 0,   -- Upper Arms
                    [5] = 0,   -- Lower Arms
                    [6] = 0,   -- Hands
                    [7] = 0,   -- Upper Legs
                    [8] = 0,   -- Lower Legs
                    [9] = 0    -- Unknown
                }
            }
        }
    }
}