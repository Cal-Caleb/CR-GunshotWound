ArmorGroups = {
    [0] = {
        ProtectsAgainst = {                 -- Indexed by Bone Group, contains a list of Wounds that are protected, or nil
            [0] = {                         -- Head
                ["9MM-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [1] = nil,                      -- Neck
            [2] = nil,                      -- Upper Chest
            [3] = nil,                      -- Lower Chest
            [4] = nil,                      -- Upper Arms
            [5] = nil,                      -- Lower Arms
            [6] = nil,                      -- Hands
            [7] = nil,                      -- Upper Legs
            [8] = nil,                      -- Lower Legs
            [9] = nil                       -- Unknown
        }
    },
    [1] = {
        ProtectsAgainst = {                          -- Indexed by Bone Group, contains a list of Wounds that are protected, or nil
            [0] = nil,                               -- Head
            [1] = nil,                               -- Neck
            [2] = {                                  -- Upper Chest
                ["9MM-GSW"] = { 4.0, 0.1 },          -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 4.0, 0.1 },          -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 4.0, 0.1 },          -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 4.0, 0.1 },          -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 4.0, 0.1 },          -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [3] = {                                  -- Lower Chest
                ["9MM-GSW"] = { 4.0, 0.1 },          -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 4.0, 0.1 },          -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 4.0, 0.1 },          -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 4.0, 0.1 },          -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 4.0, 0.1 },          -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [4] = nil,                               -- Upper Arms
            [5] = nil,                               -- Lower Arms
            [6] = nil,                               -- Hands
            [7] = nil,                               -- Upper Legs
            [8] = nil,                               -- Lower Legs
            [9] = nil                                -- Unknown
        }
    },
    [2] = {
        ProtectsAgainst = {                      -- Indexed by Bone Group, contains a list of Wounds that are protected, or nil
            [0] = nil,                           -- Head
            [1] = nil,                           -- Neck
            [2] = {                              -- Upper Chest
                ["9MM-GSW"] = { 4.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 4.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 4.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },   -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },   -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [3] = {                              -- Lower Chest
                ["9MM-GSW"] = { 4.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 4.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 4.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },   -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },   -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [4] = nil,                           -- Upper Arms
            [5] = nil,                           -- Lower Arms
            [6] = nil,                           -- Hands
            [7] = nil,                           -- Upper Legs
            [8] = nil,                           -- Lower Legs
            [9] = nil                            -- Unknown
        }
    },
    [3] = {
        ProtectsAgainst = {                 -- Indexed by Bone Group, contains a list of Wounds that are protected, or nil
            [0] = {                         -- Head
                ["9MM-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [1] = nil,                      -- Neck
            [2] = {                         -- Upper Chest
                ["9MM-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [3] = {                         -- Lower Chest
                ["9MM-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 4.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [4] = nil,                      -- Upper Arms
            [5] = nil,                      -- Lower Arms
            [6] = nil,                      -- Hands
            [7] = nil,                      -- Upper Legs
            [8] = nil,                      -- Lower Legs
            [9] = nil                       -- Unknown
        }
    },


    [4] = {
        ProtectsAgainst = {                          -- Indexed by Bone Group, contains a list of Wounds that are protected, or nil
            [0] = nil,                               -- Head
            [1] = nil,                               -- Neck
            [2] = {                                  -- Upper Chest
                ["electrical"] = { 40.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["large-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["9MM-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["50c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [3] = {                                  -- Lower Chest
                ["electrical"] = { 40.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["large-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["9MM-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["50c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [4] = {
                ["electrical"] = { 40.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["large-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["9MM-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["50c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },                                       -- Upper Arms
            [5] = {
                ["electrical"] = { 40.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["large-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["9MM-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["50c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },                                       -- Lower Arms
            [6] = {
                ["electrical"] = { 40.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["large-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["9MM-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["50c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },                                       -- Hands
            [7] = {
                ["electrical"] = { 40.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["large-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["9MM-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["50c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },                                       -- Upper Legs
            [8] = {
                ["electrical"] = { 40.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["large-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["9MM-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["50c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },                                       -- Lower Legs
            [9] = {
                ["electrical"] = { 40.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["large-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["9MM-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["50c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            }                                        -- Unknown
        }
    },
    [5] = {
        ProtectsAgainst = {                          -- Indexed by Bone Group, contains a list of Wounds that are protected, or nil
            [0] = {                                  -- Head
                ["electrical"] = { 40.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["large-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["9MM-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["50c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },
            [1] = {
                ["electrical"] = { 40.0, 0.1 },      -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-blunt"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["heavy-blunt"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["minor-sharp"] = { 40.0, 0.1 },     -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["mid-sharp"] = { 40.0, 0.1 },       -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["small-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["large-explosive"] = { 40.0, 0.1 }, -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["12g-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["9MM-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["45c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["556-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["762-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
                ["50c-GSW"] = { 40.0, 0.1 },         -- How much to divide the damage by for Damage, and Ragdoll Time. Ragdoll Time is a Multiplier.
            },                                       -- Neck
            [2] = nil,                               -- Upper Chest
            [3] = nil,                               -- Lower Chest
            [4] = nil,                               -- Upper Arms
            [5] = nil,                               -- Lower Arms
            [6] = nil,                               -- Hands
            [7] = nil,                               -- Upper Legs
            [8] = nil,                               -- Lower Legs
            [9] = nil                                -- Unknown
        }
    }
}
