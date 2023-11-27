EFTCFG_TBI = {
    UNIVERSAL_OFF = false,

    RequiresHeadHit = true,
    StageDelay = {
        [1] = 1000,
        [2] = 10000,
        [3] = 10000
    },
    StageShake = {
        [1] = 0.01,
        [2] = 0.1,
        [3] = 1.0
    },
    StageSettings = {
        [1] = {
            CanBlackOut = false,
            CanFall = false,
            SetInjuredWalkstyle = false,
        },
        [2] = {
            CanBlackOut = false,
            CanFall = 6000,
            SetInjuredWalkstyle = false,
        },
        [3] = {
            CanBlackOut = 9000,
            CanFall = 3000,
            SetInjuredWalkstyle = true,
        },
        [4] = {
            CanBlackOut = 4500,
            CanFall = 1500,
            SetInjuredWalkstyle = true,
        }
    }
}
