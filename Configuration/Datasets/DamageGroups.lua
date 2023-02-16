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

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 200,   -- Head
                    [1] = 50,   -- Neck
                    [2] = 45,   -- Upper Chest
                    [3] = 40,   -- Lower Chest
                    [4] = 30,   -- Upper Arms
                    [5] = 25,   -- Lower Arms
                    [6] = 20,   -- Hands
                    [7] = 35,   -- Upper Legs
                    [8] = 30,   -- Lower Legs
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 2, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {500, 1000},   -- Head
                    [1] = {200, 400},   -- Neck
                    [2] = {250, 500},   -- Upper Chest
                    [3] = {300, 450},   -- Lower Chest
                    [4] = {150, 300},   -- Upper Arms
                    [5] = {100, 250},   -- Lower Arms
                    [6] = {100, 200},   -- Hands
                    [7] = {200, 400},   -- Upper Legs
                    [8] = {120, 350},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true, -- If this effect is enabled.
                Odds = 15, -- 1 in X odds of this effect happening.
                Intensity = 1.0 -- How Intense is the Shock Effect
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 10, -- Every X Hits, do this module.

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
            },

            TunnelVision = {
                Enabled = true,

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {1500, 10000},   -- Head
                    [1] = {1200, 4000},   -- Neck
                    [2] = {1250, 5000},   -- Upper Chest
                    [3] = {1300, 4500},   -- Lower Chest
                    [4] = {1150, 3000},   -- Upper Arms
                    [5] = {1100, 2500},   -- Lower Arms
                    [6] = {1100, 2000},   -- Hands
                    [7] = {1200, 4000},   -- Upper Legs
                    [8] = {1120, 3500},   -- Lower Legs
                }
            }
        }
    },

    ["556-GSW"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {20, 25}, -- Head
                    [1] = {2, 4},   -- Neck
                    [2] = {2, 4},   -- Upper Chest
                    [3] = {2, 4},   -- Lower Chest
                    [4] = {2, 4},   -- Upper Arms
                    [5] = {2, 4},   -- Lower Arms
                    [6] = {2, 4},   -- Hands
                    [7] = {2, 4},   -- Upper Legs
                    [8] = {2, 4},   -- Lower Legs
                    [9] = {2, 4}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.
                ArtieralDivider = 2, -- How much faster the arterial bleed is.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                            -- the third number is the arterial odds, 1 in X.
                    [0] = {30, 5000, 2},
                    [1] = {25, 6000, 4},
                    [2] = {20, 7000, 6},
                    [3] = {15, 8000, 8},
                    [4] = {10, 9000, 12},
                    [5] = {8, 10000, 16},
                    [6] = {6, 11000, 20},
                    [7] = {4, 12000, 25},
                    [8] = {2, 13000, 30},
                    [9] = {1, 14000, 40}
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

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 200,   -- Head
                    [1] = 50,   -- Neck
                    [2] = 45,   -- Upper Chest
                    [3] = 40,   -- Lower Chest
                    [4] = 30,   -- Upper Arms
                    [5] = 25,   -- Lower Arms
                    [6] = 20,   -- Hands
                    [7] = 35,   -- Upper Legs
                    [8] = 30,   -- Lower Legs
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 2, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {500, 1000},   -- Head
                    [1] = {200, 400},   -- Neck
                    [2] = {250, 500},   -- Upper Chest
                    [3] = {300, 450},   -- Lower Chest
                    [4] = {150, 300},   -- Upper Arms
                    [5] = {100, 250},   -- Lower Arms
                    [6] = {100, 200},   -- Hands
                    [7] = {200, 400},   -- Upper Legs
                    [8] = {120, 350},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true, -- If this effect is enabled.
                Odds = 15, -- 1 in X odds of this effect happening.
                Intensity = 1.0 -- How Intense is the Shock Effect
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 10, -- Every X Hits, do this module.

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
            },

            TunnelVision = {
                Enabled = true,

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {1500, 10000},   -- Head
                    [1] = {1200, 4000},   -- Neck
                    [2] = {1250, 5000},   -- Upper Chest
                    [3] = {1300, 4500},   -- Lower Chest
                    [4] = {1150, 3000},   -- Upper Arms
                    [5] = {1100, 2500},   -- Lower Arms
                    [6] = {1100, 2000},   -- Hands
                    [7] = {1200, 4000},   -- Upper Legs
                    [8] = {1120, 3500},   -- Lower Legs
                }
            }
        }
    }
}