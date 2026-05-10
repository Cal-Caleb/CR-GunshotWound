--[[
    By Default, the bone groups are as follows;
    0 for Head
    1 for Neck
    2 for Upper Chest
    3 for Lower Chest
    4 for Upper Arms
    5 for Lower Arms
    6 for Hands
    7 for Upper Legs
    8 for Lower Legs
    9 for Unknown

    you may change these, or add new ones.
]]

Bones = {
    [0] = { -- "SKEL_ROOT"
        BoneGroup = 3
    },
    [11816] = { -- "SKEL_Pelvis"
        BoneGroup = 3
    },
    [58271] = { -- "SKEL_L_Thigh"
        BoneGroup = 7
    },
    [63931] = { -- "SKEL_L_Calf"
        BoneGroup = 8
    },
    [14201] = { -- "SKEL_L_Foot"
        BoneGroup = 8
    },
    [2108] = { -- "SKEL_L_Toe0"
        BoneGroup = 8
    },
    [65245] = { -- "IK_L_Foot"
        BoneGroup = 8
    },
    [57717] = { -- "PH_L_Foot"
        BoneGroup = 8
    },
    [46078] = { -- "MH_L_Knee"
        BoneGroup = 7
    },
    [51826] = { -- "SKEL_R_Thigh"
        BoneGroup = 7
    },
    [36864] = { -- "SKEL_R_Calf"
        BoneGroup = 8
    },
    [52301] = { -- "SKEL_R_Foot"
        BoneGroup = 8
    },
    [20781] = { -- "SKEL_R_Toe0"
        BoneGroup = 8
    },
    [35502] = { -- "IK_R_Foot"
        BoneGroup = 8
    },
    [24806] = { -- "PH_R_Foot"
        BoneGroup = 8
    },
    [16335] = { -- "MH_R_Knee"
        BoneGroup = 8
    },
    [23639] = { -- "RB_L_ThighRoll"
        BoneGroup = 7
    },
    [6442] = { -- "RB_R_ThighRoll"
        BoneGroup = 7
    },
    [57597] = { -- "SKEL_Spine_Root"
        BoneGroup = 3
    },
    [23553] = { -- "SKEL_Spine0"
        BoneGroup = 3
    },
    [24816] = { -- "SKEL_Spine1"
        BoneGroup = 2
    },
    [24817] = { -- "SKEL_Spine2"
        BoneGroup = 2
    },
    [24818] = { -- "SKEL_Spine3"
        BoneGroup = 2
    },
    [64729] = { -- "SKEL_L_Clavicle"
        BoneGroup = 4
    },
    [45509] = { -- "SKEL_L_UpperArm"
        BoneGroup = 4
    },
    [61163] = { -- "SKEL_L_Forearm"
        BoneGroup = 5
    },
    [18905] = { -- "SKEL_L_Hand"
        BoneGroup = 6
    },
    [26610] = { -- "SKEL_L_Finger00"
        BoneGroup = 6
    },
    [4089] = { -- "SKEL_L_Finger01"
        BoneGroup = 6
    },
    [4090] = { -- "SKEL_L_Finger02"
        BoneGroup = 6
    },
    [26611] = { -- "SKEL_L_Finger10"
        BoneGroup = 6
    },
    [4169] = { -- "SKEL_L_Finger11"
        BoneGroup = 6
    },
    [4170] = { -- "SKEL_L_Finger12"
        BoneGroup = 6
    },
    [26612] = { -- "SKEL_L_Finger20"
        BoneGroup = 6
    },
    [4185] = { -- "SKEL_L_Finger21"
        BoneGroup = 6
    },
    [4186] = { -- "SKEL_L_Finger22"
        BoneGroup = 6
    },
    [26613] = { -- "SKEL_L_Finger30"
        BoneGroup = 6
    },
    [4137] = { -- "SKEL_L_Finger31"
        BoneGroup = 6
    },
    [4138] = { -- "SKEL_L_Finger32"
        BoneGroup = 6
    },
    [26614] = { -- "SKEL_L_Finger40"
        BoneGroup = 6
    },
    [4153] = { -- "SKEL_L_Finger41"
        BoneGroup = 6
    },
    [4154] = { -- "SKEL_L_Finger42"
        BoneGroup = 6
    },
    [60309] = { -- "PH_L_Hand"
        BoneGroup = 6
    },
    [36029] = { -- "IK_L_Hand"
        BoneGroup = 6
    },
    [61007] = { -- "RB_L_ForeArmRoll"
        BoneGroup = 5
    },
    [5232] = { -- "RB_L_ArmRoll"
        BoneGroup = 4
    },
    [22711] = { -- "MH_L_Elbow"
        BoneGroup = 5
    },
    [10706] = { -- "SKEL_R_Clavicle"
        BoneGroup = 4
    },
    [40269] = { -- "SKEL_R_UpperArm"
        BoneGroup = 4
    },
    [28252] = { -- "SKEL_R_Forearm"
        BoneGroup = 5
    },
    [57005] = { -- "SKEL_R_Hand"
        BoneGroup = 6
    },
    [58866] = { -- "SKEL_R_Finger00"
        BoneGroup = 6
    },
    [64016] = { -- "SKEL_R_Finger01"
        BoneGroup = 6
    },
    [64017] = { -- "SKEL_R_Finger02"
        BoneGroup = 6
    },
    [58867] = { -- "SKEL_R_Finger10"
        BoneGroup = 6
    },
    [64096] = { -- "SKEL_R_Finger11"
        BoneGroup = 6
    },
    [64097] = { -- "SKEL_R_Finger12"
        BoneGroup = 6
    },
    [58868] = { -- "SKEL_R_Finger20"
        BoneGroup = 6
    },
    [64112] = { -- "SKEL_R_Finger21"
        BoneGroup = 6
    },
    [64113] = { -- "SKEL_R_Finger22"
        BoneGroup = 6
    },
    [58869] = { -- "SKEL_R_Finger30"
        BoneGroup = 6
    },
    [64064] = { -- "SKEL_R_Finger31"
        BoneGroup = 6
    },
    [64065] = { -- "SKEL_R_Finger32"
        BoneGroup = 6
    },
    [58870] = { -- "SKEL_R_Finger40"
        BoneGroup = 6
    },
    [64080] = { -- "SKEL_R_Finger41"
        BoneGroup = 6
    },
    [64081] = { -- "SKEL_R_Finger42"
        BoneGroup = 6
    },
    [28422] = { -- "PH_R_Hand"
        BoneGroup = 6
    },
    [6286] = { -- "IK_R_Hand"
        BoneGroup = 6
    },
    [43810] = { -- "RB_R_ForeArmRoll"
        BoneGroup = 6
    },
    [37119] = { -- "RB_R_ArmRoll"
        BoneGroup = 4
    },
    [2992] = { -- "MH_R_Elbow"
        BoneGroup = 5
    },
    [39317] = { -- "SKEL_Neck_1"
        BoneGroup = 1
    },
    [31086] = { -- "SKEL_Head"
        BoneGroup = 0
    },
    [12844] = { -- "IK_Head"
        BoneGroup = 0
    },
    [65068] = { -- "FACIAL_facialRoot"
        BoneGroup = 0
    },
    [58331] = { -- "FB_L_Brow_Out_000"
        BoneGroup = 0
    },
    [45750] = { -- "FB_L_Lid_Upper_000"
        BoneGroup = 0
    },
    [25260] = { -- "FB_L_Eye_000"
        BoneGroup = 0
    },
    [21550] = { -- "FB_L_CheekBone_000"
        BoneGroup = 0
    },
    [29868] = { -- "FB_L_Lip_Corner_000"
        BoneGroup = 0
    },
    [43536] = { -- "FB_R_Lid_Upper_000"
        BoneGroup = 0
    },
    [27474] = { -- "FB_R_Eye_000"
        BoneGroup = 0
    },
    [19336] = { -- "FB_R_CheekBone_000"
        BoneGroup = 0
    },
    [1356] = { -- "FB_R_Brow_Out_000"
        BoneGroup = 0
    },
    [11174] = { -- "FB_R_Lip_Corner_000"
        BoneGroup = 0
    },
    [37193] = { -- "FB_Brow_Centre_000"
        BoneGroup = 0
    },
    [20178] = { -- "FB_UpperLipRoot_000"
        BoneGroup = 0
    },
    [61839] = { -- "FB_UpperLip_000"
        BoneGroup = 0
    },
    [20279] = { -- "FB_L_Lip_Top_000"
        BoneGroup = 0
    },
    [17719] = { -- "FB_R_Lip_Top_000"
        BoneGroup = 0
    },
    [46240] = { -- "FB_Jaw_000"
        BoneGroup = 0
    },
    [17188] = { -- "FB_LowerLipRoot_000"
        BoneGroup = 0
    },
    [20623] = { -- "FB_LowerLip_000"
        BoneGroup = 0
    },
    [47419] = { -- "FB_L_Lip_Bot_000"
        BoneGroup = 0
    },
    [49979] = { -- "FB_R_Lip_Bot_000"
        BoneGroup = 0
    },
    [47495] = { -- "FB_Tongue_000"
        BoneGroup = 0
    },
    [35731] = { -- "RB_Neck_1"
        BoneGroup = 1
    },
    [56604] = { -- "IK_Root"
        BoneGroup = 2
    },
    [17916] = { -- "UNK ANIMAL BONE"
        BoneGroup = 3
    },
    [842] = { -- "UNK ANIMAL BONE"
        BoneGroup = 3
    }
}