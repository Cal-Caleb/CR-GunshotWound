ArmorGroups = {
    ---------------------------------------------------------------------------
    -- SECTION I: HELMETS
    ---------------------------------------------------------------------------

    -- [0] Vintage Infantry Helmet: An old steel pot helmet. Better than nothing against fragments and debris, but won't reliably stop bullets.
    [0] = {
        Name = "Vintage Infantry Helmet",
        ProtectsAgainst = {
            [0] = { -- Head
                ["minor-blunt"]     = { 20.0, 0.3},
                ["small-explosive"] = { 5.0, 1.0},
                ["12g-GSW"]         = { 3.0, 2.0}, 
                ["9MM-GSW"]         = { 2.0, 2.5}, 
            },
        }
    },

    -- [1] Tactical Bump Helmet: A lightweight, non-ballistic helmet. Protects the head from impacts, but offers no protection against gunfire.
    [1] = {
        Name = "Tactical Bump Helmet",
        ProtectsAgainst = {
            [0] = { -- Head
                ["minor-blunt"]     = { 15.0, 0.2},
                ["mid-blunt"]       = { 10.0, 0.4},
            },
        }
    },

    -- [2] Standard Ballistic Helmet: Common law enforcement and military helmet. Provides solid Level IIIA protection against pistol calibers and shrapnel.
    [2] = {
        Name = "Standard Ballistic Helmet",
        ProtectsAgainst = {
            [0] = { -- Head
                ["mid-blunt"]       = { 60.0, 0.4},
                ["small-explosive"] = { 40.0, 0.7},
                ["large-explosive"] = { 2.0, 1.0},
                ["12g-GSW"]         = { 45.0, 1.1},
                ["9MM-GSW"]         = { 55.0, 0.9},
                ["45c-GSW"]         = { 50.0, 1.0},
                ["57-GSW"]          = { 40.0, 1.2},
            },
        }
    },
    
    -- [3] Advanced Cut Helmet: A modern, high-cut IIIA helmet favored by special forces for its lighter weight and ability to mount accessories.
    [3] = {
        Name = "Advanced Cut Helmet",
        ProtectsAgainst = {
            [0] = { -- Head
                ["mid-blunt"]       = { 65.0, 0.4},
                ["small-explosive"] = { 45.0, 0.7},
                ["large-explosive"] = { 2.5, 1.0},
                ["12g-GSW"]         = { 48.0, 1.1},
                ["9MM-GSW"]         = { 58.0, 0.9},
                ["45c-GSW"]         = { 52.0, 1.0},
                ["57-GSW"]          = { 42.0, 1.2},
            },
        }
    },

    -- [4] Heavy Combat Helmet: A newer generation helmet designed to be more effective against rifle threats than standard IIIA models, without the bulk of an assault helmet.
    [4] = {
        Name = "Heavy Combat Helmet",
        ProtectsAgainst = {
            [0] = { -- Head
                ["mid-blunt"]       = { 100.0, 0.3},
                ["small-explosive"] = { 80.0, 0.5},
                ["large-explosive"] = { 4.0, 1.0},
                ["12g-GSW"]         = { 100.0, 0.8},
                ["9MM-GSW"]         = { 120.0, 0.7},
                ["45c-GSW"]         = { 110.0, 0.8},
                ["57-GSW"]          = { 90.0, 1.0},
                ["762-GSW"]         = { 5.0, 3.5}, -- Chance to stop a distant or low-velocity rifle round.
            },
        }
    },

    -- [5] Heavy Assault Helmet w/ Visor: A full-coverage helmet with a ballistic face shield. Offers incredible protection, even against some rifle fire, but is heavy and cumbersome.
    [5] = {
        Name = "Heavy Assault Helmet w/ Visor",
        ProtectsAgainst = {
            [0] = { -- Head
                ["heavy-blunt"]     = { 100.0, 0.5},
                ["minor-sharp"]     = { 100.0, 0.0},
                ["small-explosive"] = { 100.0, 0.3},
                ["large-explosive"] = { 5.0, 1.0},
                ["12g-GSW"]         = { 1000.0, 0.1},
                ["9MM-GSW"]         = { 1000.0, 0.1},
                ["45c-GSW"]         = { 1000.0, 0.1},
                ["57-GSW"]          = { 1000.0, 0.2},
                ["556-GSW"]         = { 10.0, 2.5}, -- Will stop the round, but transfer massive energy.
                ["762-GSW"]         = { 8.0, 3.0},
            },
        }
    },

    ---------------------------------------------------------------------------
    -- SECTION II: VESTS, CARRIERS, & BODY ARMOR
    ---------------------------------------------------------------------------

    -- [6] Stab-Proof Vest: Designed to protect against bladed weapons and piercing attacks. Offers no ballistic protection.
    [6] = {
        Name = "Stab-Proof Vest",
        ProtectsAgainst = {
            [2] = { ["minor-blunt"] = {20.0, 0.4}, ["mid-blunt"] = {15.0, 0.6}, ["minor-sharp"] = {1000.0, 0.1}, ["mid-sharp"] = {1000.0, 0.2} },
            [3] = { ["minor-blunt"] = {20.0, 0.4}, ["mid-blunt"] = {15.0, 0.6}, ["minor-sharp"] = {1000.0, 0.1}, ["mid-sharp"] = {1000.0, 0.2} },
        }
    },
    
    -- [7] Light Concealable Vest: A thin, Level II soft armor vest that can be worn under clothing. Stops low-velocity pistol rounds.
    [7] = {
        Name = "Light Concealable Vest",
        ProtectsAgainst = {
            [2] = { ["small-explosive"] = {10.0, 0.9}, ["12g-GSW"] = {25.0, 1.5}, ["9MM-GSW"] = {30.0, 1.2} },
            [3] = { ["small-explosive"] = {10.0, 0.9}, ["12g-GSW"] = {25.0, 1.5}, ["9MM-GSW"] = {30.0, 1.2} },
        }
    },

    -- [8] Standard Overt Soft Armor: A Level IIIA vest typically worn by security or police. Good protection against a wide range of pistol and SMG calibers.
    [8] = {
        Name = "Standard Overt Soft Armor",
        ProtectsAgainst = {
            [2] = { ["small-explosive"] = {25.0, 0.8}, ["12g-GSW"] = {50.0, 1.0}, ["9MM-GSW"] = {60.0, 0.8}, ["45c-GSW"] = {55.0, 0.9}, ["57-GSW"] = {40.0, 1.2} },
            [3] = { ["small-explosive"] = {25.0, 0.8}, ["12g-GSW"] = {50.0, 1.0}, ["9MM-GSW"] = {60.0, 0.8}, ["45c-GSW"] = {55.0, 0.9}, ["57-GSW"] = {40.0, 1.2} },
        }
    },

    -- [9] Chest Rig w/ Front Plate: A minimalist rig that only holds a single steel rifle plate on the chest. High frontal protection, but no side or back coverage.
    [9] = {
        Name = "Chest Rig w/ Front Plate",
        ProtectsAgainst = {
            [2] = { ["12g-GSW"] = {1000.0, 0.1}, ["9MM-GSW"] = {1000.0, 0.1}, ["556-GSW"] = {60.0, 2.2}, ["762-GSW"] = {50.0, 2.5} },
        }
    },
    
    -- [10] Slick Plate Carrier: A low-profile carrier with lightweight Level III+ plates. Offers excellent rifle protection that can be concealed under a jacket.
    [10] = {
        Name = "Slick Plate Carrier",
        ProtectsAgainst = {
            [2] = { ["12g-GSW"] = {1000.0, 0.0}, ["9MM-GSW"] = {1000.0, 0.0}, ["45c-GSW"] = {1000.0, 0.0}, ["57-GSW"] = {1000.0, 0.1}, ["556-GSW"] = {85.0, 1.7}, ["762-GSW"] = {75.0, 1.9} },
            [3] = { ["12g-GSW"] = {1000.0, 0.0}, ["9MM-GSW"] = {1000.0, 0.0}, ["45c-GSW"] = {1000.0, 0.0}, ["57-GSW"] = {1000.0, 0.1}, ["556-GSW"] = {85.0, 1.7}, ["762-GSW"] = {75.0, 1.9} },
        }
    },

    -- [11] Tactical Plate Carrier: The standard-issue plate carrier with heavy Level III steel plates. Affordable and effective rifle protection, but very heavy.
    [11] = {
        Name = "Tactical Plate Carrier",
        ProtectsAgainst = {
            [2] = { ["12g-GSW"] = {1000.0, 0.1}, ["9MM-GSW"] = {1000.0, 0.1}, ["45c-GSW"] = {1000.0, 0.1}, ["57-GSW"] = {1000.0, 0.2}, ["556-GSW"] = {70.0, 2.1}, ["762-GSW"] = {60.0, 2.4} },
            [3] = { ["12g-GSW"] = {1000.0, 0.1}, ["9MM-GSW"] = {1000.0, 0.1}, ["45c-GSW"] = {1000.0, 0.1}, ["57-GSW"] = {1000.0, 0.2}, ["556-GSW"] = {70.0, 2.1}, ["762-GSW"] = {60.0, 2.4} },
        }
    },

    -- [12] Advanced Plate Carrier: A high-end carrier with Level IV ceramic plates. The standard choice for stopping armor-piercing rifle threats.
    [12] = {
        Name = "Advanced Plate Carrier",
        ProtectsAgainst = {
            [2] = { ["heavy-blunt"] = {1000.0, 0.0}, ["mid-sharp"] = {1000.0, 0.0}, ["small-explosive"] = {1000.0, 0.1}, ["large-explosive"] = {20.0, 0.9}, ["12g-GSW"] = {1000.0, 0.0}, ["9MM-GSW"] = {1000.0, 0.0}, ["45c-GSW"] = {1000.0, 0.0}, ["57-GSW"] = {1000.0, 0.0}, ["556-GSW"] = {250.0, 1.5}, ["762-GSW"] = {200.0, 1.7} },
            [3] = { ["heavy-blunt"] = {1000.0, 0.0}, ["mid-sharp"] = {1000.0, 0.0}, ["small-explosive"] = {1000.0, 0.1}, ["large-explosive"] = {20.0, 0.9}, ["12g-GSW"] = {1000.0, 0.0}, ["9MM-GSW"] = {1000.0, 0.0}, ["45c-GSW"] = {1000.0, 0.0}, ["57-GSW"] = {1000.0, 0.0}, ["556-GSW"] = {250.0, 1.5}, ["762-GSW"] = {200.0, 1.7} },
        }
    },

    -- [13] Heavy Assault Armor: A full-coverage military armor system. Combines Level IV plates with Level IIIA soft armor for the neck, shoulders, and abdomen.
    [13] = {
        Name = "Heavy Assault Armor",
        ProtectsAgainst = {
            [1] = { ["small-explosive"] = {25.0, 0.8}, ["12g-GSW"] = {50.0, 1.0}, ["9MM-GSW"] = {60.0, 0.8} }, -- Neck protection (soft)
            [2] = { ["heavy-blunt"] = {1000.0, 0.0}, ["mid-sharp"] = {1000.0, 0.0}, ["small-explosive"] = {1000.0, 0.1}, ["12g-GSW"] = {1000.0, 0.0}, ["9MM-GSW"] = {1000.0, 0.0}, ["45c-GSW"] = {1000.0, 0.0}, ["57-GSW"] = {1000.0, 0.0}, ["556-GSW"] = {250.0, 1.5}, ["762-GSW"] = {200.0, 1.7} }, -- Torso plates (hard)
            [3] = { ["small-explosive"] = {25.0, 0.8}, ["12g-GSW"] = {50.0, 1.0}, ["9MM-GSW"] = {60.0, 0.8}, ["45c-GSW"] = {55.0, 0.9} }, -- Abdomen/Groin (soft)
            [4] = { ["small-explosive"] = {25.0, 0.8}, ["9MM-GSW"] = {60.0, 0.8} }, -- Shoulder/Arm (soft)
            [5] = { ["small-explosive"] = {25.0, 0.8}, ["9MM-GSW"] = {60.0, 0.8} },
        }
    },

    -- [14] EOD Suit: A bomb disposal suit. Provides unparalleled protection against explosives and fragments but is extremely cumbersome and offers limited defense against rifle fire.
    [14] = {
        Name = "EOD Suit",
        ProtectsAgainst = {
            [0] = { ["heavy-blunt"] = {1000.0, 0.1}, ["small-explosive"] = {1000.0, 0.0}, ["large-explosive"] = {500.0, 0.2} },
            [1] = { ["heavy-blunt"] = {1000.0, 0.1}, ["small-explosive"] = {1000.0, 0.0}, ["large-explosive"] = {500.0, 0.2} },
            [2] = { ["heavy-blunt"] = {1000.0, 0.1}, ["mid-sharp"] = {50.0, 0.1}, ["small-explosive"] = {1000.0, 0.0}, ["large-explosive"] = {500.0, 0.2}, ["12g-GSW"] = {80.0, 0.8}, ["9MM-GSW"] = {100.0, 0.7}, ["556-GSW"] = {15.0, 2.0} },
            [3] = { ["heavy-blunt"] = {1000.0, 0.1}, ["mid-sharp"] = {50.0, 0.1}, ["small-explosive"] = {1000.0, 0.0}, ["large-explosive"] = {500.0, 0.2}, ["12g-GSW"] = {80.0, 0.8}, ["9MM-GSW"] = {100.0, 0.7}, ["556-GSW"] = {15.0, 2.0} },
            [4] = { ["heavy-blunt"] = {1000.0, 0.1}, ["small-explosive"] = {1000.0, 0.0}, ["large-explosive"] = {500.0, 0.2} },
            [5] = { ["heavy-blunt"] = {1000.0, 0.1}, ["small-explosive"] = {1000.0, 0.0}, ["large-explosive"] = {500.0, 0.2} },
            [6] = { ["heavy-blunt"] = {1000.0, 0.1}, ["small-explosive"] = {1000.0, 0.0}, ["large-explosive"] = {500.0, 0.2} },
            [7] = { ["heavy-blunt"] = {1000.0, 0.1}, ["small-explosive"] = {1000.0, 0.0}, ["large-explosive"] = {500.0, 0.2} },
        }
    },
}
