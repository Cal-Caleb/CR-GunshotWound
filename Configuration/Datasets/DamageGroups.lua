---@diagnostic disable: err-nonstandard-symbol

Wounds = {
    ["9MM-GSW"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {1, 5}, -- Head (assuming a headshot)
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
                    [0] = {15, 1000, 2},
                    [1] = {17, 2000, 4},
                    [2] = {10, 2500, 6},
                    [3] = {7, 3000, 8},
                    [4] = {5, 4000, 12},
                    [5] = {4, 5000, 16},
                    [6] = {3, 6000, 20},
                    [7] = {2, 4000, 25},
                    [8] = {1, 5000, 30},
                    [9] = {1, 6000, 40}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 3, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {30, 60}, -- Head
                    [1] = {60, 90}, -- Neck
                    [2] = {90, 120}, -- Upper Chest
                    [3] = {90, 120}, -- Lower Chest
                    [4] = {120, 150}, -- Upper Arms
                    [5] = {120, 150}, -- Lower Arms
                    [6] = {150, 180}, -- Hands
                    [7] = {180, 210}, -- Upper Legs
                    [8] = {180, 210}, -- Lower Legs
                    [9] = {180, 210} -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 5, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {60, 90}, -- Head
                    [1] = {90, 120}, -- Neck
                    [2] = {120, 150}, -- Upper Chest
                    [3] = {120, 150}, -- Lower Chest
                    [4] = {150, 180}, -- Upper Arms
                    [5] = {150, 180}, -- Lower Arms
                    [6] = {180, 210}, -- Hands
                    [7] = {210, 240}, -- Upper Legs
                    [8] = {210, 240}, -- Lower Legs
                    [9] = {210, 240} -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 200,   -- Head
                    [1] = 30, -- Neck
                    [2] = 20, -- Upper Chest
                    [3] = 15, -- Lower Chest
                    [4] = 10, -- Upper Arms
                    [5] = 8, -- Lower Arms
                    [6] = 5, -- Hands
                    [7] = 12, -- Upper Legs
                    [8] = 10 -- Lower Legs
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 5, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {500, 1000},   -- Head
                    [1] = {400, 700},   -- Neck
                    [2] = {300, 600},   -- Upper Chest
                    [3] = {400, 800},   -- Lower Chest
                    [4] = {200, 400},   -- Upper Arms
                    [5] = {150, 300},   -- Lower Arms
                    [6] = {150, 300},   -- Hands
                    [7] = {400, 700},   -- Upper Legs
                    [8] = {250, 500},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true, -- If this effect is enabled.
                Odds = 50, -- 1 in X odds of this effect happening.
                Intensity = 0.5 -- How Intense is the Shock Effect
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 20, -- Every X Hits, do this module.

                Times = {
                    [0] = 100, -- Head // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                    [1] = 80, -- Neck // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                    [2] = 60, -- Upper Chest // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                    [3] = 50, -- Lower Chest // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                    [4] = 50, -- Upper Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                    [5] = 40, -- Lower Arms // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                    [6] = 30, -- Hands // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                    [7] = 50, -- Upper Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                    [8] = 40, -- Lower Legs // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                    [9] = 50, -- Unknown/Other // In Seconds // How long we hover in Stage 2 TBI (Severe Stage)
                },
            },

            TunnelVision = {
                Enabled = true,

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {2000, 12000},   -- Head
                    [1] = {1500, 5000},   -- Neck
                    [2] = {1200, 6000},   -- Upper Chest
                    [3] = {1500, 5000},   -- Lower Chest
                    [4] = {1000, 3000},   -- Upper Arms
                    [5] = {800, 2000},   -- Lower Arms
                    [6] = {600, 1000},    -- Hands
                    [7] = {800, 2000},    -- Upper Legs
                    [8] = {700, 1800},    -- Lower Legs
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
                    [0] = {30, 1000, 2},
                    [1] = {25, 2000, 4},
                    [2] = {20, 2500, 6},
                    [3] = {15, 3000, 8},
                    [4] = {10, 4000, 12},
                    [5] = {8, 5000, 16},
                    [6] = {6, 6000, 20},
                    [7] = {4, 4000, 25},
                    [8] = {2, 5000, 30},
                    [9] = {1, 6000, 40}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {30, 60}, -- Head
                    [1] = {60, 120}, -- Neck
                    [2] = {180, 300}, -- Upper Chest
                    [3] = {180, 300}, -- Lower Chest
                    [4] = {240, 360}, -- Upper Arms
                    [5] = {240, 360}, -- Lower Arms
                    [6] = {300, 420}, -- Hands
                    [7] = {360, 480}, -- Upper Legs
                    [8] = {420, 540}, -- Lower Legs
                    [9] = {420, 540} -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {30, 60}, -- Head
                    [1] = {60, 120}, -- Neck
                    [2] = {180, 300}, -- Upper Chest
                    [3] = {180, 300}, -- Lower Chest
                    [4] = {240, 360}, -- Upper Arms
                    [5] = {240, 360}, -- Lower Arms
                    [6] = {300, 420}, -- Hands
                    [7] = {360, 480}, -- Upper Legs
                    [8] = {420, 540}, -- Lower Legs
                    [9] = {420, 540} -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 300,   -- Head
                    [1] = 60,   -- Neck
                    [2] = 55,   -- Upper Chest
                    [3] = 50,   -- Lower Chest
                    [4] = 40,   -- Upper Arms
                    [5] = 35,   -- Lower Arms
                    [6] = 30,   -- Hands
                    [7] = 45,   -- Upper Legs
                    [8] = 40,   -- Lower Legs
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 2, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {200, 300},   -- Head
                    [1] = {100, 200},   -- Neck
                    [2] = {100, 200},   -- Upper Chest
                    [3] = {100, 200},   -- Lower Chest
                    [4] = {75, 150},   -- Upper Arms
                    [5] = {50, 100},   -- Lower Arms
                    [6] = {50, 100},   -- Hands
                    [7] = {100, 200},   -- Upper Legs
                    [8] = {75, 150},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 10,
                Intensity = 0.8 -- Decreased from 1.0 for more realism
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 25, -- Increased from 10 for more realism

                Times = {
                    [0] = 20, -- Head // In Seconds
                    [1] = 10, -- Neck // In Seconds
                    [2] = 7,  -- Upper Chest // In Seconds
                    [3] = 7,  -- Lower Chest // In Seconds
                    [4] = 7,  -- Upper Arms // In Seconds
                    [5] = 6,  -- Lower Arms // In Seconds
                    [6] = 5,  -- Hands // In Seconds
                    [7] = 7,  -- Upper Legs // In Seconds
                    [8] = 6,  -- Lower Legs // In Seconds
                    [9] = 7,  -- Unkown/Other // In Seconds
                },
            },

            TunnelVision = {
                Enabled = true,

                Times = {
                    [0] = {500, 2000},  -- Head
                    [1] = {400, 1500},  -- Neck
                    [2] = {400, 1500},  -- Upper Chest
                    [3] = {400, 1500},  -- Lower Chest
                    [4] = {300, 1000},  -- Upper Arms
                    [5] = {250, 800},   -- Lower Arms
                    [6] = {200, 600},   -- Hands
                    [7] = {400, 1500},  -- Upper Legs
                    [8] = {300, 1000},  -- Lower Legs
                }
            }
        }
    }
}