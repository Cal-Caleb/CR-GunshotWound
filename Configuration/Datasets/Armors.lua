---@diagnostic disable: err-nonstandard-symbol

Armors = {
    Drawables = {
        [8] = {
            Male = {
                [97] = ArmorGroups[4]
            },
            Female = {
                [1] = ArmorGroups[1]
            }
        },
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
                [1] = ArmorGroups[0],-- vMenu Num
                [150] = ArmorGroups[5]
            },
            Female = {
                [1] = ArmorGroups[0]-- vMenu Num
            }
        }
    },
    Peds = {
        [`s_m_y_cop_01`] = ArmorGroups[2],
        [`s_m_y_sheriff_01`] = ArmorGroups[2],
        [`s_m_y_swat_01`] = ArmorGroups[3],
        [`s_m_y_marine_03`] = ArmorGroups[1]
    }
}