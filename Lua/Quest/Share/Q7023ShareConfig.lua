main_id = 7023
local tbl = {}
local n = 702302
local v = 702303
local n2 = 702305
local n3 = 702306
local n4 = 702307
local n5 = 702308
local n6 = 702309
local n7 = 702304
local n8 = 702310
local n9 = 702312
local n10 = 702313
local n11 = 702314
local n12 = 702315
local n13 = 702317
local n14 = 702318
local n15 = 702319
local n16 = 702320
local n17 = 702321
local n18 = 702311
local n19 = 702322
local n20 = 702323
local n21 = 702324
tbl[1] = 702301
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
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}

rewind_data = {
    ["702301"] = {},
    ["702302"] = {},
    ["702303"] = {},
    ["702304"] = {
        npcs = {
            {
                id = 1331,
                alias = "Npc1331",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_32:39.117,0.572,5.991,0.000,15.210,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 1,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1332,
                alias = "Npc1332",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_30:38.212,0.572,6.682,0.000,49.192,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 2,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1333,
                alias = "Npc1333",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_34:41.268,0.572,7.381,0.000,260.135,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 3,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1335,
                alias = "Npc1335",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_31:37.653,0.571,7.798,0.000,79.718,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 4,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1334,
                alias = "Npc1334",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_33:41.485,0.572,6.259,0.000,281.781,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 5,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1345,
                alias = "Npc1345",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_29:40.496,0.580,8.599,0.000,228.881,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 6,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            }
        }
    },
    ["702305"] = {},
    ["702306"] = {},
    ["702307"] = {},
    ["702308"] = {},
    ["702309"] = {},
    ["702310"] = {},
    ["702311"] = {},
    ["702312"] = {},
    ["702313"] = {},
    ["702314"] = {
        avatar = {
            offline_dungeon_id = 1346,
            scene_id = 20376,
            pos = "[20376_3:0.023,-1.898,129.294,0.000,180.000,0.000]"
        }
    },
    ["702317"] = {},
    ["702318"] = {},
    ["702319"] = {},
    ["702321"] = {},
    ["702322"] = {},
    ["702323"] = {},
    ["702324"] = {},
    ["702315"] = {
        avatar = {
            offline_dungeon_id = 1346,
            scene_id = 20376,
            pos = "[20376_3:0.023,-1.898,129.294,0.000,180.000,0.000]"
        }
    }
}

quest_data = {
    ["702301"] = {},
    ["702302"] = {
        npcs = {
            {
                id = 17200,
                alias = "Npc17200",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_18:3.080,-0.565,130.984,0.000,270.539,0.000]",
                scene_id = 20376,
                room_id = 1,
                data_index = 1
            }
        }
    },
    ["702303"] = {},
    ["702304"] = {},
    ["702305"] = {},
    ["702306"] = {},
    ["702307"] = {},
    ["702308"] = {
        npcs = {
            {
                id = 17200,
                alias = "Npc17200",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_35:-6.468,-1.906,111.646,0.000,193.681,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points_enter_dungeon = {{point_id = 1, dungeon_id = 1346, pos = "[20376_35:-6.468,-1.906,111.646,0.000,193.681,0.000]"}}
    },
    ["702309"] = {
        npcs = {
            {
                id = 1331,
                alias = "Npc1331",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_32:39.117,0.572,5.991,0.000,15.210,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 1,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1332,
                alias = "Npc1332",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_30:38.212,0.572,6.682,0.000,49.192,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 2,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1333,
                alias = "Npc1333",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_34:41.268,0.572,7.381,0.000,260.135,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 3,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1335,
                alias = "Npc1335",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_31:37.653,0.571,7.798,0.000,79.718,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 4,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1334,
                alias = "Npc1334",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_33:41.485,0.572,6.259,0.000,281.781,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 5,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1345,
                alias = "Npc1345",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_29:40.496,0.580,8.599,0.000,228.881,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 6,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            }
        }
    },
    ["702310"] = {},
    ["702311"] = {},
    ["702312"] = {},
    ["702313"] = {},
    ["702314"] = {
        transmit_points_enter_dungeon = {{point_id = 1, dungeon_id = 1346, pos = "[20376_3:0.023,-1.898,129.294,0.000,180.000,0.000]"}}
    },
    ["702315"] = {
        npcs = {
            {
                id = 17200,
                alias = "Npc17200",
                script = "Actor/Npc/TempNPC",
                pos = "[20376_3:0.023,-1.898,129.294,0.000,180.000,0.000]",
                scene_id = 20376,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["702317"] = {
        npcs = {
            {
                id = 17200,
                alias = "Npc17200",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_1:9913.050,411.597,6689.399,0.000,131.014,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {
            {
                point_id = 1,
                scene_id = 20374,
                pos = "[20374_1:9913.050,411.597,6689.399,0.000,131.014,0.000]",
                set_revive_point = true
            }
        },
        transmit_points_enter_dungeon = {
            {
                point_id = 1,
                dungeon_id = 1345,
                pos = "[20374_1:9913.050,411.597,6689.399,0.000,131.014,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702318"] = {
        transmit_points = {
            {
                point_id = 1,
                scene_id = 20374,
                pos = "[20374_34:9631.527,395.007,6603.651,0.000,158.658,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702319"] = {
        transmit_points_enter_dungeon = {{point_id = 1, dungeon_id = 1355, pos = "[20389_1:494.578,279.091,572.437,0.000,180.000,0.000]"}}
    },
    ["702320"] = {
        npcs = {
            {
                id = 17200,
                alias = "Npc17200",
                script = "Actor/Npc/TempNPC",
                pos = "[20389_1:494.578,279.091,572.437,0.000,180.000,0.000]",
                scene_id = 20389,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["702321"] = {
        transmit_points_enter_dungeon = {
            {
                point_id = 1,
                dungeon_id = 1345,
                pos = "[20374_34:9631.527,395.007,6603.651,0.000,158.658,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702322"] = {},
    ["702323"] = {},
    ["702324"] = {
        npcs = {
            {
                id = 17200,
                alias = "Npc17200",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_34:9631.527,395.007,6603.651,0.000,158.658,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        }
    }
}
