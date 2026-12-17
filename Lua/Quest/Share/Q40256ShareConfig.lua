main_id = 40256
local tbl = {}
local n = 4025615
local v = 4025603
local n2 = 4025617
local n3 = 4025602
local n4 = 4025606
local n5 = 4025607
local n6 = 4025608
local n7 = 4025605
local n8 = 4025609
local n9 = 4025618
local n10 = 4025610
local n11 = 4025611
local n12 = 4025619
local n13 = 4025612
local n14 = 4025613
local n15 = 4025614
local n16 = 4025616
local n17 = 4025604
tbl[1] = 4025601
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
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}

cancel_action = {
    CLIENT = {},
    SERVER = {
        QUEST_EXEC_REMOVE_TRIAL_AVATAR = {{"10565"}, {"10566"}, {"236"}},
        QUEST_EXEC_SET_IS_GAME_TIME_LOCKED_V2 = {{"0"}}
    }
}

rewind_data = {
    ["4025601"] = {},
    ["4025602"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["4025603"] = {},
    ["4025605"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["4025606"] = {},
    ["4025607"] = {},
    ["4025608"] = {},
    ["4025609"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1086,
                alias = "Npc1086",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_8:-1584.360,203.655,9869.642,0.000,197.891,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1091,
                alias = "Npc1091",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_9:-1592.836,203.667,9871.229,0.000,189.295,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1329,
                alias = "Npc1329",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_10:-1605.124,203.655,9858.565,0.000,86.809,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_27:-1586.145,203.679,9867.176,0.000,37.776,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1326,
                alias = "Npc1326",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_28:-1602.613,203.655,9858.976,0.000,256.008,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 6
            }
        }
    },
    ["4025610"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1086,
                alias = "Npc1086",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_8:-1584.360,203.655,9869.642,0.000,197.891,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1091,
                alias = "Npc1091",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_9:-1592.836,203.667,9871.229,0.000,189.295,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1329,
                alias = "Npc1329",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_10:-1605.124,203.655,9858.565,0.000,86.809,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_27:-1586.145,203.679,9867.176,0.000,37.776,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1326,
                alias = "Npc1326",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_28:-1602.613,203.655,9858.976,0.000,256.008,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 6
            }
        }
    },
    ["4025611"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1086,
                alias = "Npc1086",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_8:-1584.360,203.655,9869.642,0.000,197.891,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1091,
                alias = "Npc1091",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_9:-1592.836,203.667,9871.229,0.000,189.295,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1329,
                alias = "Npc1329",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_10:-1605.124,203.655,9858.565,0.000,86.809,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_27:-1586.145,203.679,9867.176,0.000,37.776,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1326,
                alias = "Npc1326",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_28:-1602.613,203.655,9858.976,0.000,256.008,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 6
            }
        }
    },
    ["4025612"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["4025613"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["4025614"] = {},
    ["4025615"] = {},
    ["4025617"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["4025618"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1086,
                alias = "Npc1086",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_8:-1584.360,203.655,9869.642,0.000,197.891,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1091,
                alias = "Npc1091",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_9:-1592.836,203.667,9871.229,0.000,189.295,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1329,
                alias = "Npc1329",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_10:-1605.124,203.655,9858.565,0.000,86.809,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_27:-1586.145,203.679,9867.176,0.000,37.776,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1326,
                alias = "Npc1326",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_28:-1602.613,203.655,9858.976,0.000,256.008,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 6
            }
        }
    },
    ["4025619"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    }
}

quest_data = {
    ["4025601"] = {},
    ["4025602"] = {
        npcs = {
            {
                id = 17454,
                alias = "Npc17454",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_1:-1593.036,201.921,9860.984,0.000,311.352,0.000]",
                scene_id = 20386,
                room_id = 0,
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
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 17766,
                alias = "Npc17766",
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
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 8
            }
        }
    },
    ["4025603"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19582:-1551.757,254.187,9706.884,0.000,82.568,0.000]",
                scene_id = 3,
                room_id = 0,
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
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 8
            }
        }
    },
    ["4025604"] = {
        transmit_points_enter_dungeon = {{point_id = 1, dungeon_id = 1352, pos = "[20386_7:-1612.952,201.917,9866.616,0.000,86.878,0.000]"}}
    },
    ["4025605"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1086,
                alias = "Npc1086",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_8:-1584.360,203.655,9869.642,0.000,197.891,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 6
            },
            {
                id = 1091,
                alias = "Npc1091",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_9:-1592.836,203.667,9871.229,0.000,189.295,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 7
            },
            {
                id = 1329,
                alias = "Npc1329",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_10:-1605.124,203.655,9858.565,0.000,86.809,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 8
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_27:-1586.145,203.679,9867.176,0.000,37.776,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 9
            },
            {
                id = 1326,
                alias = "Npc1326",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_28:-1602.613,203.655,9858.976,0.000,256.008,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 10
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 11
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 12
            }
        }
    },
    ["4025606"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1086,
                alias = "Npc1086",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_8:-1584.360,203.655,9869.642,0.000,197.891,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 6
            },
            {
                id = 1091,
                alias = "Npc1091",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_9:-1592.836,203.667,9871.229,0.000,189.295,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 7
            },
            {
                id = 1329,
                alias = "Npc1329",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_10:-1605.124,203.655,9858.565,0.000,86.809,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 8
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_27:-1586.145,203.679,9867.176,0.000,37.776,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 9
            },
            {
                id = 1326,
                alias = "Npc1326",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_28:-1602.613,203.655,9858.976,0.000,256.008,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 10
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 11
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 12
            }
        }
    },
    ["4025607"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1086,
                alias = "Npc1086",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_8:-1584.360,203.655,9869.642,0.000,197.891,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 6
            },
            {
                id = 1091,
                alias = "Npc1091",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_9:-1592.836,203.667,9871.229,0.000,189.295,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 7
            },
            {
                id = 1329,
                alias = "Npc1329",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_10:-1605.124,203.655,9858.565,0.000,86.809,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 8
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_27:-1586.145,203.679,9867.176,0.000,37.776,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 9
            },
            {
                id = 1326,
                alias = "Npc1326",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_28:-1602.613,203.655,9858.976,0.000,256.008,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 10
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 11
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 12
            }
        }
    },
    ["4025608"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1086,
                alias = "Npc1086",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_8:-1584.360,203.655,9869.642,0.000,197.891,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 6
            },
            {
                id = 1091,
                alias = "Npc1091",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_9:-1592.836,203.667,9871.229,0.000,189.295,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 7
            },
            {
                id = 1329,
                alias = "Npc1329",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_10:-1605.124,203.655,9858.565,0.000,86.809,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 8
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_27:-1586.145,203.679,9867.176,0.000,37.776,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 9
            },
            {
                id = 1326,
                alias = "Npc1326",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_28:-1602.613,203.655,9858.976,0.000,256.008,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 10
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 11
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 12
            }
        }
    },
    ["4025609"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 17455,
                alias = "Npc17455",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_1:-1593.036,201.921,9860.984,0.000,311.352,0.000]",
                scene_id = 20386,
                room_id = 0,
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
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 8
            }
        }
    },
    ["4025610"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 17456,
                alias = "Npc17456",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_15:-1670.731,202.300,9899.433,0.000,248.121,0.000]",
                scene_id = 20386,
                room_id = 0,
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
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 8
            }
        }
    },
    ["4025611"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 17455,
                alias = "Npc17455",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_17:-1483.691,203.646,9868.114,0.000,144.881,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 6
            },
            {
                id = 17527,
                alias = "Npc17527",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_18:-1484.742,204.208,9867.309,0.000,60.039,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 7
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 8
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 9
            }
        }
    },
    ["4025612"] = {
        npcs = {
            {
                id = 17454,
                alias = "Npc17454",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_15:-1670.731,202.300,9899.433,0.000,248.121,0.000]",
                scene_id = 20386,
                room_id = 0,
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
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 6
            },
            {
                id = 17527,
                alias = "Npc17527",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_53:-1680.867,203.986,9905.387,0.000,99.645,0.000]",
                scene_id = 20386,
                room_id = 0,
                data_index = 7
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 8
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 9
            }
        }
    },
    ["4025613"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 17455,
                alias = "Npc17455",
                script = "Actor/Npc/TempNPC",
                pos = "[20386_15:-1670.731,202.300,9899.433,0.000,248.121,0.000]",
                scene_id = 20386,
                room_id = 0,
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
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 8
            }
        },
        transmit_points = {{point_id = 5, scene_id = 3, pos = "[3_19100:-1545.830,253.901,9705.613]"}}
    },
    ["4025614"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19047:-1544.797,253.900,9705.837,0.000,64.484,0.000]",
                scene_id = 3,
                room_id = 0,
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
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 8
            }
        }
    },
    ["4025615"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19142:-1672.852,202.875,9901.051,0.000,232.878,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19143:-1672.513,202.875,9898.361,0.000,299.145,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19140:-1672.852,202.856,9899.050,0.000,286.776,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            },
            {
                id = 1062,
                alias = "Npc1062",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19087:-1674.648,202.901,9899.146,359.087,0.000,0.896]",
                scene_id = 3,
                room_id = 0,
                data_index = 7,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 4121},
                    emotionParam = {emotion = "Cs_Emo_Avatar_Common/Cs_Emo_Avatar_LowClosed01"}
                }
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 8
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 9
            },
            {
                id = 1027,
                alias = "Npc1027",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19087:-1674.648,202.901,9899.146,359.087,0.000,0.896]",
                scene_id = 3,
                room_id = 0,
                data_index = 10,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 4121},
                    emotionParam = {emotion = "Cs_Emo_Avatar_Common/Cs_Emo_Avatar_LowClosed01"}
                }
            }
        }
    },
    ["4025616"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 5
            },
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19047:-1544.797,253.900,9705.837,0.000,64.484,0.000]",
                scene_id = 3,
                room_id = 0,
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
                pos = "[1162_260:39.549,0.571,9.912,0.000,182.557,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 8
            }
        }
    },
    ["4025617"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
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
    ["4025618"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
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
    ["4025619"] = {
        npcs = {
            {
                id = 17765,
                alias = "Npc17765",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19104:-1538.547,254.468,9708.877]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19101:-1541.199,253.901,9705.226,0.000,251.847,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1310,
                alias = "Npc1310",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19580:-1542.313,253.991,9700.751,0.000,350.224,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1322,
                alias = "Npc1322",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19581:-1544.320,253.946,9700.510,0.000,17.946,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17766,
                alias = "Npc17766",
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
    }
}
