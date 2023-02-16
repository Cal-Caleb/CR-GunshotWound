ArmorGroups = {
    [0] = {
        ProtectsAgainst = { -- Indexed by Bone Group, contains a list of Wounds that are protected, or nil
            [0] = { -- Head
                ["9MM-GSW"] = {4.0, 10.0} -- How much to divide the damage by for Damage, and Ragdoll Time
            },
            [1] = nil, -- Neck
            [2] = nil, -- Upper Chest
            [3] = nil, -- Lower Chest
            [4] = nil, -- Upper Arms
            [5] = nil, -- Lower Arms
            [6] = nil, -- Hands
            [7] = nil, -- Upper Legs
            [8] = nil, -- Lower Legs
            [9] = nil -- Unknown
        }
    },
    [1] = {
        ProtectsAgainst = { -- Indexed by Bone Group, contains a list of Wounds that are protected, or nil
            [0] = nil, -- Head
            [1] = nil, -- Neck
            [2] = { -- Upper Chest
                ["9MM-GSW"] = {4.0, 10.0} -- How much to divide the damage by for Damage, and Ragdoll Time
            },
            [3] = { -- Lower Chest
                ["9MM-GSW"] = {4.0, 10.0} -- How much to divide the damage by for Damage, and Ragdoll Time
            },
            [4] = nil, -- Upper Arms
            [5] = nil, -- Lower Arms
            [6] = nil, -- Hands
            [7] = nil, -- Upper Legs
            [8] = nil, -- Lower Legs
            [9] = nil -- Unknown
        }
    }
}