Framework_Medical_Items = {
    ["firstaid"] = {
        UseProgressBar = true,                                      -- Use Progress Bar
        TimeToApply = 5,                                            -- Progressbar Time in Seconds
        Animation = {
            [1] = "mini@cpr@char_a@cpr_str",                        -- Animation Dictionary. Nil to Disable.
            [2] = "cpr_pumpchest"                                   -- Animation Name. Nil to Disable.
        },
        Effects = {
            Blackout        = 0,                                    -- Clear Blackout Effect, 0 for False, 1 for True
            Bleedout        = 2,                                    -- Clear Bleedout Effect, 0 for False, 1 for only 1 hole, 2 for all holes
            BoneFracture    = 0,                                    -- Clear Bone Fracture Effect, 0 for False, 1 for True
            Concussion      = 0,                                    -- Clear Concussion Effect, 0 for False, 1 for True
            Health          = 50,                                   -- Add This Amount to Player Health
            Hunger          = 10,                                   -- Add This Amount to Player Hunger
            Thirst          = 10,                                   -- Add This Amount to Player Thirst
            Paralyzation    = 0,                                    -- Clear Paralyzation Effect, 0 for False, 1 for True
            Shock           = 0,                                    -- Clear Shock Effect, 0 for False, 1 for True
            TBI             = 0,                                    -- Clear TBI Effect, 0 for False, 1 for True
            TunnelVision    = 1,                                    -- Clear Tunnel Vision Effect, 0 for False, 1 for True
            ReviveDead      = 1,                                    -- Revive Dead Player, 0 for False, 1 for can Revive Someone Else, 2 for can Revive Someone Else and Themselves
            ClearRecords    = 1,                                    -- Clear Damage Records, 0 for False, 1 for Realistic (Won't Remove Headshots), 2 for Clear All Records
            AddBlood        = 1000,                                 -- Add This Amount to Player Blood
        }
    },
    ["bandage"] = {
        UseProgressBar = true,                                      -- Use Progress Bar
        TimeToApply = 1,                                            -- Progressbar Time in Seconds
        Animation = {"mini@cpr@char_a@cpr_str", "cpr_pumpchest"},   -- Dictionary, Animation
        Effects = {
            Blackout        = 0,                                    -- Clear Blackout Effect, 0 for False, 1 for True
            Bleedout        = 1,                                    -- Clear Bleedout Effect, 0 for False, 1 for only 1 hole, 2 for all holes
            BoneFracture    = 0,                                    -- Clear Bone Fracture Effect, 0 for False, 1 for True
            Concussion      = 0,                                    -- Clear Concussion Effect, 0 for False, 1 for True
            Health          = 10,                                   -- Add This Amount to Player Health
            Hunger          = 0,                                    -- Add This Amount to Player Hunger
            Thirst          = 0,                                    -- Add This Amount to Player Thirst
            Paralyzation    = 0,                                    -- Clear Paralyzation Effect, 0 for False, 1 for True
            Shock           = 0,                                    -- Clear Shock Effect, 0 for False, 1 for True
            TBI             = 0,                                    -- Clear TBI Effect, 0 for False, 1 for True
            TunnelVision    = 0,                                    -- Clear Tunnel Vision Effect, 0 for False, 1 for True
            ReviveDead      = 0,                                    -- Revive Dead Player, 0 for False, 1 for can Revive Someone Else, 2 for can Revive Someone Else and Themselves
            ClearRecords    = 0,                                    -- Clear Damage Records, 0 for False, 1 for Realistic (Won't Remove Headshots), 2 for Clear All Records
            AddBlood        = 0,                                    -- Add This Amount to Player Blood
        }
    },
    ["ifaks"] = {
        UseProgressBar = true,                                      -- Use Progress Bar
        TimeToApply = 10,                                           -- Progressbar Time in Seconds
        Animation = {"mini@cpr@char_a@cpr_str", "cpr_pumpchest"},   -- Dictionary, Animation
        Effects = {
            Blackout        = 1,                                    -- Clear Blackout Effect, 0 for False, 1 for True
            Bleedout        = 2,                                    -- Clear Bleedout Effect, 0 for False, 1 for only 1 hole, 2 for all holes
            BoneFracture    = 1,                                    -- Clear Bone Fracture Effect, 0 for False, 1 for True
            Concussion      = 1,                                    -- Clear Concussion Effect, 0 for False, 1 for True
            Health          = 100,                                  -- Add This Amount to Player Health
            Hunger          = 100,                                  -- Add This Amount to Player Hunger
            Thirst          = 100,                                  -- Add This Amount to Player Thirst
            Paralyzation    = 0,                                    -- Clear Paralyzation Effect, 0 for False, 1 for True
            Shock           = 1,                                    -- Clear Shock Effect, 0 for False, 1 for True
            TBI             = 1,                                    -- Clear TBI Effect, 0 for False, 1 for True
            TunnelVision    = 1,                                    -- Clear Tunnel Vision Effect, 0 for False, 1 for True
            ReviveDead      = 2,                                    -- Revive Dead Player, 0 for False, 1 for can Revive Someone Else, 2 for can Revive Someone Else and Themselves
            ClearRecords    = 1,                                    -- Clear Damage Records, 0 for False, 1 for Realistic (Won't Remove Headshots), 2 for Clear All Records
            AddBlood        = 1500,                                 -- Add This Amount to Player Blood
        }
    },
    ["painkillers"] = {
        UseProgressBar = true,                                      -- Use Progress Bar
        TimeToApply = 2,                                            -- Progressbar Time in Seconds
        Animation = {"mini@cpr@char_a@cpr_str", "cpr_pumpchest"},   -- Dictionary, Animation
        Effects = {
            Blackout        = 1,                                    -- Clear Blackout Effect, 0 for False, 1 for True
            Bleedout        = 0,                                    -- Clear Bleedout Effect, 0 for False, 1 for only 1 hole, 2 for all holes
            BoneFracture    = 1,                                    -- Clear Bone Fracture Effect, 0 for False, 1 for True
            Concussion      = 1,                                    -- Clear Concussion Effect, 0 for False, 1 for True
            Health          = 0,                                    -- Add This Amount to Player Health
            Hunger          = 0,                                    -- Add This Amount to Player Hunger
            Thirst          = 0,                                    -- Add This Amount to Player Thirst
            Paralyzation    = 0,                                    -- Clear Paralyzation Effect, 0 for False, 1 for True
            Shock           = 0,                                    -- Clear Shock Effect, 0 for False, 1 for True
            TBI             = 0,                                    -- Clear TBI Effect, 0 for False, 1 for True
            TunnelVision    = 1,                                    -- Clear Tunnel Vision Effect, 0 for False, 1 for True
            ReviveDead      = 0,                                    -- Revive Dead Player, 0 for False, 1 for can Revive Someone Else, 2 for can Revive Someone Else and Themselves
            ClearRecords    = 0,                                    -- Clear Damage Records, 0 for False, 1 for Realistic (Won't Remove Headshots), 2 for Clear All Records
            AddBlood        = 0,                                    -- Add This Amount to Player Blood
        }
    },
    ["walkstick"] = {
        UseProgressBar = true,                                      -- Use Progress Bar
        TimeToApply = 2,                                            -- Progressbar Time in Seconds
        Animation = {"mini@cpr@char_a@cpr_str", "cpr_pumpchest"},   -- Dictionary, Animation
        Effects = {
            Blackout        = 0,                                    -- Clear Blackout Effect, 0 for False, 1 for True
            Bleedout        = 0,                                    -- Clear Bleedout Effect, 0 for False, 1 for only 1 hole, 2 for all holes
            BoneFracture    = 0,                                    -- Clear Bone Fracture Effect, 0 for False, 1 for True
            Concussion      = 0,                                    -- Clear Concussion Effect, 0 for False, 1 for True
            Health          = 0,                                    -- Add This Amount to Player Health
            Hunger          = 0,                                    -- Add This Amount to Player Hunger
            Thirst          = 0,                                    -- Add This Amount to Player Thirst
            Paralyzation    = 1,                                    -- Clear Paralyzation Effect, 0 for False, 1 for True
            Shock           = 0,                                    -- Clear Shock Effect, 0 for False, 1 for True
            TBI             = 0,                                    -- Clear TBI Effect, 0 for False, 1 for True
            TunnelVision    = 0,                                    -- Clear Tunnel Vision Effect, 0 for False, 1 for True
            ReviveDead      = 0,                                    -- Revive Dead Player, 0 for False, 1 for can Revive Someone Else, 2 for can Revive Someone Else and Themselves
            ClearRecords    = 0,                                    -- Clear Damage Records, 0 for False, 1 for Realistic (Won't Remove Headshots), 2 for Clear All Records
            AddBlood        = 0,                                    -- Add This Amount to Player Blood
        }
    }
}