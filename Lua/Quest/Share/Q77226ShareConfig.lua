main_id = 77226
local tbl = {}
local n = 7722602
local v = 7722617
local n2 = 7722603
local n3 = 7722604
local n4 = 7722613
local n5 = 7722620
local n6 = 7722605
local n7 = 7722616
local n8 = 7722606
local n9 = 7722607
local n10 = 7722608
local n11 = 7722609
local n12 = 7722614
local n13 = 7722615
local n14 = 7722619
local n15 = 7722610
local n16 = 7722611
local n17 = 7722612
local n18 = 7722618
tbl[1] = 7722601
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
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}

local tbl2 = {
    ["7722601"] = {},
    ["7722602"] = {},
    ["7722604"] = {},
    ["7722605"] = {},
    ["7722606"] = {},
    ["7722607"] = {},
    ["7722608"] = {}
}

local tbl3 = {}
local quest_var = {}
local n19 = 0
local n20 = 0
local n21 = 0
local n22 = 0
quest_var[1] = 1
quest_var[2] = n19
quest_var[3] = n20
quest_var[4] = n21
quest_var[5] = n22
tbl3.quest_var = quest_var
tbl2["7722609"] = tbl3
tbl2["7722610"] = {}
tbl2["7722611"] = {}
tbl2["7722612"] = {}
tbl2["7722613"] = {}
tbl2["7722614"] = {}
tbl2["7722615"] = {}
tbl2["7722616"] = {}
tbl2["7722617"] = {}
tbl2["7722618"] = {}
tbl2["7722619"] = {}
tbl2["7722620"] = {}
rewind_data = tbl2

quest_data = {
    ["7722601"] = {},
    ["7722602"] = {
        npcs = {
            {
                id = 1334,
                alias = "Npc1334",
                script = "Actor/Npc/TempNPC",
                pos = "[1164_3:84.870,10.546,93.913,0.000,350.226,0.000]",
                scene_id = 1164,
                room_id = 1,
                data_index = 1
            }
        }
    },
    ["7722603"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18272:9598.413,220.929,4261.427,0.000,300.000,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1338,
                alias = "Npc1338_1",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18273:9078.374,211.770,3457.068,0.000,131.622,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_18827:9079.953,211.770,3454.542,0.000,267.614,0.000]"}}
    },
    ["7722604"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18273:9078.374,211.770,3457.068,0.000,131.622,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7722605"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18274:8807.842,243.442,3290.197,0.000,163.103,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1,
                spawnStateParams = {
                    isResetStateOnReuse = true,
                    hideModel = true,
                    disableMoveCollider = true,
                    dontTickPause = true,
                    zeroLodTransitionTime = true,
                    lookAtParam = {lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    emotionParam = {autoBlink = true}
                }
            },
            {
                id = 3602,
                alias = "Npc3602",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18274:8807.842,243.442,3290.197,0.000,163.103,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 3605,
                alias = "Npc3605",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18274:8807.842,243.442,3290.197,0.000,163.103,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            }
        }
    },
    ["7722606"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18276:8853.685,207.511,3230.183,0.000,92.451,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 3602,
                alias = "Npc3602",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18274:8807.842,243.442,3290.197,0.000,163.103,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 3605,
                alias = "Npc3605",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18274:8807.842,243.442,3290.197,0.000,163.103,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_18276:8853.685,207.511,3230.183,0.000,92.451,0.000]"}}
    },
    ["7722607"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18276:8853.685,207.511,3230.183,0.000,92.451,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7722608"] = {},
    ["7722609"] = {
        npcs = {
            {
                id = 22428,
                alias = "Npc22428",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19460:9094.483,211.786,3178.632,0.000,180.594,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_18276:8853.685,207.511,3230.183,0.000,92.451,0.000]"}}
    },
    ["7722610"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18277:9046.187,213.771,3422.955,0.000,176.751,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7722611"] = {},
    ["7722612"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[1164_4:84.069,10.527,90.592]",
                scene_id = 1164,
                room_id = 1,
                data_index = 1
            }
        }
    },
    ["7722613"] = {},
    ["7722614"] = {
        npcs = {
            {
                id = 22428,
                alias = "Npc22428",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19460:9094.483,211.786,3178.632,0.000,180.594,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7722615"] = {
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_18277:9046.187,213.771,3422.955,0.000,176.751,0.000]"}}
    },
    ["7722616"] = {
        npcs = {
            {
                id = 3602,
                alias = "Npc3602",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18274:8807.842,243.442,3290.197,0.000,163.103,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 3605,
                alias = "Npc3605",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18274:8807.842,243.442,3290.197,0.000,163.103,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        }
    },
    ["7722617"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18272:9598.413,220.929,4261.427,0.000,300.000,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_19435:9596.779,220.940,4263.014,0.000,138.440,0.000]"}}
    },
    ["7722618"] = {},
    ["7722619"] = {},
    ["7722620"] = {
        npcs = {
            {
                id = 3602,
                alias = "Npc3602",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18274:8807.842,243.442,3290.197,0.000,163.103,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 3605,
                alias = "Npc3605",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18274:8807.842,243.442,3290.197,0.000,163.103,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        }
    }
}
