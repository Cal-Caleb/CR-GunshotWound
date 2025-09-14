Bones = {
    -- =========================
    -- Root / Pelvis / Spine
    -- =========================
    [0]     = { BoneGroup = BoneGroups.Pelvis_Lumbar, Laterality = "M" }, -- SKEL_ROOT
    [11816] = { BoneGroup = BoneGroups.Pelvis_Lumbar, Laterality = "M" }, -- SKEL_Pelvis
    [57597] = { BoneGroup = BoneGroups.Pelvis_Lumbar, Laterality = "M" }, -- SKEL_Spine_Root
    [23553] = { BoneGroup = BoneGroups.Abdomen, Laterality = "M" },       -- SKEL_Spine0
    [24816] = { BoneGroup = BoneGroups.LowerThorax, Laterality = "M" },   -- SKEL_Spine1
    [24817] = { BoneGroup = BoneGroups.UpperThorax, Laterality = "M" },   -- SKEL_Spine2
    [24818] = { BoneGroup = BoneGroups.UpperThorax, Laterality = "M" },   -- SKEL_Spine3

    -- =========================
    -- Neck / Head
    -- =========================
    [39317] = { BoneGroup = BoneGroups.Neck, Laterality = "M" }, -- SKEL_Neck_1
    [35731] = { BoneGroup = BoneGroups.Neck, Laterality = "M" }, -- RB_Neck_1 (aux neck)
    [31086] = { BoneGroup = BoneGroups.Head, Laterality = "M" }, -- SKEL_Head
    [12844] = { BoneGroup = BoneGroups.Head, Laterality = "M" }, -- IK_Head
    [65068] = { BoneGroup = BoneGroups.Head, Laterality = "M" }, -- FACIAL_facialRoot
    [37193] = { BoneGroup = BoneGroups.Head, Laterality = "M" }, -- FB_Brow_Centre_000
    [20178] = { BoneGroup = BoneGroups.Head, Laterality = "M" }, -- FB_UpperLipRoot_000
    [61839] = { BoneGroup = BoneGroups.Head, Laterality = "M" }, -- FB_UpperLip_000
    [46240] = { BoneGroup = BoneGroups.Head, Laterality = "M" }, -- FB_Jaw_000
    [17188] = { BoneGroup = BoneGroups.Head, Laterality = "M" }, -- FB_LowerLipRoot_000
    [20623] = { BoneGroup = BoneGroups.Head, Laterality = "M" }, -- FB_LowerLip_000
    [47495] = { BoneGroup = BoneGroups.Head, Laterality = "M" }, -- FB_Tongue_000

    -- Left facial
    [58331] = { BoneGroup = BoneGroups.Head, Laterality = "L" }, -- FB_L_Brow_Out_000
    [45750] = { BoneGroup = BoneGroups.Head, Laterality = "L" }, -- FB_L_Lid_Upper_000
    [25260] = { BoneGroup = BoneGroups.Head, Laterality = "L" }, -- FB_L_Eye_000
    [21550] = { BoneGroup = BoneGroups.Head, Laterality = "L" }, -- FB_L_CheekBone_000
    [29868] = { BoneGroup = BoneGroups.Head, Laterality = "L" }, -- FB_L_Lip_Corner_000
    [20279] = { BoneGroup = BoneGroups.Head, Laterality = "L" }, -- FB_L_Lip_Top_000
    [47419] = { BoneGroup = BoneGroups.Head, Laterality = "L" }, -- FB_L_Lip_Bot_000

    -- Right facial
    [1356]  = { BoneGroup = BoneGroups.Head, Laterality = "R" }, -- FB_R_Brow_Out_000
    [43536] = { BoneGroup = BoneGroups.Head, Laterality = "R" }, -- FB_R_Lid_Upper_000
    [27474] = { BoneGroup = BoneGroups.Head, Laterality = "R" }, -- FB_R_Eye_000
    [19336] = { BoneGroup = BoneGroups.Head, Laterality = "R" }, -- FB_R_CheekBone_000
    [11174] = { BoneGroup = BoneGroups.Head, Laterality = "R" }, -- FB_R_Lip_Corner_000
    [17719] = { BoneGroup = BoneGroups.Head, Laterality = "R" }, -- FB_R_Lip_Top_000
    [49979] = { BoneGroup = BoneGroups.Head, Laterality = "R" }, -- FB_R_Lip_Bot_000

    -- =========================
    -- Left Arm (Shoulder → Hand)
    -- =========================
    [64729] = { BoneGroup = BoneGroups.Shoulder_Clavicle, Laterality = "L" }, -- SKEL_L_Clavicle
    [45509] = { BoneGroup = BoneGroups.UpperArm, Laterality = "L" },          -- SKEL_L_UpperArm
    [61163] = { BoneGroup = BoneGroups.Forearm, Laterality = "L" },           -- SKEL_L_Forearm
    [18905] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" },        -- SKEL_L_Hand
    [60309] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" },        -- PH_L_Hand
    [36029] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" },        -- IK_L_Hand
    [61007] = { BoneGroup = BoneGroups.Forearm, Laterality = "L" },           -- RB_L_ForeArmRoll
    [5232]  = { BoneGroup = BoneGroups.UpperArm, Laterality = "L" },          -- RB_L_ArmRoll
    [22711] = { BoneGroup = BoneGroups.Forearm, Laterality = "L" },           -- MH_L_Elbow

    -- Left Fingers (all → Wrist_Hand)
    [26610] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger00
    [4089]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger01
    [4090]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger02
    [26611] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger10
    [4169]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger11
    [4170]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger12
    [26612] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger20
    [4185]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger21
    [4186]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger22
    [26613] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger30
    [4137]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger31
    [4138]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger32
    [26614] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger40
    [4153]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger41
    [4154]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "L" }, -- SKEL_L_Finger42

    -- =========================
    -- Right Arm (Shoulder → Hand)
    -- =========================
    [10706] = { BoneGroup = BoneGroups.Shoulder_Clavicle, Laterality = "R" }, -- SKEL_R_Clavicle
    [40269] = { BoneGroup = BoneGroups.UpperArm, Laterality = "R" },          -- SKEL_R_UpperArm
    [28252] = { BoneGroup = BoneGroups.Forearm, Laterality = "R" },           -- SKEL_R_Forearm
    [57005] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" },        -- SKEL_R_Hand
    [28422] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" },        -- PH_R_Hand
    [6286]  = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" },        -- IK_R_Hand
    [43810] = { BoneGroup = BoneGroups.Forearm, Laterality = "R" },           -- RB_R_ForeArmRoll
    [37119] = { BoneGroup = BoneGroups.UpperArm, Laterality = "R" },          -- RB_R_ArmRoll
    [2992]  = { BoneGroup = BoneGroups.Forearm, Laterality = "R" },           -- MH_R_Elbow

    -- Right Fingers (all → Wrist_Hand)
    [58866] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger00
    [64016] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger01
    [64017] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger02
    [58867] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger10
    [64096] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger11
    [64097] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger12
    [58868] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger20
    [64112] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger21
    [64113] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger22
    [58869] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger30
    [64064] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger31
    [64065] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger32
    [58870] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger40
    [64080] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger41
    [64081] = { BoneGroup = BoneGroups.Wrist_Hand, Laterality = "R" }, -- SKEL_R_Finger42

    -- =========================
    -- Left Leg (Thigh → Foot)
    -- =========================
    [58271] = { BoneGroup = BoneGroups.UpperLeg, Laterality = "L" },   -- SKEL_L_Thigh
    [46078] = { BoneGroup = BoneGroups.Knee, Laterality = "L" },       -- MH_L_Knee
    [63931] = { BoneGroup = BoneGroups.LowerLeg, Laterality = "L" },   -- SKEL_L_Calf
    [14201] = { BoneGroup = BoneGroups.Ankle_Foot, Laterality = "L" }, -- SKEL_L_Foot
    [2108]  = { BoneGroup = BoneGroups.Ankle_Foot, Laterality = "L" }, -- SKEL_L_Toe0
    [65245] = { BoneGroup = BoneGroups.Ankle_Foot, Laterality = "L" }, -- IK_L_Foot
    [57717] = { BoneGroup = BoneGroups.Ankle_Foot, Laterality = "L" }, -- PH_L_Foot
    [23639] = { BoneGroup = BoneGroups.UpperLeg, Laterality = "L" },   -- RB_L_ThighRoll

    -- =========================
    -- Right Leg (Thigh → Foot)
    -- =========================
    [51826] = { BoneGroup = BoneGroups.UpperLeg, Laterality = "R" },   -- SKEL_R_Thigh
    [16335] = { BoneGroup = BoneGroups.Knee, Laterality = "R" },       -- MH_R_Knee
    [36864] = { BoneGroup = BoneGroups.LowerLeg, Laterality = "R" },   -- SKEL_R_Calf
    [52301] = { BoneGroup = BoneGroups.Ankle_Foot, Laterality = "R" }, -- SKEL_R_Foot
    [20781] = { BoneGroup = BoneGroups.Ankle_Foot, Laterality = "R" }, -- SKEL_R_Toe0
    [35502] = { BoneGroup = BoneGroups.Ankle_Foot, Laterality = "R" }, -- IK_R_Foot
    [24806] = { BoneGroup = BoneGroups.Ankle_Foot, Laterality = "R" }, -- PH_R_Foot
    [6442]  = { BoneGroup = BoneGroups.UpperLeg, Laterality = "R" },   -- RB_R_ThighRoll

    -- =========================
    -- Misc / IK root / Unknown placeholders
    -- =========================
    [56604] = { BoneGroup = BoneGroups.LowerThorax, Laterality = "M" },   -- IK_Root (kept near lower/upper torso center)
    [17916] = { BoneGroup = BoneGroups.Pelvis_Lumbar, Laterality = "M" }, -- UNK ANIMAL BONE (mapped to pelvic region as safe default)
    [842]   = { BoneGroup = BoneGroups.Pelvis_Lumbar, Laterality = "M" }, -- UNK ANIMAL BONE (same rationale)
}