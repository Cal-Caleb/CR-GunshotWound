EFTCFG_BLEEDOUT = {
    UNIVERSAL_OFF = false,

    DefaultBloodLevels = 6700.0,
    DarkenAsBloodLevelsFall = true,

    BloodLossEffects = {
        [1] = 0.8,  -- What Percentage of Blood does a Entity have to loose for Minimal Woozy Effects. 0.0 is 100%, 1.0 is 0%
        [2] = 0.6,  -- What Percentage of Blood does a Entity have to loose for Moderate Woozy/Slight Darken Effects. 0.0 is 100%, 1.0 is 0%
        [3] = 0.5,  -- What Percentage of Blood does a Entity have to loose for Moderate Woozy/Heavy Darken Effects. 0.0 is 100%, 1.0 is 0%
        [4] = 0.4,  -- What Percentage of Blood does a Entity have to loose for Blackout Effects. 0.0 is 100%, 1.0 is 0%
        [5] = 0.33, -- What Percentage of Blood does a Entity have to loose to die. 0.0 is 100%, 1.0 is 0%
    },

    BloodLossEffectsSettings = {
        [1] = {
            WalkstyleAnimation   = 'move_m@injured', -- Walkstyle Animation for Blood Loss Effect Severity 1. (Lowest)
            ScreenShakeIntensity = 0.1,              -- Screenshake Intensity for Blood Loss Effect Severity 1.
            ShouldRagdoll        = true,             -- Ragdoll Toggle for this Severity.
            RagdollOdds          = 6000,             -- 1 in X Ragdoll Odds.
            RagdollTiming        = { 0, 500 },       -- Min & Max Values for Ragdoll Time, in miliseconds.
            --ShouldDarkenScreen      = true                      -- If the screen should begin darkening with blood loss at this level. << NOTE: At Level 1, this will not take place.
        },
        [2] = {
            WalkstyleAnimation   = 'move_m@injured', -- Walkstyle Animation for Blood Loss Effect Severity 2. (Lowest)
            ScreenShakeIntensity = 0.3,              -- Screenshake Intensity for Blood Loss Effect Severity 2.
            ShouldRagdoll        = true,             -- Ragdoll Toggle for this Severity.
            RagdollOdds          = 5000,             -- 1 in X Ragdoll Odds.
            RagdollTiming        = { 0, 500 },       -- Min & Max Values for Ragdoll Time, in miliseconds.
            --ShouldDarkenScreen      = true                      -- If the screen should begin darkening with blood loss at this level.
        },
        [3] = {
            WalkstyleAnimation   = 'move_m@injured', -- Walkstyle Animation for Blood Loss Effect Severity 3. (Lowest)
            ScreenShakeIntensity = 0.6,              -- Screenshake Intensity for Blood Loss Effect Severity 3.
            ShouldRagdoll        = true,             -- Ragdoll Toggle for this Severity.
            RagdollOdds          = 4000,             -- 1 in X Ragdoll Odds.
            RagdollTiming        = { 0, 500 },       -- Min & Max Values for Ragdoll Time, in miliseconds.
            --ShouldDarkenScreen      = true                      -- If the screen should begin darkening with blood loss at this level.
        },
        [4] = {
            WalkstyleAnimation   = 'move_m@injured', -- Walkstyle Animation for Blood Loss Effect Severity 4. (Lowest)
            ScreenShakeIntensity = 0.9,              -- Screenshake Intensity for Blood Loss Effect Severity 4.
            ShouldRagdoll        = true,             -- Ragdoll Toggle for this Severity.
            RagdollOdds          = 2500,             -- 1 in X Ragdoll Odds.
            RagdollTiming        = { 0, 500 },       -- Min & Max Values for Ragdoll Time, in miliseconds.
            --ShouldDarkenScreen      = true                      -- If the screen should begin darkening with blood loss at this level.
        },
        [5] = {
            WalkstyleAnimation   = 'move_m@injured', -- Walkstyle Animation for Blood Loss Effect Severity 5. (Lowest)
            ScreenShakeIntensity = 1.0,              -- Screenshake Intensity for Blood Loss Effect Severity 5.
            ShouldRagdoll        = false,            -- Ragdoll Toggle for this Severity.
            RagdollOdds          = 1000,             -- 1 in X Ragdoll Odds.
            RagdollTiming        = { 0, 500 },       -- Min & Max Values for Ragdoll Time, in miliseconds.
            --ShouldDarkenScreen      = true                      -- If the screen should begin darkening with blood loss at this level.
        }
    },

    EntityFrequency = 5, -- Delay between Bleedout Effect Entities. Lower means more Accurate, but more client cpu usage.
    WoundFrequency = 5,  -- Delay between Bleedout Effect Wounds. Lower means more Accurate, but more client cpu usage.

    ParticleFx = {
        Dict = "core",           -- Particle Fx Dictionary for Bleeding Fx
        Ptfx = "ped_blood_drips" -- Particle Fx Name for Bleeding Fx
    }
}
