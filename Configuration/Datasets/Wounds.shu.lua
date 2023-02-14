---@diagnostic disable: err-nonstandard-symbol

Wounds = {
    ["MINOR-BLUNT"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 1,

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {1, 5},
                    [1] = {1, 2},
                    [2] = {1, 2},
                    [3] = {1, 2},
                    [4] = {1, 2},
                    [5] = {1, 2},
                    [6] = {1, 2},
                    [7] = {1, 2},
                    [8] = {1, 2},
                    [9] = {1, 2},
                }
            }
        }
    },
    ["9MM-GSW"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true,
                Odds = 1,

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {1, 5},
                    [1] = {1, 2},
                    [2] = {1, 2},
                    [3] = {1, 2},
                    [4] = {1, 2},
                    [5] = {1, 2},
                    [6] = {1, 2},
                    [7] = {1, 2},
                    [8] = {1, 2},
                    [9] = {1, 2},
                }
            },

            Bleedout = {
                Enabled = true,
                Odds = 1,
                ArterialOdds = 5,
                ArtieralDivider = 4,

                Normal = { -- Indexed by the Bone Group, first number if the amount of blood to remove, the 2nd is delay between that that amount is taken, in miliseconds.
                    [0] = {5, 5},
                    [1] = {5, 50},
                    [2] = {3, 100},
                    [3] = {2, 500},
                    [4] = {1, 1000},
                    [5] = {1, 1250},
                    [6] = {1, 1500},
                    [7] = {1, 1000},
                    [8] = {1, 1250},
                    [9] = {1, 1000}
                },
            }
        }
    }
}