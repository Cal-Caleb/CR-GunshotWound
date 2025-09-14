BoneGroups = {
    -- 0
    Head = {
        Id = 0,
        PlainText = "Head",
        DamageMultiplier = 2.25,
        Ragdoll = { Instant = true, TimeMultiplier = 1.5 },
        Paralysis = { Chance = 0.05 },
        ArterialBleed = { Chance = 0.15, Multiplier = 1.4 },
        KnockoutChance = 0.65,
        Organs = { Brain = 0.85, Eyes = 0.10 },
        PainShock = { Chance = 0.55, Multiplier = 1.3 }
    },

    -- 1
    Neck = {
        Id = 1,
        PlainText = "Neck",
        DamageMultiplier = 1.9,
        Ragdoll = { Instant = true, TimeMultiplier = 1.3 },
        Paralysis = { Chance = 0.35 },
        ArterialBleed = { Chance = 0.45, Multiplier = 1.6 },
        AirwayCompromiseChance = 0.30,
        PainShock = { Chance = 0.60, Multiplier = 1.25 }
    },

    -- 2
    UpperThorax = {
        Id = 2,
        PlainText = "Upper Chest",
        DamageMultiplier = 1.6,
        Ragdoll = { Instant = false, TimeMultiplier = 1.1 },
        Paralysis = { Chance = 0.02 },
        ArterialBleed = { Chance = 0.25, Multiplier = 1.4 },
        Organs = { Heart = 0.25, Lungs = 0.55 },
        PneumothoraxChance = 0.45,
        PainShock = { Chance = 0.45, Multiplier = 1.2 }
    },

    -- 3
    LowerThorax = {
        Id = 3,
        PlainText = "Lower Chest",
        DamageMultiplier = 1.35,
        Ragdoll = { Instant = false, TimeMultiplier = 1.0 },
        ArterialBleed = { Chance = 0.18, Multiplier = 1.2 },
        Organs = { Lungs = 0.35, Diaphragm = 0.25 },
        PneumothoraxChance = 0.25
    },

    -- 4
    Abdomen = {
        Id = 4,
        PlainText = "Abdomen",
        DamageMultiplier = 1.45,
        Ragdoll = { Instant = false, TimeMultiplier = 0.9 },
        ArterialBleed = { Chance = 0.22, Multiplier = 1.2 },
        Organs = { Liver = 0.35, Spleen = 0.25, Bowel = 0.30, Kidney = 0.25 },
        InternalBleedChance = 0.55,
        PainShock = { Chance = 0.40, Multiplier = 1.1 }
    },

    -- 5
    Pelvis_Lumbar = {
        Id = 5,
        PlainText = "Pelvis / Lower Back",
        DamageMultiplier = 1.4,
        Ragdoll = { Instant = false, TimeMultiplier = 1.2 },
        Paralysis = { Chance = 0.15 },
        ArterialBleed = { Chance = 0.30, Multiplier = 1.5 },
        GaitImpairment = 0.75
    },

    -- 6
    Shoulder_Clavicle = {
        Id = 6,
        PlainText = "Shoulder / Clavicle",
        DamageMultiplier = 1.1,
        Ragdoll = { Instant = false, TimeMultiplier = 0.9 },
        ArterialBleed = { Chance = 0.12, Multiplier = 1.15 },
        Fracture = {
            DisabledControls = { 12, 13, 14, 15, 16, 17, 25, 37, 38, 45, 50, 47, 68, 91, 157, 158, 159, 160, 161, 162, 163, 164, 165, 261, 262 },
            DropAIWeapon = true,
            InjuredWalkstyle = false
        }
    },

    -- 7
    UpperArm = {
        Id = 7,
        PlainText = "Upper Arm",
        DamageMultiplier = 1.05,
        Ragdoll = { Instant = false, TimeMultiplier = 0.9 },
        ArterialBleed = { Chance = 0.08, Multiplier = 1.1 }
    },

    -- 8
    Elbow = {
        Id = 8,
        PlainText = "Elbow",
        DamageMultiplier = 1.0,
        Ragdoll = { Instant = false, TimeMultiplier = 0.9 }
    },

    -- 9
    Forearm = {
        Id = 9,
        PlainText = "Lower Arm",
        DamageMultiplier = 1.0,
        Ragdoll = { Instant = false, TimeMultiplier = 0.9 },
        ArterialBleed = { Chance = 0.07, Multiplier = 1.1 }
    },

    -- 10
    Wrist_Hand = {
        Id = 10,
        PlainText = "Hand",
        DamageMultiplier = 0.95,
        Ragdoll = { Instant = false, TimeMultiplier = 0.85 },
        ArterialBleed = { Chance = 0.05, Multiplier = 1.05 },
        Fracture = {
            DisabledControls = { 12, 13, 14, 15, 16, 17, 25, 37, 38, 45, 50, 47, 68, 91, 157, 158, 159, 160, 161, 162, 163, 164, 165, 261, 262 },
            DropAIWeapon = true,
            InjuredWalkstyle = false
        }
    },

    -- 11
    UpperLeg = {
        Id = 11,
        PlainText = "Upper Leg",
        DamageMultiplier = 1.15,
        Ragdoll = { Instant = true, TimeMultiplier = 1.2 },
        ArterialBleed = { Chance = 0.40, Multiplier = 1.7, Artery = "Femoral" },
        GaitImpairment = 0.90
    },

    -- 12
    Knee = {
        Id = 12,
        PlainText = "Knee",
        DamageMultiplier = 1.05,
        Ragdoll = { Instant = true, TimeMultiplier = 1.15 },
        GaitImpairment = 0.95
    },

    -- 13
    LowerLeg = {
        Id = 13,
        PlainText = "Lower Leg",
        DamageMultiplier = 1.0,
        Ragdoll = { Instant = true, TimeMultiplier = 1.1 },
        ArterialBleed = { Chance = 0.12, Multiplier = 1.2 },
        GaitImpairment = 0.85
    },

    -- 14
    Ankle_Foot = {
        Id = 14,
        PlainText = "Foot",
        DamageMultiplier = 0.9,
        Ragdoll = { Instant = true, TimeMultiplier = 1.0 },
        GaitImpairment = 0.70
    },

    -- 99 (fallback/unknown)
    Unknown = {
        Id = 99,
        PlainText = "Unknown",
        DamageMultiplier = 1.0,
        Ragdoll = { Instant = false, TimeMultiplier = 1.0 }
    }
}
