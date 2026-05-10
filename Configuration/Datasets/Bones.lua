--[[
    Bone Groups:
    0 = Head (Skull/Brain area)
    1 = Face (Eyes, Jaw, Cheeks, Mouth, etc.)
    2 = Neck
    3 = Upper Chest (Upper spine, clavicles)
    4 = Lower Chest / Abdomen (Pelvis, lower spine root)
    5 = Upper Left Arm
    6 = Lower Left Arm
    7 = Left Hand
    8 = Left Fingers
    9 = Upper Right Arm
    10 = Lower Right Arm
    11 = Right Hand
    12 = Right Fingers
    13 = Upper Left Leg (Thigh)
    14 = Lower Left Leg (Calf)
    15 = Left Foot & Toes
    16 = Upper Right Leg (Thigh)
    17 = Lower Right Leg (Calf)
    18 = Right Foot & Toes
]]

Bones = {
    -- ROOT / Pelvis
    [0] = { BoneGroup = 4 },     -- SKEL_ROOT
    [11816] = { BoneGroup = 4 }, -- SKEL_Pelvis

    -- Legs (Left)
    [58271] = { BoneGroup = 13 }, -- SKEL_L_Thigh
    [63931] = { BoneGroup = 14 }, -- SKEL_L_Calf
    [14201] = { BoneGroup = 15 }, -- SKEL_L_Foot
    [2108] = { BoneGroup = 15 },  -- SKEL_L_Toe0
    [65245] = { BoneGroup = 15 }, -- IK_L_Foot
    [57717] = { BoneGroup = 15 }, -- PH_L_Foot
    [46078] = { BoneGroup = 13 }, -- MH_L_Knee

    -- Legs (Right)
    [51826] = { BoneGroup = 16 }, -- SKEL_R_Thigh
    [36864] = { BoneGroup = 17 }, -- SKEL_R_Calf
    [52301] = { BoneGroup = 18 }, -- SKEL_R_Foot
    [20781] = { BoneGroup = 18 }, -- SKEL_R_Toe0
    [35502] = { BoneGroup = 18 }, -- IK_R_Foot
    [24806] = { BoneGroup = 18 }, -- PH_R_Foot
    [16335] = { BoneGroup = 17 }, -- MH_R_Knee

    -- Spine / Chest
    [57597] = { BoneGroup = 4 }, -- SKEL_Spine_Root
    [23553] = { BoneGroup = 4 }, -- SKEL_Spine0
    [24816] = { BoneGroup = 3 }, -- SKEL_Spine1 (Upper Chest)
    [24817] = { BoneGroup = 3 }, -- SKEL_Spine2 (Upper Chest)
    [24818] = { BoneGroup = 3 }, -- SKEL_Spine3 (Upper Chest)

    -- Arms (Left)
    [64729] = { BoneGroup = 3 }, -- SKEL_L_Clavicle
    [45509] = { BoneGroup = 5 }, -- SKEL_L_UpperArm
    [61163] = { BoneGroup = 6 }, -- SKEL_L_Forearm
    [18905] = { BoneGroup = 7 }, -- SKEL_L_Hand
    -- Fingers (Left)
    [26610] = { BoneGroup = 8 },
    [4089] = { BoneGroup = 8 },
    [4090] = { BoneGroup = 8 },
    [26611] = { BoneGroup = 8 },
    [4169] = { BoneGroup = 8 },
    [4170] = { BoneGroup = 8 },
    [26612] = { BoneGroup = 8 },
    [4185] = { BoneGroup = 8 },
    [4186] = { BoneGroup = 8 },
    [26613] = { BoneGroup = 8 },
    [4137] = { BoneGroup = 8 },
    [4138] = { BoneGroup = 8 },
    [26614] = { BoneGroup = 8 },
    [4153] = { BoneGroup = 8 },
    [4154] = { BoneGroup = 8 },

    -- Arms (Right)
    [10706] = { BoneGroup = 3 },  -- SKEL_R_Clavicle
    [40269] = { BoneGroup = 9 },  -- SKEL_R_UpperArm
    [28252] = { BoneGroup = 10 }, -- SKEL_R_Forearm
    [57005] = { BoneGroup = 11 }, -- SKEL_R_Hand
    -- Fingers (Right)
    [58866] = { BoneGroup = 12 },
    [64016] = { BoneGroup = 12 },
    [64017] = { BoneGroup = 12 },
    [58867] = { BoneGroup = 12 },
    [64096] = { BoneGroup = 12 },
    [64097] = { BoneGroup = 12 },
    [58868] = { BoneGroup = 12 },
    [64112] = { BoneGroup = 12 },
    [64113] = { BoneGroup = 12 },
    [58869] = { BoneGroup = 12 },
    [64064] = { BoneGroup = 12 },
    [64065] = { BoneGroup = 12 },
    [58870] = { BoneGroup = 12 },
    [64080] = { BoneGroup = 12 },
    [64081] = { BoneGroup = 12 },

    -- Neck & Head
    [39317] = { BoneGroup = 2 }, -- SKEL_Neck_1
    [31086] = { BoneGroup = 0 }, -- SKEL_Head (Skull/Brain)
    [12844] = { BoneGroup = 0 }, -- IK_Head

    -- Face (all facial detail bones)
    [65068] = { BoneGroup = 1 },
    [58331] = { BoneGroup = 1 },
    [45750] = { BoneGroup = 1 },
    [25260] = { BoneGroup = 1 },
    [21550] = { BoneGroup = 1 },
    [29868] = { BoneGroup = 1 },
    [43536] = { BoneGroup = 1 },
    [27474] = { BoneGroup = 1 },
    [19336] = { BoneGroup = 1 },
    [1356] = { BoneGroup = 1 },
    [11174] = { BoneGroup = 1 },
    [37193] = { BoneGroup = 1 },
    [20178] = { BoneGroup = 1 },
    [61839] = { BoneGroup = 1 },
    [20279] = { BoneGroup = 1 },
    [17719] = { BoneGroup = 1 },
    [46240] = { BoneGroup = 1 },
    [17188] = { BoneGroup = 1 },
    [20623] = { BoneGroup = 1 },
    [47419] = { BoneGroup = 1 },
    [49979] = { BoneGroup = 1 },
    [47495] = { BoneGroup = 1 },

    -- Misc/Unknowns
    [17916] = { BoneGroup = 4 }, -- Unknown Animal Bone
    [842]   = { BoneGroup = 4 }  -- Unknown Animal Bone
}
