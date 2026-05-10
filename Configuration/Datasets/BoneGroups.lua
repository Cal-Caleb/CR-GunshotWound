--[[============================================================================
  BONE WOUND CONFIG (readable, no functions)
  ------------------------------------------------------------------------------

  MATRIX SHAPE (access pattern):
    BoneGroups[BoneGroup][Side][PenetrationLevel] = {
      ProjectileDensity = 0.00..1.00,  -- resistance to bullet passage (0 = passes easily, 1 = cannot pass)
      ArteryDensity     = 0.00..1.00,  -- relative presence of major arteries (affects lethality/bleeding in your logic)
      BoneDensity       = 0.00..1.00,  -- structural bone density (higher = harder to penetrate, more likely to fracture)
      OrganDensity      = 0.00..1.00,  -- vital organ presence in this voxel of the body
      OrganType         = number,      -- see OrganTypes enum (commented below)
      IsFatal           = true/false,  -- whether this side+penetration is considered lethal
      BoneFracture      = number       -- see FractureTypes enum (commented below) — 0 means “no fracture”
    }

  SIDES (clockwise):
    0 = Front, 1 = Right, 2 = Back, 3 = Left

  PENETRATION LEVELS:
    0=None, 1=Graze, 2=Soft-tissue, 3=Through-bone, 4=Over-penetration/fragmentation

  PLAIN-TEXT MEDICAL NAMES:
    Each bone group includes: plain_text_medical = "<human-friendly name>"
    In your code, you’ll present events like:
      "Electrical Injury to the " .. BoneGroups[group_index].plain_text_medical

  ------------------------------------------------------------------------------

  ENUMERATIONS (not defined as code on purpose; numbers are inlined below):
    FractureTypes:
      0=None, 1=Skull, 2=Face, 3=CervicalSpine, 4=Rib, 5=Thoracic/LumbarSpine,
      6=Clavicle, 7=Humerus, 8=RadiusUlna, 9=Hand, 10=Finger,
      11=Femur, 12=TibiaFibula, 13=Foot, 14=Toe

    OrganTypes:
      0=None, 1=Brain, 2=Eyes/Sinuses, 3=Airway/NeckVessels,
      4=Heart/Lungs, 5=AbdominalViscera, 6=Pelvis, 7=MajorVessels, 8=Muscle

  ------------------------------------------------------------------------------

  REALISM GUIDELINES APPLIED:
    • HEAD: high bone & organ density; any penetration ≥3 generally fatal.
    • NECK: dense in major vessels/airway; penetration ≥2 often fatal.
    • UPPER CHEST (heart/lungs/spine): ≥3 generally fatal; back shots are worse (spine/major vessels).
    • LOWER CHEST/ABDOMEN/PELVIS: ≥3 often fatal (solid organs/major vessels).
    • LONG BONES (humerus/femur): fractures at ≥2; rarely directly fatal.
    • FOREARMS/LOWER LEGS: fractures at ≥2.
    • HANDS/FINGERS/FEET/TOES: fractures at ≥2; non-fatal.

============================================================================]] --

-- TODO: Add Effect Configs to each Penetration Level.
--[[
    Damage = {
        DamageMulti = 1.0, -- Higher meaning more damage, lower meaning less damage
    }
    Fragmentation = {
        SpreadMulti = 1.0, -- Higher meaning more likely for fragments to spread, lower meaning harder
    }
    Bleeding = {
        BleedMulti = 1.0, -- Base bleed multi
        ArterialBleedMulti = 1.0, -- Bleeds are done in ML/second, lower means less bleeding, higher means more bleeding
        InternalBleedMulti -- Base internal bleed multi
    }
]]

BoneGroups = {

    -- /////////////////////////////////////////////////////////////////////////
    -- 0 — HEAD (Skull / Brain)
    -- plain_text_medical: used in “X to the <name>”
    -- Fatal rule: any side, penetration >=3 ==> IsFatal=true
    -- Fracture rule: Skull fractures at penetration >=3
    -- /////////////////////////////////////////////////////////////////////////
    [0] = {
        plain_text_medical = "Head (Skull/Brain)",

        -- FRONT (0)
        [0] = {
            -- Pen 0
            [0] = { ProjectileDensity = 0.80, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            -- Pen 1
            [1] = { ProjectileDensity = 0.82, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            -- Pen 2
            [2] = { ProjectileDensity = 0.85, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            -- Pen 3
            [3] = { ProjectileDensity = 0.88, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = true, BoneFracture = 1 },
            -- Pen 4
            [4] = { ProjectileDensity = 0.90, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = true, BoneFracture = 1 }
        },

        -- RIGHT (1)
        [1] = {
            [0] = { ProjectileDensity = 0.82, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.84, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.86, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.89, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = true, BoneFracture = 1 },
            [4] = { ProjectileDensity = 0.91, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = true, BoneFracture = 1 }
        },

        -- BACK (2)
        [2] = {
            [0] = { ProjectileDensity = 0.85, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.87, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.89, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.91, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = true, BoneFracture = 1 },
            [4] = { ProjectileDensity = 0.93, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = true, BoneFracture = 1 }
        },

        -- LEFT (3)
        [3] = {
            [0] = { ProjectileDensity = 0.82, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.84, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.86, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = false, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.89, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = true, BoneFracture = 1 },
            [4] = { ProjectileDensity = 0.91, ArteryDensity = 0.35, BoneDensity = 0.95, OrganDensity = 0.95, OrganType = 1, IsFatal = true, BoneFracture = 1 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 1 — FACE (facial bones/soft tissue)
    -- Fatal rule: extreme penetration (4) can be fatal; otherwise typically non-fatal.
    -- Fracture rule: facial fractures at penetration >=3.
    -- /////////////////////////////////////////////////////////////////////////
    [1] = {
        plain_text_medical = "Face",

        [0] = {
            [0] = { ProjectileDensity = 0.65, ArteryDensity = 0.50, BoneDensity = 0.55, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.66, ArteryDensity = 0.50, BoneDensity = 0.55, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.67, ArteryDensity = 0.50, BoneDensity = 0.55, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.70, ArteryDensity = 0.50, BoneDensity = 0.58, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 2 },
            [4] = { ProjectileDensity = 0.72, ArteryDensity = 0.50, BoneDensity = 0.58, OrganDensity = 0.40, OrganType = 2, IsFatal = true, BoneFracture = 2 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.66, ArteryDensity = 0.50, BoneDensity = 0.55, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.67, ArteryDensity = 0.50, BoneDensity = 0.55, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.68, ArteryDensity = 0.50, BoneDensity = 0.56, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.71, ArteryDensity = 0.50, BoneDensity = 0.58, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 2 },
            [4] = { ProjectileDensity = 0.73, ArteryDensity = 0.50, BoneDensity = 0.58, OrganDensity = 0.40, OrganType = 2, IsFatal = true, BoneFracture = 2 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.68, ArteryDensity = 0.50, BoneDensity = 0.55, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.69, ArteryDensity = 0.50, BoneDensity = 0.55, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.70, ArteryDensity = 0.50, BoneDensity = 0.56, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.73, ArteryDensity = 0.50, BoneDensity = 0.58, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 2 },
            [4] = { ProjectileDensity = 0.75, ArteryDensity = 0.50, BoneDensity = 0.58, OrganDensity = 0.40, OrganType = 2, IsFatal = true, BoneFracture = 2 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.66, ArteryDensity = 0.50, BoneDensity = 0.55, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.67, ArteryDensity = 0.50, BoneDensity = 0.55, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.68, ArteryDensity = 0.50, BoneDensity = 0.56, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.71, ArteryDensity = 0.50, BoneDensity = 0.58, OrganDensity = 0.35, OrganType = 2, IsFatal = false, BoneFracture = 2 },
            [4] = { ProjectileDensity = 0.73, ArteryDensity = 0.50, BoneDensity = 0.58, OrganDensity = 0.40, OrganType = 2, IsFatal = true, BoneFracture = 2 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 2 — NECK (airway / carotids / vertebrae)
    -- Fatal rule: any side, penetration >=2 ==> IsFatal=true
    -- Fracture rule: cervical spine fractures at penetration >=3
    -- /////////////////////////////////////////////////////////////////////////
    [2] = {
        plain_text_medical = "Neck",

        [0] = {
            [0] = { ProjectileDensity = 0.40, ArteryDensity = 0.95, BoneDensity = 0.25, OrganDensity = 0.85, OrganType = 3, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.42, ArteryDensity = 0.95, BoneDensity = 0.25, OrganDensity = 0.85, OrganType = 3, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.45, ArteryDensity = 0.95, BoneDensity = 0.25, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.48, ArteryDensity = 0.95, BoneDensity = 0.30, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 3 },
            [4] = { ProjectileDensity = 0.50, ArteryDensity = 0.95, BoneDensity = 0.30, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 3 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.42, ArteryDensity = 0.95, BoneDensity = 0.25, OrganDensity = 0.85, OrganType = 3, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.44, ArteryDensity = 0.95, BoneDensity = 0.25, OrganDensity = 0.85, OrganType = 3, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.46, ArteryDensity = 0.95, BoneDensity = 0.25, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.49, ArteryDensity = 0.95, BoneDensity = 0.30, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 3 },
            [4] = { ProjectileDensity = 0.51, ArteryDensity = 0.95, BoneDensity = 0.30, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 3 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.45, ArteryDensity = 0.95, BoneDensity = 0.30, OrganDensity = 0.85, OrganType = 3, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.47, ArteryDensity = 0.95, BoneDensity = 0.30, OrganDensity = 0.85, OrganType = 3, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.49, ArteryDensity = 0.95, BoneDensity = 0.30, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.52, ArteryDensity = 0.95, BoneDensity = 0.35, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 3 },
            [4] = { ProjectileDensity = 0.54, ArteryDensity = 0.95, BoneDensity = 0.35, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 3 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.42, ArteryDensity = 0.95, BoneDensity = 0.25, OrganDensity = 0.85, OrganType = 3, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.44, ArteryDensity = 0.95, BoneDensity = 0.25, OrganDensity = 0.85, OrganType = 3, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.46, ArteryDensity = 0.95, BoneDensity = 0.25, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 0 },
            [3] = { ProjectileDensity = 0.49, ArteryDensity = 0.95, BoneDensity = 0.30, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 3 },
            [4] = { ProjectileDensity = 0.51, ArteryDensity = 0.95, BoneDensity = 0.30, OrganDensity = 0.85, OrganType = 3, IsFatal = true, BoneFracture = 3 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 3 — UPPER CHEST (heart / lungs / upper ribs / clavicles / thoracic spine)
    -- Fatal rule: penetration >=3 usually fatal; BACK (2) slightly worse (spine/major vessels).
    -- Fracture rule: ribs/clavicle/spine fracture at penetration >=2 (spine emphasized on BACK).
    -- /////////////////////////////////////////////////////////////////////////
    [3] = {
        plain_text_medical = "Upper Chest",

        [0] = {
            [0] = { ProjectileDensity = 0.70, ArteryDensity = 0.70, BoneDensity = 0.70, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.72, ArteryDensity = 0.70, BoneDensity = 0.70, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.74, ArteryDensity = 0.70, BoneDensity = 0.72, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 4 },
            [3] = { ProjectileDensity = 0.77, ArteryDensity = 0.70, BoneDensity = 0.75, OrganDensity = 0.88, OrganType = 4, IsFatal = true, BoneFracture = 4 },
            [4] = { ProjectileDensity = 0.80, ArteryDensity = 0.70, BoneDensity = 0.75, OrganDensity = 0.90, OrganType = 4, IsFatal = true, BoneFracture = 4 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.72, ArteryDensity = 0.70, BoneDensity = 0.72, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.73, ArteryDensity = 0.70, BoneDensity = 0.72, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.75, ArteryDensity = 0.70, BoneDensity = 0.74, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 6 }, -- clavicle stress
            [3] = { ProjectileDensity = 0.78, ArteryDensity = 0.70, BoneDensity = 0.76, OrganDensity = 0.88, OrganType = 4, IsFatal = true, BoneFracture = 6 },
            [4] = { ProjectileDensity = 0.81, ArteryDensity = 0.70, BoneDensity = 0.76, OrganDensity = 0.90, OrganType = 4, IsFatal = true, BoneFracture = 6 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.78, ArteryDensity = 0.70, BoneDensity = 0.80, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.79, ArteryDensity = 0.70, BoneDensity = 0.80, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.81, ArteryDensity = 0.70, BoneDensity = 0.82, OrganDensity = 0.88, OrganType = 4, IsFatal = true, BoneFracture = 5 }, -- spine & great vessels
            [3] = { ProjectileDensity = 0.84, ArteryDensity = 0.70, BoneDensity = 0.85, OrganDensity = 0.90, OrganType = 4, IsFatal = true, BoneFracture = 5 },
            [4] = { ProjectileDensity = 0.87, ArteryDensity = 0.70, BoneDensity = 0.85, OrganDensity = 0.92, OrganType = 4, IsFatal = true, BoneFracture = 5 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.72, ArteryDensity = 0.70, BoneDensity = 0.72, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.73, ArteryDensity = 0.70, BoneDensity = 0.72, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.75, ArteryDensity = 0.70, BoneDensity = 0.74, OrganDensity = 0.85, OrganType = 4, IsFatal = false, BoneFracture = 6 },
            [3] = { ProjectileDensity = 0.78, ArteryDensity = 0.70, BoneDensity = 0.76, OrganDensity = 0.88, OrganType = 4, IsFatal = true, BoneFracture = 6 },
            [4] = { ProjectileDensity = 0.81, ArteryDensity = 0.70, BoneDensity = 0.76, OrganDensity = 0.90, OrganType = 4, IsFatal = true, BoneFracture = 6 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 4 — LOWER CHEST / ABDOMEN / PELVIS
    -- Fatal rule: penetration >=3 often fatal (solid organs/major vessels).
    -- Fracture rule: ribs/spine/pelvis at penetration >=2 (spine emphasized posteriorly).
    -- /////////////////////////////////////////////////////////////////////////
    [4] = {
        plain_text_medical = "Lower Chest / Abdomen / Pelvis",

        [0] = {
            [0] = { ProjectileDensity = 0.65, ArteryDensity = 0.60, BoneDensity = 0.55, OrganDensity = 0.90, OrganType = 5, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.66, ArteryDensity = 0.60, BoneDensity = 0.55, OrganDensity = 0.91, OrganType = 5, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.68, ArteryDensity = 0.60, BoneDensity = 0.57, OrganDensity = 0.92, OrganType = 5, IsFatal = false, BoneFracture = 4 },
            [3] = { ProjectileDensity = 0.72, ArteryDensity = 0.65, BoneDensity = 0.60, OrganDensity = 0.95, OrganType = 5, IsFatal = true, BoneFracture = 4 },
            [4] = { ProjectileDensity = 0.75, ArteryDensity = 0.65, BoneDensity = 0.60, OrganDensity = 0.96, OrganType = 5, IsFatal = true, BoneFracture = 4 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.66, ArteryDensity = 0.60, BoneDensity = 0.60, OrganDensity = 0.90, OrganType = 6, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.67, ArteryDensity = 0.60, BoneDensity = 0.60, OrganDensity = 0.91, OrganType = 6, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.69, ArteryDensity = 0.60, BoneDensity = 0.62, OrganDensity = 0.92, OrganType = 6, IsFatal = false, BoneFracture = 4 },
            [3] = { ProjectileDensity = 0.73, ArteryDensity = 0.65, BoneDensity = 0.65, OrganDensity = 0.94, OrganType = 6, IsFatal = true, BoneFracture = 4 },
            [4] = { ProjectileDensity = 0.76, ArteryDensity = 0.65, BoneDensity = 0.65, OrganDensity = 0.95, OrganType = 6, IsFatal = true, BoneFracture = 4 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.70, ArteryDensity = 0.60, BoneDensity = 0.65, OrganDensity = 0.90, OrganType = 5, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.71, ArteryDensity = 0.60, BoneDensity = 0.65, OrganDensity = 0.91, OrganType = 5, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.73, ArteryDensity = 0.65, BoneDensity = 0.68, OrganDensity = 0.93, OrganType = 5, IsFatal = true, BoneFracture = 5 }, -- posterior spine risk
            [3] = { ProjectileDensity = 0.76, ArteryDensity = 0.65, BoneDensity = 0.70, OrganDensity = 0.95, OrganType = 5, IsFatal = true, BoneFracture = 5 },
            [4] = { ProjectileDensity = 0.79, ArteryDensity = 0.65, BoneDensity = 0.70, OrganDensity = 0.96, OrganType = 5, IsFatal = true, BoneFracture = 5 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.66, ArteryDensity = 0.60, BoneDensity = 0.60, OrganDensity = 0.90, OrganType = 6, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.67, ArteryDensity = 0.60, BoneDensity = 0.60, OrganDensity = 0.91, OrganType = 6, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.69, ArteryDensity = 0.60, BoneDensity = 0.62, OrganDensity = 0.92, OrganType = 6, IsFatal = false, BoneFracture = 4 },
            [3] = { ProjectileDensity = 0.73, ArteryDensity = 0.65, BoneDensity = 0.65, OrganDensity = 0.94, OrganType = 6, IsFatal = true, BoneFracture = 4 },
            [4] = { ProjectileDensity = 0.76, ArteryDensity = 0.65, BoneDensity = 0.65, OrganDensity = 0.95, OrganType = 6, IsFatal = true, BoneFracture = 4 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 5 — UPPER LEFT ARM (Humerus) — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [5] = {
        plain_text_medical = "Upper Left Arm",

        [0] = {
            [0] = { ProjectileDensity = 0.55, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.56, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.58, ArteryDensity = 0.35, BoneDensity = 0.78, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [3] = { ProjectileDensity = 0.60, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [4] = { ProjectileDensity = 0.62, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.56, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.57, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.59, ArteryDensity = 0.35, BoneDensity = 0.78, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [3] = { ProjectileDensity = 0.61, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [4] = { ProjectileDensity = 0.63, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.57, ArteryDensity = 0.35, BoneDensity = 0.78, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.58, ArteryDensity = 0.35, BoneDensity = 0.78, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.60, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [3] = { ProjectileDensity = 0.62, ArteryDensity = 0.35, BoneDensity = 0.82, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [4] = { ProjectileDensity = 0.64, ArteryDensity = 0.35, BoneDensity = 0.82, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.56, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.57, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.59, ArteryDensity = 0.35, BoneDensity = 0.78, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [3] = { ProjectileDensity = 0.61, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [4] = { ProjectileDensity = 0.63, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 6 — LOWER LEFT ARM (Radius/Ulna) — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [6] = {
        plain_text_medical = "Lower Left Arm",

        [0] = {
            [0] = { ProjectileDensity = 0.50, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.51, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.53, ArteryDensity = 0.35, BoneDensity = 0.68, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [3] = { ProjectileDensity = 0.55, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [4] = { ProjectileDensity = 0.57, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.51, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.52, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.54, ArteryDensity = 0.35, BoneDensity = 0.68, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [3] = { ProjectileDensity = 0.56, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [4] = { ProjectileDensity = 0.58, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.52, ArteryDensity = 0.35, BoneDensity = 0.68, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.53, ArteryDensity = 0.35, BoneDensity = 0.68, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.55, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [3] = { ProjectileDensity = 0.57, ArteryDensity = 0.35, BoneDensity = 0.72, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [4] = { ProjectileDensity = 0.59, ArteryDensity = 0.35, BoneDensity = 0.72, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.51, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.52, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.54, ArteryDensity = 0.35, BoneDensity = 0.68, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [3] = { ProjectileDensity = 0.56, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [4] = { ProjectileDensity = 0.58, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 7 — LEFT HAND — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [7] = {
        plain_text_medical = "Left Hand",

        [0] = {
            [0] = { ProjectileDensity = 0.45, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.46, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.48, ArteryDensity = 0.25, BoneDensity = 0.42, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [3] = { ProjectileDensity = 0.50, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [4] = { ProjectileDensity = 0.52, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.46, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.47, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.49, ArteryDensity = 0.25, BoneDensity = 0.42, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [3] = { ProjectileDensity = 0.51, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [4] = { ProjectileDensity = 0.53, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.47, ArteryDensity = 0.25, BoneDensity = 0.42, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.48, ArteryDensity = 0.25, BoneDensity = 0.42, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.50, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [3] = { ProjectileDensity = 0.52, ArteryDensity = 0.25, BoneDensity = 0.46, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [4] = { ProjectileDensity = 0.54, ArteryDensity = 0.25, BoneDensity = 0.46, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.46, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.47, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.49, ArteryDensity = 0.25, BoneDensity = 0.42, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [3] = { ProjectileDensity = 0.51, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [4] = { ProjectileDensity = 0.53, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 8 — LEFT FINGERS — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [8] = {
        plain_text_medical = "Left Fingers",

        [0] = {
            [0] = { ProjectileDensity = 0.40, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.41, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.43, ArteryDensity = 0.20, BoneDensity = 0.32, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [3] = { ProjectileDensity = 0.45, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [4] = { ProjectileDensity = 0.47, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.41, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.42, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.44, ArteryDensity = 0.20, BoneDensity = 0.32, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [3] = { ProjectileDensity = 0.46, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [4] = { ProjectileDensity = 0.48, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.42, ArteryDensity = 0.20, BoneDensity = 0.32, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.43, ArteryDensity = 0.20, BoneDensity = 0.32, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.45, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [3] = { ProjectileDensity = 0.47, ArteryDensity = 0.20, BoneDensity = 0.36, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [4] = { ProjectileDensity = 0.49, ArteryDensity = 0.20, BoneDensity = 0.36, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.41, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.42, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.44, ArteryDensity = 0.20, BoneDensity = 0.32, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [3] = { ProjectileDensity = 0.46, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [4] = { ProjectileDensity = 0.48, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 9 — UPPER RIGHT ARM (Humerus) — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [9] = {
        plain_text_medical = "Upper Right Arm",

        [0] = {
            [0] = { ProjectileDensity = 0.55, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.56, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.58, ArteryDensity = 0.35, BoneDensity = 0.78, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [3] = { ProjectileDensity = 0.60, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [4] = { ProjectileDensity = 0.62, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.56, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.57, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.59, ArteryDensity = 0.35, BoneDensity = 0.78, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [3] = { ProjectileDensity = 0.61, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [4] = { ProjectileDensity = 0.63, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.57, ArteryDensity = 0.35, BoneDensity = 0.78, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.58, ArteryDensity = 0.35, BoneDensity = 0.78, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.60, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [3] = { ProjectileDensity = 0.62, ArteryDensity = 0.35, BoneDensity = 0.82, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [4] = { ProjectileDensity = 0.64, ArteryDensity = 0.35, BoneDensity = 0.82, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.56, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.57, ArteryDensity = 0.35, BoneDensity = 0.75, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.59, ArteryDensity = 0.35, BoneDensity = 0.78, OrganDensity = 0.10, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [3] = { ProjectileDensity = 0.61, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 },
            [4] = { ProjectileDensity = 0.63, ArteryDensity = 0.35, BoneDensity = 0.80, OrganDensity = 0.12, OrganType = 8, IsFatal = false, BoneFracture = 7 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 10 — LOWER RIGHT ARM (Radius/Ulna) — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [10] = {
        plain_text_medical = "Lower Right Arm",

        [0] = {
            [0] = { ProjectileDensity = 0.50, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.51, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.53, ArteryDensity = 0.35, BoneDensity = 0.68, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [3] = { ProjectileDensity = 0.55, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [4] = { ProjectileDensity = 0.57, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.51, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.52, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.54, ArteryDensity = 0.35, BoneDensity = 0.68, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [3] = { ProjectileDensity = 0.56, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [4] = { ProjectileDensity = 0.58, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.52, ArteryDensity = 0.35, BoneDensity = 0.68, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.53, ArteryDensity = 0.35, BoneDensity = 0.68, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.55, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [3] = { ProjectileDensity = 0.57, ArteryDensity = 0.35, BoneDensity = 0.72, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [4] = { ProjectileDensity = 0.59, ArteryDensity = 0.35, BoneDensity = 0.72, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.51, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.52, ArteryDensity = 0.35, BoneDensity = 0.65, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.54, ArteryDensity = 0.35, BoneDensity = 0.68, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [3] = { ProjectileDensity = 0.56, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 },
            [4] = { ProjectileDensity = 0.58, ArteryDensity = 0.35, BoneDensity = 0.70, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 8 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 11 — RIGHT HAND — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [11] = {
        plain_text_medical = "Right Hand",

        [0] = {
            [0] = { ProjectileDensity = 0.45, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.46, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.48, ArteryDensity = 0.25, BoneDensity = 0.42, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [3] = { ProjectileDensity = 0.50, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [4] = { ProjectileDensity = 0.52, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.46, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.47, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.49, ArteryDensity = 0.25, BoneDensity = 0.42, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [3] = { ProjectileDensity = 0.51, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [4] = { ProjectileDensity = 0.53, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.47, ArteryDensity = 0.25, BoneDensity = 0.42, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.48, ArteryDensity = 0.25, BoneDensity = 0.42, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.50, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [3] = { ProjectileDensity = 0.52, ArteryDensity = 0.25, BoneDensity = 0.46, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [4] = { ProjectileDensity = 0.54, ArteryDensity = 0.25, BoneDensity = 0.46, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.46, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.47, ArteryDensity = 0.25, BoneDensity = 0.40, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.49, ArteryDensity = 0.25, BoneDensity = 0.42, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [3] = { ProjectileDensity = 0.51, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 },
            [4] = { ProjectileDensity = 0.53, ArteryDensity = 0.25, BoneDensity = 0.44, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 9 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 12 — RIGHT FINGERS — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [12] = {
        plain_text_medical = "Right Fingers",

        [0] = {
            [0] = { ProjectileDensity = 0.40, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.41, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.43, ArteryDensity = 0.20, BoneDensity = 0.32, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [3] = { ProjectileDensity = 0.45, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [4] = { ProjectileDensity = 0.47, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.41, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.42, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.44, ArteryDensity = 0.20, BoneDensity = 0.32, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [3] = { ProjectileDensity = 0.46, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [4] = { ProjectileDensity = 0.48, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.42, ArteryDensity = 0.20, BoneDensity = 0.32, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.43, ArteryDensity = 0.20, BoneDensity = 0.32, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.45, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [3] = { ProjectileDensity = 0.47, ArteryDensity = 0.20, BoneDensity = 0.36, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [4] = { ProjectileDensity = 0.49, ArteryDensity = 0.20, BoneDensity = 0.36, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.41, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.42, ArteryDensity = 0.20, BoneDensity = 0.30, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.44, ArteryDensity = 0.20, BoneDensity = 0.32, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [3] = { ProjectileDensity = 0.46, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 },
            [4] = { ProjectileDensity = 0.48, ArteryDensity = 0.20, BoneDensity = 0.34, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 10 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 13 — UPPER LEFT LEG (Femur) — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [13] = {
        plain_text_medical = "Upper Left Leg",

        [0] = {
            [0] = { ProjectileDensity = 0.60, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.61, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.63, ArteryDensity = 0.55, BoneDensity = 0.88, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [3] = { ProjectileDensity = 0.66, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [4] = { ProjectileDensity = 0.68, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.61, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.62, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.64, ArteryDensity = 0.55, BoneDensity = 0.88, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [3] = { ProjectileDensity = 0.67, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [4] = { ProjectileDensity = 0.69, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.63, ArteryDensity = 0.55, BoneDensity = 0.88, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.64, ArteryDensity = 0.55, BoneDensity = 0.88, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.66, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [3] = { ProjectileDensity = 0.69, ArteryDensity = 0.55, BoneDensity = 0.92, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [4] = { ProjectileDensity = 0.71, ArteryDensity = 0.55, BoneDensity = 0.92, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.61, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.62, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.64, ArteryDensity = 0.55, BoneDensity = 0.88, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [3] = { ProjectileDensity = 0.67, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [4] = { ProjectileDensity = 0.69, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 14 — LOWER LEFT LEG (Tibia/Fibula) — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [14] = {
        plain_text_medical = "Lower Left Leg",

        [0] = {
            [0] = { ProjectileDensity = 0.55, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.56, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.58, ArteryDensity = 0.45, BoneDensity = 0.78, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [3] = { ProjectileDensity = 0.60, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [4] = { ProjectileDensity = 0.62, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.56, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.57, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.59, ArteryDensity = 0.45, BoneDensity = 0.78, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [3] = { ProjectileDensity = 0.61, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [4] = { ProjectileDensity = 0.63, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.57, ArteryDensity = 0.45, BoneDensity = 0.78, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.58, ArteryDensity = 0.45, BoneDensity = 0.78, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.60, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [3] = { ProjectileDensity = 0.62, ArteryDensity = 0.45, BoneDensity = 0.82, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [4] = { ProjectileDensity = 0.64, ArteryDensity = 0.45, BoneDensity = 0.82, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.56, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.57, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.59, ArteryDensity = 0.45, BoneDensity = 0.78, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [3] = { ProjectileDensity = 0.61, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [4] = { ProjectileDensity = 0.63, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 15 — LEFT FOOT & TOES — fractures at ≥2; non-fatal.
    -- /////////////////////////////////////////////////////////////////////////
    [15] = {
        plain_text_medical = "Left Foot & Toes",

        [0] = {
            [0] = { ProjectileDensity = 0.45, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.46, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.48, ArteryDensity = 0.30, BoneDensity = 0.52, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [3] = { ProjectileDensity = 0.50, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [4] = { ProjectileDensity = 0.52, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 }
        },

        [1] = {
            [0] = { ProjectileDensity = 0.46, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.47, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.49, ArteryDensity = 0.30, BoneDensity = 0.52, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [3] = { ProjectileDensity = 0.51, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [4] = { ProjectileDensity = 0.53, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 }
        },

        [2] = {
            [0] = { ProjectileDensity = 0.47, ArteryDensity = 0.30, BoneDensity = 0.52, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.48, ArteryDensity = 0.30, BoneDensity = 0.52, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.50, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [3] = { ProjectileDensity = 0.52, ArteryDensity = 0.30, BoneDensity = 0.56, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [4] = { ProjectileDensity = 0.54, ArteryDensity = 0.30, BoneDensity = 0.56, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 }
        },

        [3] = {
            [0] = { ProjectileDensity = 0.46, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.47, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.49, ArteryDensity = 0.30, BoneDensity = 0.52, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [3] = { ProjectileDensity = 0.51, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [4] = { ProjectileDensity = 0.53, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 16 — UPPER RIGHT LEG (Femur) — fractures at ≥2; non-fatal.
    -- (Mirror of 13 — Upper Left Leg)
    -- /////////////////////////////////////////////////////////////////////////
    [16] = {
        plain_text_medical = "Upper Right Leg",

        -- FRONT (0)
        [0] = {
            [0] = { ProjectileDensity = 0.60, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.61, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.63, ArteryDensity = 0.55, BoneDensity = 0.88, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [3] = { ProjectileDensity = 0.66, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [4] = { ProjectileDensity = 0.68, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 }
        },

        -- RIGHT (1)
        [1] = {
            [0] = { ProjectileDensity = 0.61, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.62, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.64, ArteryDensity = 0.55, BoneDensity = 0.88, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [3] = { ProjectileDensity = 0.67, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [4] = { ProjectileDensity = 0.69, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 }
        },

        -- BACK (2)
        [2] = {
            [0] = { ProjectileDensity = 0.63, ArteryDensity = 0.55, BoneDensity = 0.88, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.64, ArteryDensity = 0.55, BoneDensity = 0.88, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.66, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [3] = { ProjectileDensity = 0.69, ArteryDensity = 0.55, BoneDensity = 0.92, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [4] = { ProjectileDensity = 0.71, ArteryDensity = 0.55, BoneDensity = 0.92, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 }
        },

        -- LEFT (3)
        [3] = {
            [0] = { ProjectileDensity = 0.61, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.62, ArteryDensity = 0.55, BoneDensity = 0.85, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.64, ArteryDensity = 0.55, BoneDensity = 0.88, OrganDensity = 0.05, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [3] = { ProjectileDensity = 0.67, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 },
            [4] = { ProjectileDensity = 0.69, ArteryDensity = 0.55, BoneDensity = 0.90, OrganDensity = 0.07, OrganType = 8, IsFatal = false, BoneFracture = 11 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 17 — LOWER RIGHT LEG (Tibia/Fibula) — fractures at ≥2; non-fatal.
    -- (Mirror of 14 — Lower Left Leg)
    -- /////////////////////////////////////////////////////////////////////////
    [17] = {
        plain_text_medical = "Lower Right Leg",

        -- FRONT (0)
        [0] = {
            [0] = { ProjectileDensity = 0.55, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.56, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.58, ArteryDensity = 0.45, BoneDensity = 0.78, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [3] = { ProjectileDensity = 0.60, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [4] = { ProjectileDensity = 0.62, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 }
        },

        -- RIGHT (1)
        [1] = {
            [0] = { ProjectileDensity = 0.56, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.57, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.59, ArteryDensity = 0.45, BoneDensity = 0.78, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [3] = { ProjectileDensity = 0.61, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [4] = { ProjectileDensity = 0.63, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 }
        },

        -- BACK (2)
        [2] = {
            [0] = { ProjectileDensity = 0.57, ArteryDensity = 0.45, BoneDensity = 0.78, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.58, ArteryDensity = 0.45, BoneDensity = 0.78, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.60, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [3] = { ProjectileDensity = 0.62, ArteryDensity = 0.45, BoneDensity = 0.82, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [4] = { ProjectileDensity = 0.64, ArteryDensity = 0.45, BoneDensity = 0.82, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 }
        },

        -- LEFT (3)
        [3] = {
            [0] = { ProjectileDensity = 0.56, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.57, ArteryDensity = 0.45, BoneDensity = 0.75, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.59, ArteryDensity = 0.45, BoneDensity = 0.78, OrganDensity = 0.02, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [3] = { ProjectileDensity = 0.61, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 },
            [4] = { ProjectileDensity = 0.63, ArteryDensity = 0.45, BoneDensity = 0.80, OrganDensity = 0.03, OrganType = 8, IsFatal = false, BoneFracture = 12 }
        }
    },

    -- /////////////////////////////////////////////////////////////////////////
    -- 18 — RIGHT FOOT & TOES — fractures at ≥2; non-fatal.
    -- (Mirror of 15 — Left Foot & Toes)
    -- /////////////////////////////////////////////////////////////////////////
    [18] = {
        plain_text_medical = "Right Foot & Toes",

        -- FRONT (0)
        [0] = {
            [0] = { ProjectileDensity = 0.45, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.46, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.48, ArteryDensity = 0.30, BoneDensity = 0.52, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [3] = { ProjectileDensity = 0.50, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [4] = { ProjectileDensity = 0.52, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 }
        },

        -- RIGHT (1)
        [1] = {
            [0] = { ProjectileDensity = 0.46, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.47, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.49, ArteryDensity = 0.30, BoneDensity = 0.52, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [3] = { ProjectileDensity = 0.51, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [4] = { ProjectileDensity = 0.53, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 }
        },

        -- BACK (2)
        [2] = {
            [0] = { ProjectileDensity = 0.47, ArteryDensity = 0.30, BoneDensity = 0.52, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.48, ArteryDensity = 0.30, BoneDensity = 0.52, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.50, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [3] = { ProjectileDensity = 0.52, ArteryDensity = 0.30, BoneDensity = 0.56, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [4] = { ProjectileDensity = 0.54, ArteryDensity = 0.30, BoneDensity = 0.56, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 }
        },

        -- LEFT (3)
        [3] = {
            [0] = { ProjectileDensity = 0.46, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [1] = { ProjectileDensity = 0.47, ArteryDensity = 0.30, BoneDensity = 0.50, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 0 },
            [2] = { ProjectileDensity = 0.49, ArteryDensity = 0.30, BoneDensity = 0.52, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [3] = { ProjectileDensity = 0.51, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 },
            [4] = { ProjectileDensity = 0.53, ArteryDensity = 0.30, BoneDensity = 0.54, OrganDensity = 0.00, OrganType = 0, IsFatal = false, BoneFracture = 13 }
        }
    },
}
