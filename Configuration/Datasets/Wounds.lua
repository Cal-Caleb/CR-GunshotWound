---@diagnostic disable: err-nonstandard-symbol

Wounds = {
    ["MINOR-BLUNT"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 1,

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
                Enabled = true,
                Odds = 1,
                ArterialOdds = 10,
                ArtieralDivider = 2,

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                    -- Head (Bone Group 0)
                    [0] = {20, 500},
                    -- Neck (Bone Group 1)
                    [1] = {15, 1000},
                    -- Upper Chest (Bone Group 2)
                    [2] = {10, 1500},
                    -- Lower Chest (Bone Group 3)
                    [3] = {8, 2000},
                    -- Upper Arms (Bone Group 4)
                    [4] = {5, 2500},
                    -- Lower Arms (Bone Group 5)
                    [5] = {4, 3000},
                    -- Hands (Bone Group 6)
                    [6] = {2, 3500},
                    -- Upper Legs (Bone Group 7)
                    [7] = {10, 2000},
                    -- Lower Legs (Bone Group 8)
                    [8] = {8, 2500},
                    -- Unknown (Bone Group 9)
                    [9] = {1, 5000}
                },
            }
        }
    },
    ["9MM-GSW"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 1,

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
                Enabled = true,
                Odds = 1,
                ArterialOdds = 10,
                ArtieralDivider = 2,

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                    -- Head (Bone Group 0)
                    [0] = {20, 500},
                    -- Neck (Bone Group 1)
                    [1] = {15, 1000},
                    -- Upper Chest (Bone Group 2)
                    [2] = {10, 1500},
                    -- Lower Chest (Bone Group 3)
                    [3] = {8, 2000},
                    -- Upper Arms (Bone Group 4)
                    [4] = {5, 2500},
                    -- Lower Arms (Bone Group 5)
                    [5] = {4, 3000},
                    -- Hands (Bone Group 6)
                    [6] = {2, 3500},
                    -- Upper Legs (Bone Group 7)
                    [7] = {10, 2000},
                    -- Lower Legs (Bone Group 8)
                    [8] = {8, 2500},
                    -- Unknown (Bone Group 9)
                    [9] = {1, 5000}
                },
            }
        }
    }
}