main_id = 7035
local tbl = {}
local n = 703501
local v = 703514
local n2 = 703511
local n3 = 703502
local n4 = 703503
local n5 = 703512
local n6 = 703504
local n7 = 703513
local n8 = 703505
local n9 = 703506
local n10 = 703507
local n11 = 703508
local n12 = 703509
local n13 = 703510
tbl[1] = 703520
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
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}

rewind_data = {
    ["703501"] = {},
    ["703502"] = {},
    ["703503"] = {},
    ["703504"] = {},
    ["703505"] = {},
    ["703506"] = {},
    ["703507"] = {},
    ["703508"] = {},
    ["703509"] = {},
    ["703510"] = {},
    ["703511"] = {},
    ["703512"] = {
        npcs = {
            {
                id = 7422,
                alias = "Npc7422",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_124:5.518,0.011,16.371,0.000,231.009,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 1
            },
            {
                id = 7431,
                alias = "Npc7431",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_125:4.661,0.011,15.594,0.000,51.721,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 2
            }
        }
    },
    ["703513"] = {},
    ["703514"] = {},
    ["703520"] = {}
}

quest_data = {
    ["703501"] = {
        npcs = {
            {
                id = 1333,
                alias = "Npc1333",
                script = "Actor/Npc/TempNPC",
                pos = "[20396_15:488.514,196.317,568.268,0.000,132.323,0.000]",
                scene_id = 20396,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points_enter_dungeon = {
            {
                point_id = 1,
                dungeon_id = 1363,
                pos = "[20396_1:488.908,196.317,567.512]",
                set_revive_point = true
            }
        }
    },
    ["703502"] = {
        npcs = {
            {
                id = 1005,
                alias = "Paimon",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200141:9691.902,395.035,6633.038,0.000,272.959,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {
            {point_id = 1, scene_id = 1158, pos = "[1158_118:0.286,0.000,5.545,0.000,3.670,0.000]"},
            {point_id = 2, scene_id = 3, pos = "[3_371200140:9691.773,395.035,6634.223,0.000,257.207,0.000]"}
        }
    },
    ["703503"] = {
        npcs = {
            {
                id = 7420,
                alias = "Npc7420",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_120:-3.194,0.000,9.685,0.000,179.894,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 1
            },
            {
                id = 7422,
                alias = "Npc7422",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_124:5.518,0.011,16.371,0.000,231.009,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 2
            },
            {
                id = 7431,
                alias = "Npc7431",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_125:4.661,0.011,15.594,0.000,51.721,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 3
            }
        }
    },
    ["703504"] = {
        npcs = {
            {
                id = 7453,
                alias = "Npc7453",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200121:9771.880,450.427,6507.391,0.000,311.245,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["703505"] = {
        npcs = {
            {
                id = 7453,
                alias = "Npc7453",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200121:9771.880,450.427,6507.391,0.000,311.245,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_249:64.561,0.581,0.434,0.000,268.410,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 2
            }
        }
    },
    ["703506"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_249:64.561,0.581,0.434,0.000,268.410,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 1330,
                alias = "Npc1330",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_250:-120.702,-5.008,0.812,0.000,270.219,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 2
            },
            {
                id = 17393,
                alias = "Npc17393",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_440:63.599,0.581,0.394,0.000,94.128,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 3
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_371200146:9784.893,453.223,6496.317,0.000,302.783,0.000]"}}
    },
    ["703507"] = {
        npcs = {
            {
                id = 1330,
                alias = "Npc1330",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200147:9789.375,453.223,6496.417,0.000,319.932,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["703508"] = {
        npcs = {
            {
                id = 1330,
                alias = "Npc1330",
                script = "Actor/Npc/TempNPC",
                pos = "[3_372300009:9623.854,71.342,2717.274,0.000,174.153,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["703509"] = {
        npcs = {
            {
                id = 1330,
                alias = "Npc1330",
                script = "Actor/Npc/TempNPC",
                pos = "[3_372300009:9623.854,71.342,2717.274,0.000,174.153,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["703510"] = {
        npcs = {
            {
                id = 1330,
                alias = "Npc1330",
                script = "Actor/Npc/TempNPC",
                pos = "[3_372300009:9623.854,71.342,2717.274,0.000,174.153,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["703511"] = {
        npcs = {
            {
                id = 1330,
                alias = "Npc1330",
                script = "Actor/Npc/TempNPC",
                pos = "[20396_31:766.429,225.878,657.175,0.000,179.384,0.000]",
                scene_id = 20396,
                room_id = 0,
                data_index = 1
            },
            {
                id = 17586,
                alias = "Npc17586",
                script = "Actor/Npc/TempNPC",
                pos = "[20396_32:766.487,225.878,656.152,0.000,1.739,0.000]",
                scene_id = 20396,
                room_id = 0,
                data_index = 2
            }
        },
        transmit_points = {{point_id = 1, scene_id = 20396, pos = "[20396_33:765.905,226.079,645.408]"}},
        transmit_points_enter_dungeon = {
            {
                point_id = 1,
                dungeon_id = 1363,
                pos = "[20396_33:765.905,226.079,645.408]",
                set_revive_point = true
            }
        }
    },
    ["703512"] = {
        npcs = {
            {
                id = 1005,
                alias = "Paimon",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_122:-14.877,6.021,41.861,0.000,94.998,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 1
            },
            {
                id = 7420,
                alias = "Npc7420",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_120:-3.194,0.000,9.685,0.000,179.894,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 2
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_371200122:9769.324,450.427,6508.396,0.000,106.532,0.000]"}}
    },
    ["703513"] = {
        npcs = {
            {
                id = 7453,
                alias = "Npc7453",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200121:9771.880,450.427,6507.391,0.000,311.245,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_249:64.561,0.581,0.434,0.000,268.410,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 2
            }
        }
    },
    ["703514"] = {
        npcs = {
            {
                id = 1330,
                alias = "Npc1330",
                script = "Actor/Npc/TempNPC",
                pos = "[20396_31:766.429,225.878,657.175,0.000,179.384,0.000]",
                scene_id = 20396,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points_enter_dungeon = {
            {
                point_id = 1,
                dungeon_id = 1363,
                pos = "[20396_33:765.905,226.079,645.408]",
                set_revive_point = true
            }
        }
    },
    ["703520"] = {
        npcs = {
            {
                id = 1333,
                alias = "Npc1333",
                script = "Actor/Npc/TempNPC",
                pos = "[20396_15:488.514,196.317,568.268,0.000,132.323,0.000]",
                scene_id = 20396,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points_enter_dungeon = {
            {
                point_id = 1,
                dungeon_id = 1363,
                pos = "[20396_1:488.908,196.317,567.512]",
                set_revive_point = true
            }
        }
    }
}
