---@diagnostic disable: err-nonstandard-symbol

Armors = {
    Drawables = {
        [9] = { -- GetPedDrawableVariation
            Male = {
                [1] = ArmorGroups[1]-- vMenu Num
            },
            Female = {
                [1] = ArmorGroups[1]-- vMenu Num
            }
        }
    },
    Props = {
        [0] = { -- GetPedPropIndex
            Male = {
                [1] = ArmorGroups[0]-- vMenu Num
            },
            Female = {
                [1] = ArmorGroups[0]-- vMenu Num
            }
        }
    },
    Peds = {
        [`s_m_y_cop_01`] = ArmorGroups[1]
    }
}