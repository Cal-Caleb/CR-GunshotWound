---@diagnostic disable: err-nonstandard-symbol

Wounds = {
    ["electrical"] = {
        EffectSettings = {
            Blackout = {
                Enabled = false, -- If this effect is enabled.
            },

            Bleedout = {
                Enabled = false, -- If this effect is enabled.
            },

            BoneFracture = {
                Enabled = false, -- If this effect is enabled.
            },

            Concussion = {
                Enabled = false, -- If this effect is enabled.
            },

            Damage = {
                Enabled = false, -- If this effect is enabled.
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {10000, 50000},   -- Head
                    [1] = {2000, 4000},   -- Neck
                    [2] = {2000, 4000},   -- Upper Chest
                    [3] = {2000, 4000},   -- Lower Chest
                    [4] = {1500, 3000},   -- Upper Arms
                    [5] = {1000, 2000},   -- Lower Arms
                    [6] = {1000, 2000},   -- Hands
                    [7] = {2000, 4000},   -- Upper Legs
                    [8] = {1500, 3000},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 8,
                Intensity = 0.1
            },

            TBI = {
                Enabled = false, -- Enable this Module?
            },

            TunnelVision = {
                Enabled = true,

                Times = {
                    [0] = {1000, 4000},  -- Head
                    [1] = {800, 3000},  -- Neck
                    [2] = {800, 3000},  -- Upper Chest
                    [3] = {800, 3000},  -- Lower Chest
                    [4] = {600, 2000},  -- Upper Arms
                    [5] = {500, 1600},   -- Lower Arms
                    [6] = {400, 1200},   -- Hands
                    [7] = {800, 3000},  -- Upper Legs
                    [8] = {600, 2000},  -- Lower Legs
                }
            }
        }
    },

    ["minor-blunt"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 25, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 10, -- 1 in X odds of this effect happening.
                ArtieralDivider = 4, -- How much faster the arterial bleed is.
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {1, 1000, 10, 10},
                    [1] = {1, 1250, 25, 25},
                    [2] = {1, 2000, 30, 30},
                    [3] = {1, 2500, 40, 40},
                    [4] = {1, 4000, 50, 50},
                    [5] = {1, 4500, 55, 55},
                    [6] = {1, 5000, 55, 55},
                    [7] = {1, 4000, 55, 55},
                    [8] = {1, 4500, 55, 55},
                    [9] = {1, 5000, 55, 55}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 15, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 20, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 4, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 10,   -- Head
                    [1] = 5,   -- Neck
                    [2] = 3,   -- Upper Chest
                    [3] = 2,   -- Lower Chest
                    [4] = 1,   -- Upper Arms
                    [5] = 1,   -- Lower Arms
                    [6] = 1,   -- Hands
                    [7] = 2,   -- Upper Legs
                    [8] = 1,   -- Lower Legs
                    [9] = 1,   -- Unknown
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 5, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {1000, 500},   -- Head
                    [1] = {200, 400},   -- Neck
                    [2] = {200, 400},   -- Upper Chest
                    [3] = {200, 400},   -- Lower Chest
                    [4] = {150, 300},   -- Upper Arms
                    [5] = {100, 200},   -- Lower Arms
                    [6] = {100, 200},   -- Hands
                    [7] = {200, 400},   -- Upper Legs
                    [8] = {150, 300},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 50,
                Intensity = 0.1
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 50, -- Odds of TBI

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
                    [0] = {1000, 4000},  -- Head
                    [1] = {800, 3000},  -- Neck
                    [2] = {800, 3000},  -- Upper Chest
                    [3] = {800, 3000},  -- Lower Chest
                    [4] = {600, 2000},  -- Upper Arms
                    [5] = {500, 1600},   -- Lower Arms
                    [6] = {400, 1200},   -- Hands
                    [7] = {800, 3000},  -- Upper Legs
                    [8] = {600, 2000},  -- Lower Legs
                }
            }
        }
    },
    ["mid-blunt"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 20, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 7, -- 1 in X odds of this effect happening.
                ArtieralDivider = 4, -- How much faster the arterial bleed is.
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {5, 1000, 10, 10},
                    [1] = {4, 1250, 25, 25},
                    [2] = {3, 2000, 30, 30},
                    [3] = {2, 2500, 40, 40},
                    [4] = {1, 4000, 50, 50},
                    [5] = {1, 4500, 55, 55},
                    [6] = {1, 5000, 55, 55},
                    [7] = {1, 4000, 55, 55},
                    [8] = {1, 4500, 55, 55},
                    [9] = {1, 5000, 55, 55}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 7, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 15, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 4, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 20,   -- Head
                    [1] = 10,   -- Neck
                    [2] = 6,   -- Upper Chest
                    [3] = 4,   -- Lower Chest
                    [4] = 2,   -- Upper Arms
                    [5] = 2,   -- Lower Arms
                    [6] = 2,   -- Hands
                    [7] = 4,   -- Upper Legs
                    [8] = 2,   -- Lower Legs
                    [9] = 2,   -- Unknown
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 3, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {1000, 2000},   -- Head
                    [1] = {400, 800},   -- Neck
                    [2] = {400, 800},   -- Upper Chest
                    [3] = {400, 800},   -- Lower Chest
                    [4] = {300, 600},   -- Upper Arms
                    [5] = {200, 400},   -- Lower Arms
                    [6] = {200, 400},   -- Hands
                    [7] = {400, 800},   -- Upper Legs
                    [8] = {300, 600},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 40,
                Intensity = 0.1
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 25, -- Odds of TBI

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
                    [0] = {2000, 4000},  -- Head
                    [1] = {1800, 3000},  -- Neck
                    [2] = {1800, 3000},  -- Upper Chest
                    [3] = {1800, 3000},  -- Lower Chest
                    [4] = {1600, 2000},  -- Upper Arms
                    [5] = {1500, 1600},   -- Lower Arms
                    [6] = {1400, 2200},   -- Hands
                    [7] = {1800, 3000},  -- Upper Legs
                    [8] = {1600, 2000},  -- Lower Legs
                }
            }
        }
    },
    ["heavy-blunt"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 5, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 4, -- 1 in X odds of this effect happening.
                ArtieralDivider = 4, -- How much faster the arterial bleed is.
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {5, 1000, 10, 10},
                    [1] = {4, 1250, 25, 25},
                    [2] = {3, 2000, 30, 30},
                    [3] = {2, 2500, 40, 40},
                    [4] = {1, 4000, 50, 50},
                    [5] = {1, 4500, 55, 55},
                    [6] = {1, 5000, 55, 55},
                    [7] = {1, 4000, 55, 55},
                    [8] = {1, 4500, 55, 55},
                    [9] = {1, 5000, 55, 55}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 4, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 5, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 2, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 40,   -- Head
                    [1] = 20,   -- Neck
                    [2] = 12,   -- Upper Chest
                    [3] = 8,   -- Lower Chest
                    [4] = 4,   -- Upper Arms
                    [5] = 4,   -- Lower Arms
                    [6] = 4,   -- Hands
                    [7] = 8,   -- Upper Legs
                    [8] = 4,   -- Lower Legs
                    [9] = 4,   -- Unknown
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 2, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {1000, 2000},   -- Head
                    [1] = {400, 800},   -- Neck
                    [2] = {400, 800},   -- Upper Chest
                    [3] = {400, 800},   -- Lower Chest
                    [4] = {300, 600},   -- Upper Arms
                    [5] = {200, 400},   -- Lower Arms
                    [6] = {200, 400},   -- Hands
                    [7] = {400, 800},   -- Upper Legs
                    [8] = {300, 600},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 35,
                Intensity = 0.1
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 20, -- Odds of TBI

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
                    [0] = {2000, 4000},  -- Head
                    [1] = {1800, 3000},  -- Neck
                    [2] = {1800, 3000},  -- Upper Chest
                    [3] = {1800, 3000},  -- Lower Chest
                    [4] = {1600, 2000},  -- Upper Arms
                    [5] = {1500, 1600},   -- Lower Arms
                    [6] = {1400, 2200},   -- Hands
                    [7] = {1800, 3000},  -- Upper Legs
                    [8] = {1600, 2000},  -- Lower Legs
                }
            }
        }
    },


    ["minor-sharp"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 10, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.
                ArtieralDivider = 4, -- How much faster the arterial bleed is.
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {5, 100, 10, 10},
                    [1] = {4, 125, 25, 25},
                    [2] = {3, 200, 30, 30},
                    [3] = {2, 250, 40, 40},
                    [4] = {1, 400, 50, 50},
                    [5] = {1, 450, 55, 55},
                    [6] = {1, 500, 55, 55},
                    [7] = {1, 400, 55, 55},
                    [8] = {1, 450, 55, 55},
                    [9] = {1, 500, 55, 55}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 8, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 5, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 40,   -- Head
                    [1] = 20,   -- Neck
                    [2] = 12,   -- Upper Chest
                    [3] = 8,   -- Lower Chest
                    [4] = 4,   -- Upper Arms
                    [5] = 4,   -- Lower Arms
                    [6] = 4,   -- Hands
                    [7] = 8,   -- Upper Legs
                    [8] = 4,   -- Lower Legs
                    [9] = 4,   -- Unknown
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 2, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {1000, 2000},   -- Head
                    [1] = {400, 800},   -- Neck
                    [2] = {400, 800},   -- Upper Chest
                    [3] = {400, 800},   -- Lower Chest
                    [4] = {300, 600},   -- Upper Arms
                    [5] = {200, 400},   -- Lower Arms
                    [6] = {200, 400},   -- Hands
                    [7] = {400, 800},   -- Upper Legs
                    [8] = {300, 600},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 30,
                Intensity = 0.1
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 20, -- Odds of TBI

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
                    [0] = {2000, 4000},  -- Head
                    [1] = {1800, 3000},  -- Neck
                    [2] = {1800, 3000},  -- Upper Chest
                    [3] = {1800, 3000},  -- Lower Chest
                    [4] = {1600, 2000},  -- Upper Arms
                    [5] = {1500, 1600},   -- Lower Arms
                    [6] = {1400, 2200},   -- Hands
                    [7] = {1800, 3000},  -- Upper Legs
                    [8] = {1600, 2000},  -- Lower Legs
                }
            }
        }
    },
    ["mid-sharp"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 10, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.
                ArtieralDivider = 4, -- How much faster the arterial bleed is.
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {10, 100, 10, 10},
                    [1] = {8, 125, 25, 25},
                    [2] = {6, 200, 30, 30},
                    [3] = {4, 250, 40, 40},
                    [4] = {2, 400, 50, 50},
                    [5] = {2, 450, 55, 55},
                    [6] = {2, 500, 55, 55},
                    [7] = {2, 400, 55, 55},
                    [8] = {2, 450, 55, 55},
                    [9] = {2, 500, 55, 55}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 8, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 5, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 80,   -- Head
                    [1] = 40,   -- Neck
                    [2] = 24,   -- Upper Chest
                    [3] = 16,   -- Lower Chest
                    [4] = 8,   -- Upper Arms
                    [5] = 8,   -- Lower Arms
                    [6] = 8,   -- Hands
                    [7] = 16,   -- Upper Legs
                    [8] = 8,   -- Lower Legs
                    [9] = 8,   -- Unknown
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 2, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {1000, 2000},   -- Head
                    [1] = {400, 800},   -- Neck
                    [2] = {400, 800},   -- Upper Chest
                    [3] = {400, 800},   -- Lower Chest
                    [4] = {300, 600},   -- Upper Arms
                    [5] = {200, 400},   -- Lower Arms
                    [6] = {200, 400},   -- Hands
                    [7] = {400, 800},   -- Upper Legs
                    [8] = {300, 600},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 30,
                Intensity = 0.1
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 20, -- Odds of TBI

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
                    [0] = {2000, 4000},  -- Head
                    [1] = {1800, 3000},  -- Neck
                    [2] = {1800, 3000},  -- Upper Chest
                    [3] = {1800, 3000},  -- Lower Chest
                    [4] = {1600, 2000},  -- Upper Arms
                    [5] = {1500, 1600},   -- Lower Arms
                    [6] = {1400, 2200},   -- Hands
                    [7] = {1800, 3000},  -- Upper Legs
                    [8] = {1600, 2000},  -- Lower Legs
                }
            }
        }
    },


    ["small-explosive"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.
                ArtieralDivider = 4, -- How much faster the arterial bleed is.
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {20, 100, 1, 10},
                    [1] = {16, 125, 1, 25},
                    [2] = {12, 200, 2, 30},
                    [3] = {8, 250, 3, 40},
                    [4] = {4, 400, 4, 50},
                    [5] = {4, 450, 3, 55},
                    [6] = {4, 500, 4, 55},
                    [7] = {4, 400, 3, 55},
                    [8] = {4, 450, 4, 55},
                    [9] = {4, 500, 5, 55}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 160,   -- Head
                    [1] = 80,   -- Neck
                    [2] = 48,   -- Upper Chest
                    [3] = 32,   -- Lower Chest
                    [4] = 16,   -- Upper Arms
                    [5] = 16,   -- Lower Arms
                    [6] = 16,   -- Hands
                    [7] = 32,   -- Upper Legs
                    [8] = 16,   -- Lower Legs
                    [9] = 16,   -- Unknown
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {10000, 20000},   -- Head
                    [1] = {4000, 8000},   -- Neck
                    [2] = {4000, 8000},   -- Upper Chest
                    [3] = {4000, 8000},   -- Lower Chest
                    [4] = {3000, 6000},   -- Upper Arms
                    [5] = {2000, 4000},   -- Lower Arms
                    [6] = {2000, 4000},   -- Hands
                    [7] = {4000, 8000},   -- Upper Legs
                    [8] = {3000, 6000},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 5,
                Intensity = 1.0
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 2, -- Odds of TBI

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
                    [0] = {2000, 4000},  -- Head
                    [1] = {1800, 3000},  -- Neck
                    [2] = {1800, 3000},  -- Upper Chest
                    [3] = {1800, 3000},  -- Lower Chest
                    [4] = {1600, 2000},  -- Upper Arms
                    [5] = {1500, 1600},   -- Lower Arms
                    [6] = {1400, 2200},   -- Hands
                    [7] = {1800, 3000},  -- Upper Legs
                    [8] = {1600, 2000},  -- Lower Legs
                }
            }
        }
    },
    ["large-explosive"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.
                ArtieralDivider = 4, -- How much faster the arterial bleed is.
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {40, 100, 1, 10},
                    [1] = {32, 125, 1, 25},
                    [2] = {24, 200, 2, 30},
                    [3] = {16, 250, 3, 40},
                    [4] = {8, 400, 4, 50},
                    [5] = {8, 450, 3, 55},
                    [6] = {8, 500, 4, 55},
                    [7] = {8, 400, 3, 55},
                    [8] = {8, 450, 4, 55},
                    [9] = {8, 500, 5, 55}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {1, 5}, -- Head
                    [1] = {1, 3},   -- Neck
                    [2] = {1, 2},   -- Upper Chest
                    [3] = {1, 2},   -- Lower Chest
                    [4] = {1, 1},   -- Upper Arms
                    [5] = {1, 1},   -- Lower Arms
                    [6] = {1, 1},   -- Hands
                    [7] = {1, 1},   -- Upper Legs
                    [8] = {1, 1},   -- Lower Legs
                    [9] = {1, 1}    -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 200,   -- Head
                    [1] = 160,   -- Neck
                    [2] = 96,   -- Upper Chest
                    [3] = 49,   -- Lower Chest
                    [4] = 32,   -- Upper Arms
                    [5] = 32,   -- Lower Arms
                    [6] = 16,   -- Hands
                    [7] = 32,   -- Upper Legs
                    [8] = 16,   -- Lower Legs
                    [9] = 16,   -- Unknown
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {10000, 20000},   -- Head
                    [1] = {4000, 8000},   -- Neck
                    [2] = {4000, 8000},   -- Upper Chest
                    [3] = {4000, 8000},   -- Lower Chest
                    [4] = {3000, 6000},   -- Upper Arms
                    [5] = {2000, 4000},   -- Lower Arms
                    [6] = {2000, 4000},   -- Hands
                    [7] = {4000, 8000},   -- Upper Legs
                    [8] = {3000, 6000},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 5,
                Intensity = 1.0
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 2, -- Odds of TBI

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
                    [0] = {2000, 4000},  -- Head
                    [1] = {1800, 3000},  -- Neck
                    [2] = {1800, 3000},  -- Upper Chest
                    [3] = {1800, 3000},  -- Lower Chest
                    [4] = {1600, 2000},  -- Upper Arms
                    [5] = {1500, 1600},   -- Lower Arms
                    [6] = {1400, 2200},   -- Hands
                    [7] = {1800, 3000},  -- Upper Legs
                    [8] = {1600, 2000},  -- Lower Legs
                }
            }
        }
    },


    ["12g-GSW"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {60, 80}, -- Head
                    [1] = {8, 12},   -- Neck
                    [2] = {8, 12},   -- Upper Chest
                    [3] = {8, 12},   -- Lower Chest
                    [4] = {8, 12},   -- Upper Arms
                    [5] = {8, 12},   -- Lower Arms
                    [6] = {8, 12},   -- Hands
                    [7] = {8, 12},   -- Upper Legs
                    [8] = {8, 12},   -- Lower Legs
                    [9] = {8, 12}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.
                ArtieralDivider = 4, -- How much faster the arterial bleed is.
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {80, 500, 2, 1},
                    [1] = {70, 1000, 4, 1},
                    [2] = {60, 1750, 6, 2},
                    [3] = {50, 1500, 8, 2},
                    [4] = {40, 2000, 12, 3},
                    [5] = {36, 2500, 16, 3},
                    [6] = {32, 3000, 20, 3},
                    [7] = {28, 2000, 25, 3},
                    [8] = {24, 2500, 30, 3},
                    [9] = {22, 3000, 40, 3}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {40, 70}, -- Head
                    [1] = {70, 130}, -- Neck
                    [2] = {190, 310}, -- Upper Chest
                    [3] = {190, 310}, -- Lower Chest
                    [4] = {250, 370}, -- Upper Arms
                    [5] = {250, 370}, -- Lower Arms
                    [6] = {310, 480}, -- Hands
                    [7] = {370, 490}, -- Upper Legs
                    [8] = {430, 550}, -- Lower Legs
                    [9] = {430, 550} -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {40, 70}, -- Head
                    [1] = {70, 130}, -- Neck
                    [2] = {190, 310}, -- Upper Chest
                    [3] = {190, 310}, -- Lower Chest
                    [4] = {250, 370}, -- Upper Arms
                    [5] = {250, 370}, -- Lower Arms
                    [6] = {310, 480}, -- Hands
                    [7] = {370, 490}, -- Upper Legs
                    [8] = {430, 550}, -- Lower Legs
                    [9] = {430, 550} -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.
                Falloff = 50, -- Falloff Multiplier, consider this effective range.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 300,   -- Head
                    [1] = 95,   -- Neck
                    [2] = 90,   -- Upper Chest
                    [3] = 75,   -- Lower Chest
                    [4] = 50,   -- Upper Arms
                    [5] = 45,   -- Lower Arms
                    [6] = 40,   -- Hands
                    [7] = 55,   -- Upper Legs
                    [8] = 50,   -- Lower Legs
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {4000, 6000},   -- Head
                    [1] = {2000, 4000},   -- Neck
                    [2] = {2000, 4000},   -- Upper Chest
                    [3] = {2000, 4000},   -- Lower Chest
                    [4] = {1500, 3000},   -- Upper Arms
                    [5] = {1000, 2000},   -- Lower Arms
                    [6] = {1000, 2000},   -- Hands
                    [7] = {2000, 4000},   -- Upper Legs
                    [8] = {1500, 3000},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 5,
                Intensity = 2.0
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 25, -- Odds of TBI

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
                    [0] = {10000, 40000},  -- Head
                    [1] = {8000, 30000},  -- Neck
                    [2] = {8000, 30000},  -- Upper Chest
                    [3] = {8000, 30000},  -- Lower Chest
                    [4] = {6000, 20000},  -- Upper Arms
                    [5] = {5000, 16000},   -- Lower Arms
                    [6] = {4000, 12000},   -- Hands
                    [7] = {8000, 30000},  -- Upper Legs
                    [8] = {6000, 20000},  -- Lower Legs
                }
            }
        }
    },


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
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {15, 1000, 2, 3},
                    [1] = {17, 2000, 4, 3},
                    [2] = {10, 2500, 6, 5},
                    [3] = {7, 3000, 8, 5},
                    [4] = {5, 4000, 12, 5},
                    [5] = {4, 5000, 16, 5},
                    [6] = {3, 6000, 20, 5},
                    [7] = {2, 4000, 25, 5},
                    [8] = {1, 5000, 30, 5},
                    [9] = {1, 6000, 40, 5}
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

    ["45c-GSW"] = {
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
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {20, 1000, 2, 3},
                    [1] = {25, 2000, 4, 3},
                    [2] = {15, 2500, 6, 5},
                    [3] = {10, 3000, 8, 5},
                    [4] = {7, 4000, 12, 5},
                    [5] = {5, 5000, 16, 5},
                    [6] = {4, 6000, 20, 5},
                    [7] = {3, 4000, 25, 5},
                    [8] = {2, 5000, 30, 5},
                    [9] = {1, 6000, 40, 5}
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
                    [1] = 35, -- Neck
                    [2] = 25, -- Upper Chest
                    [3] = 20, -- Lower Chest
                    [4] = 15, -- Upper Arms
                    [5] = 10, -- Lower Arms
                    [6] = 7, -- Hands
                    [7] = 15, -- Upper Legs
                    [8] = 12 -- Lower Legs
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
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {30, 1000, 2, 1},
                    [1] = {25, 2000, 4, 2},
                    [2] = {20, 2500, 6, 3},
                    [3] = {15, 3000, 8, 3},
                    [4] = {10, 4000, 12, 4},
                    [5] = {8, 5000, 16, 4},
                    [6] = {6, 6000, 20, 4},
                    [7] = {4, 4000, 25, 4},
                    [8] = {2, 5000, 30, 4},
                    [9] = {1, 6000, 40, 4}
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
                Intensity = 0.8
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 25, -- Odds of TBI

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
    },

    ["762-GSW"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {30, 35}, -- Head
                    [1] = {4, 6},   -- Neck
                    [2] = {4, 6},   -- Upper Chest
                    [3] = {4, 6},   -- Lower Chest
                    [4] = {4, 6},   -- Upper Arms
                    [5] = {4, 6},   -- Lower Arms
                    [6] = {4, 6},   -- Hands
                    [7] = {4, 6},   -- Upper Legs
                    [8] = {4, 6},   -- Lower Legs
                    [9] = {4, 6}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.
                ArtieralDivider = 2, -- How much faster the arterial bleed is.
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {40, 1000, 2, 1},
                    [1] = {35, 2000, 4, 1},
                    [2] = {30, 2500, 6, 2},
                    [3] = {25, 3000, 8, 2},
                    [4] = {20, 4000, 12, 3},
                    [5] = {18, 5000, 16, 3},
                    [6] = {16, 6000, 20, 3},
                    [7] = {14, 4000, 25, 3},
                    [8] = {12, 5000, 30, 3},
                    [9] = {11, 6000, 40, 3}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {40, 70}, -- Head
                    [1] = {70, 130}, -- Neck
                    [2] = {190, 310}, -- Upper Chest
                    [3] = {190, 310}, -- Lower Chest
                    [4] = {250, 370}, -- Upper Arms
                    [5] = {250, 370}, -- Lower Arms
                    [6] = {310, 480}, -- Hands
                    [7] = {370, 490}, -- Upper Legs
                    [8] = {430, 550}, -- Lower Legs
                    [9] = {430, 550} -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {40, 70}, -- Head
                    [1] = {70, 130}, -- Neck
                    [2] = {190, 310}, -- Upper Chest
                    [3] = {190, 310}, -- Lower Chest
                    [4] = {250, 370}, -- Upper Arms
                    [5] = {250, 370}, -- Lower Arms
                    [6] = {310, 480}, -- Hands
                    [7] = {370, 490}, -- Upper Legs
                    [8] = {430, 550}, -- Lower Legs
                    [9] = {430, 550} -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 300,   -- Head
                    [1] = 70,   -- Neck
                    [2] = 65,   -- Upper Chest
                    [3] = 60,   -- Lower Chest
                    [4] = 45,   -- Upper Arms
                    [5] = 40,   -- Lower Arms
                    [6] = 35,   -- Hands
                    [7] = 50,   -- Upper Legs
                    [8] = 45,   -- Lower Legs
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 2, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {400, 600},   -- Head
                    [1] = {200, 400},   -- Neck
                    [2] = {200, 400},   -- Upper Chest
                    [3] = {200, 400},   -- Lower Chest
                    [4] = {150, 30},   -- Upper Arms
                    [5] = {100, 200},   -- Lower Arms
                    [6] = {100, 200},   -- Hands
                    [7] = {200, 400},   -- Upper Legs
                    [8] = {150, 300},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 10,
                Intensity = 1.0
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 25, -- Odds of TBI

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
                    [0] = {1000, 4000},  -- Head
                    [1] = {800, 3000},  -- Neck
                    [2] = {800, 3000},  -- Upper Chest
                    [3] = {800, 3000},  -- Lower Chest
                    [4] = {600, 2000},  -- Upper Arms
                    [5] = {500, 1600},   -- Lower Arms
                    [6] = {400, 1200},   -- Hands
                    [7] = {800, 3000},  -- Upper Legs
                    [8] = {600, 2000},  -- Lower Legs
                }
            }
        }
    },

    ["50c-GSW"] = {
        EffectSettings = {
            Blackout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, contained Min and Max Minutes for the Duration.
                    [0] = {60, 80}, -- Head
                    [1] = {8, 12},   -- Neck
                    [2] = {8, 12},   -- Upper Chest
                    [3] = {8, 12},   -- Lower Chest
                    [4] = {8, 12},   -- Upper Arms
                    [5] = {8, 12},   -- Lower Arms
                    [6] = {8, 12},   -- Hands
                    [7] = {8, 12},   -- Upper Legs
                    [8] = {8, 12},   -- Lower Legs
                    [9] = {8, 12}    -- Unknown
                }
            },

            Bleedout = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.
                ArtieralDivider = 4, -- How much faster the arterial bleed is.
                InternalChange = 2, -- Blood Amount is Divided, and Time between bleeds is multiplied, by this amount.

                Normal = { -- Indexed by the Bone Group, first number is the amount of blood to remove, the second is delay between that amount is taken, in milliseconds.
                        -- the third number is the arterial odds, 1 in X. The fourth number is the odds of internal bleeding when armor is hit, 1 in X.
                    [0] = {80, 500, 2, 1},
                    [1] = {70, 1000, 4, 1},
                    [2] = {60, 1750, 6, 2},
                    [3] = {50, 1500, 8, 2},
                    [4] = {40, 2000, 12, 3},
                    [5] = {36, 2500, 16, 3},
                    [6] = {32, 3000, 20, 3},
                    [7] = {28, 2000, 25, 3},
                    [8] = {24, 2500, 30, 3},
                    [9] = {22, 3000, 40, 3}
                },
            },

            BoneFracture = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the fracture will last until it naturally heals (in minutes), min and max.
                    [0] = {40, 70}, -- Head
                    [1] = {70, 130}, -- Neck
                    [2] = {190, 310}, -- Upper Chest
                    [3] = {190, 310}, -- Lower Chest
                    [4] = {250, 370}, -- Upper Arms
                    [5] = {250, 370}, -- Lower Arms
                    [6] = {310, 480}, -- Hands
                    [7] = {370, 490}, -- Upper Legs
                    [8] = {430, 550}, -- Lower Legs
                    [9] = {430, 550} -- Unknown
                }
            },

            Concussion = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long the concussion will last until it naturally heals (in minutes), min and max.
                    [0] = {40, 70}, -- Head
                    [1] = {70, 130}, -- Neck
                    [2] = {190, 310}, -- Upper Chest
                    [3] = {190, 310}, -- Lower Chest
                    [4] = {250, 370}, -- Upper Arms
                    [5] = {250, 370}, -- Lower Arms
                    [6] = {310, 480}, -- Hands
                    [7] = {370, 490}, -- Upper Legs
                    [8] = {430, 550}, -- Lower Legs
                    [9] = {430, 550} -- Unknown
                }
            },

            Damage = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Amounts = { -- Indexed by the Bone Group, number is how much damage to apply.
                    [0] = 300,   -- Head
                    [1] = 95,   -- Neck
                    [2] = 90,   -- Upper Chest
                    [3] = 75,   -- Lower Chest
                    [4] = 50,   -- Upper Arms
                    [5] = 45,   -- Lower Arms
                    [6] = 40,   -- Hands
                    [7] = 55,   -- Upper Legs
                    [8] = 50,   -- Lower Legs
                },
            },

            Ragdoll = {
                Enabled = true, -- If this effect is enabled.
                Odds = 1, -- 1 in X odds of this effect happening.

                Times = { -- Indexed by the Bone Group, number is how long to ragdoll, in miliseconds. Min & Max.
                    [0] = {4000, 6000},   -- Head
                    [1] = {2000, 4000},   -- Neck
                    [2] = {2000, 4000},   -- Upper Chest
                    [3] = {2000, 4000},   -- Lower Chest
                    [4] = {1500, 3000},   -- Upper Arms
                    [5] = {1000, 2000},   -- Lower Arms
                    [6] = {1000, 2000},   -- Hands
                    [7] = {2000, 4000},   -- Upper Legs
                    [8] = {1500, 3000},   -- Lower Legs
                }
            },

            Shock = {
                Enabled = true,
                Odds = 5,
                Intensity = 2.0
            },

            TBI = {
                Enabled = true, -- Enable this Module?
                Odds = 25, -- Odds of TBI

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
                    [0] = {10000, 40000},  -- Head
                    [1] = {8000, 30000},  -- Neck
                    [2] = {8000, 30000},  -- Upper Chest
                    [3] = {8000, 30000},  -- Lower Chest
                    [4] = {6000, 20000},  -- Upper Arms
                    [5] = {5000, 16000},   -- Lower Arms
                    [6] = {4000, 12000},   -- Hands
                    [7] = {8000, 30000},  -- Upper Legs
                    [8] = {6000, 20000},  -- Lower Legs
                }
            }
        }
    }
}