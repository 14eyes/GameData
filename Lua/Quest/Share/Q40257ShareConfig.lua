main_id = 40257
local tbl = {}
local n = 4025702
local v = 4025704
local n2 = 4025705
local n3 = 4025706
local n4 = 4025707
local n5 = 4025708
local n6 = 4025709
local n7 = 4025710
local n8 = 4025711
local n9 = 4025712
local n10 = 4025721
local n11 = 4025722
local n12 = 4025723
local n13 = 4025713
local n14 = 4025729
local n15 = 4025714
local n16 = 4025715
local n17 = 4025732
local n18 = 4025716
local n19 = 4025717
local n20 = 4025718
local n21 = 4025719
local n22 = 4025720
local n23 = 4025725
local n24 = 4025724
local n25 = 4025726
local n26 = 4025728
local n27 = 4025727
local n28 = 4025703
local n29 = 4025731
local n30 = 4025730
tbl[1] = 4025701
tbl[2] = n
tbl[3] = v
tbl[4] = n2
tbl[5] = n3
tbl[6] = n4
tbl[7] = n5
tbl[8] = n6
tbl[9] = n7
tbl[10] = n8
tbl[11] = n9
tbl[12] = n10
tbl[13] = n11
tbl[14] = n12
tbl[15] = n13
tbl[16] = n14
tbl[17] = n15
tbl[18] = n16
tbl[19] = n17
tbl[20] = n18
tbl[21] = n19
tbl[22] = n20
tbl[23] = n21
tbl[24] = n22
tbl[25] = n23
tbl[26] = n24
tbl[27] = n25
tbl[28] = n26
tbl[29] = n27
tbl[30] = n28
tbl[31] = n29
tbl[32] = n30
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}

cancel_action = {
    CLIENT = {},
    SERVER = {
        QUEST_EXEC_SET_IS_GAME_TIME_LOCKED_V2 = {{"0"}},
        QUEST_EXEC_REMOVE_TRIAL_AVATAR = {{"10565"}, {"10566"}, {"236"}},
        QUEST_EXEC_UNLOCK_MIRROR_AVATAR_TEAM = {{}}
    }
}

rewind_data = {
    ["4025702"] = {},
    ["4025704"] = {},
    ["4025705"] = {},
    ["4025706"] = {},
    ["4025707"] = {
        npcs = {
            {
                id = 17525,
                alias = "Npc17525",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_5:2254.083,215.984,-885.327,0.000,205.314,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["4025708"] = {
        npcs = {
            {
                id = 1062,
                alias = "Npc1062",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_7:2284.541,213.994,-904.660,0.000,119.421,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 1
            },
            {
                id = 17525,
                alias = "Npc17525",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_5:2254.083,215.984,-885.327,0.000,205.314,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 2
            }
        }
    },
    ["4025709"] = {
        npcs = {
            {
                id = 17525,
                alias = "Npc17525",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_5:2254.083,215.984,-885.327,0.000,205.314,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["4025710"] = {
        npcs = {
            {
                id = 17525,
                alias = "Npc17525",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_5:2254.083,215.984,-885.327,0.000,205.314,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["4025711"] = {
        npcs = {
            {
                id = 17525,
                alias = "Npc17525",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_5:2254.083,215.984,-885.327,0.000,205.314,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 1
            },
            {
                id = 17613,
                alias = "Npc17613_1",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_8:2250.325,235.990,-784.927,0.000,169.819,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 2
            }
        }
    },
    ["4025712"] = {},
    ["4025713"] = {},
    ["4025714"] = {},
    ["4025715"] = {},
    ["4025721"] = {
        avatar = {
            offline_dungeon_id = 1378,
            scene_id = 1165,
            pos = "[1165_1:-0.082,0.033,41.961,0.000,183.413,0.000]"
        }
    },
    ["4025722"] = {},
    ["4025723"] = {},
    ["4025729"] = {},
    ["4025732"] = {}
}

quest_data = {
    ["4025701"] = {},
    ["4025702"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17456,
                alias = "Npc17456",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            }
        }
    },
    ["4025703"] = {
        transmit_points_enter_dungeon = {{point_id = 2, dungeon_id = 1353, pos = "[20387_1:2231.623,209.990,-930.309,0.000,24.667,0.000]"}}
    },
    ["4025704"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17455,
                alias = "Npc17455",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_14:2227.585,209.990,-936.742,0.000,22.784,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            }
        }
    },
    ["4025705"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1062,
                alias = "Npc1062",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_2:2252.115,215.947,-885.912,0.000,46.130,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 3
            },
            {
                id = 17525,
                alias = "Npc17525",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_5:2254.083,215.984,-885.327,0.000,205.314,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17454,
                alias = "Npc17454",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_5:2254.083,215.984,-885.327,0.000,205.314,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 6
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 7
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_2:2252.115,215.947,-885.912,0.000,46.130,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 8
            }
        }
    },
    ["4025706"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17525,
                alias = "Npc17525",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_5:2254.083,215.984,-885.327,0.000,205.314,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 3
            },
            {
                id = 17526,
                alias = "Npc17526",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_6:2300.612,213.990,-919.056]",
                scene_id = 20387,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            }
        }
    },
    ["4025707"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1062,
                alias = "Npc1062",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_7:2284.541,213.994,-904.660,0.000,119.421,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_7:2284.541,213.994,-904.660,0.000,119.421,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 6
            }
        }
    },
    ["4025708"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17454,
                alias = "Npc17454",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_7:2284.541,213.994,-904.660,0.000,119.421,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_7:2284.541,213.994,-904.660,0.000,119.421,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            }
        },
        transmit_points = {
            {point_id = 10, scene_id = 20387, pos = "[20387_37:2277.429,235.990,-783.331,0.000,272.575,0.000]"}
        }
    },
    ["4025709"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17613,
                alias = "Npc17613_1",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_8:2250.325,235.990,-784.927,0.000,169.819,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            }
        }
    },
    ["4025710"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17455,
                alias = "Npc17455",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_11:2241.722,216.042,-893.495]",
                scene_id = 20387,
                room_id = 0,
                data_index = 3
            },
            {
                id = 17613,
                alias = "Npc17613_1",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_8:2250.325,235.990,-784.927,0.000,169.819,0.000]",
                scene_id = 20387,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            }
        }
    },
    ["4025711"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17456,
                alias = "Npc17456",
                script = "Actor/Npc/TempNPC",
                pos = "[20387_10:2243.608,216.090,-890.591]",
                scene_id = 20387,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            }
        },
        transmit_points_enter_dungeon = {{point_id = 3, dungeon_id = 1378, pos = "[1165_1:-0.082,0.033,41.961,0.000,183.413,0.000]"}}
    },
    ["4025712"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1002,
                alias = "Ambor",
                script = "Actor/Npc/TempNPC",
                pos = "[1165_3:-0.025,0.033,36.713,0.000,359.779,0.000]",
                scene_id = 1165,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            }
        }
    },
    ["4025713"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17454,
                alias = "Npc17454",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19100:-1545.830,253.901,9705.613]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            }
        },
        transmit_points = {{point_id = 7, scene_id = 3, pos = "[3_19760:-1609.360,201.695,9875.898,0.000,115.017,0.000]"}}
    },
    ["4025714"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1001,
                alias = "Wendy",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 7
            }
        }
    },
    ["4025715"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17454,
                alias = "Npc17454",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            },
            {
                id = 1001,
                alias = "Wendy",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 7
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 8
            }
        },
        transmit_points = {{point_id = 11, scene_id = 3, pos = "[3_20436:1938.109,195.130,-1265.960,0.000,272.741,0.000]"}}
    },
    ["4025716"] = {},
    ["4025717"] = {},
    ["4025718"] = {},
    ["4025719"] = {},
    ["4025720"] = {},
    ["4025721"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17456,
                alias = "Npc17456",
                script = "Actor/Npc/TempNPC",
                pos = "[1165_4:0.012,0.071,-11.141]",
                scene_id = 1165,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            }
        }
    },
    ["4025722"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17454,
                alias = "Npc17454",
                script = "Actor/Npc/TempNPC",
                pos = "[1165_2:0.077,0.071,-9.279]",
                scene_id = 1165,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            }
        }
    },
    ["4025723"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17455,
                alias = "Npc17455",
                script = "Actor/Npc/TempNPC",
                pos = "[1165_1:-0.082,0.033,41.961,0.000,183.413,0.000]",
                scene_id = 1165,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            }
        },
        transmit_points = {{point_id = 8, scene_id = 3, pos = "[3_19104:-1538.547,254.468,9708.877]"}}
    },
    ["4025724"] = {},
    ["4025725"] = {},
    ["4025726"] = {},
    ["4025727"] = {},
    ["4025728"] = {},
    ["4025729"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1001,
                alias = "Wendy",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19044:-1589.447,205.294,9856.971,0.000,327.230,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 7
            }
        }
    },
    ["4025730"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            }
        }
    },
    ["4025731"] = {},
    ["4025732"] = {
        npcs = {
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17455,
                alias = "Npc17455",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20436:1938.109,195.130,-1265.960,0.000,272.741,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 17614,
                alias = "Npc17614",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20436:1938.109,195.130,-1265.960,0.000,272.741,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            }
        }
    }
}
