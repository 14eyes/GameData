main_id = 77681
local tbl = {}
local n = 7768109
local v = 7768102
local n2 = 7768110
local n3 = 7768103
local n4 = 7768106
local n5 = 7768104
local n6 = 7768107
tbl[1] = 7768101
tbl[2] = n
tbl[3] = v
tbl[4] = n2
tbl[5] = n3
tbl[6] = n4
tbl[7] = n5
tbl[8] = n6
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
local tbl2 = {CLIENT = {}}
local server = {QUEST_EXEC_DEL_ALL_SPECIFIC_PACK_ITEM = {{"121732,121733,121734"}}}
local qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP = {}
local tbl3 = {}
local str = ""
local str2 = ""
tbl3[1] = "201162022"
tbl3[2] = str
tbl3[3] = str2
qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP[1] = tbl3
server.QUEST_EXEC_UNREGISTER_DYNAMIC_GROUP = qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP
server.QUEST_EXEC_DEACTIVE_ITEM_GIVING = {{"7768106"}}
tbl2.SERVER = server
cancel_action = tbl2

rewind_data = {
    ["7768101"] = {},
    ["7768102"] = {},
    ["7768103"] = {},
    ["7768104"] = {},
    ["7768106"] = {},
    ["7768107"] = {}
}

quest_data = {
    ["7768101"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_186:47.360,0.572,0.733,0.000,264.571,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1,
                spawnStateParams = {
                    isResetStateOnReuse = true,
                    lookAtParam = {lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {isSit = true},
                    emotionParam = {autoBlink = true}
                }
            }
        }
    },
    ["7768102"] = {
        npcs = {
            {
                id = 7412,
                alias = "Npc7412",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_105:-3.286,0.000,9.155,0.000,184.048,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 1
            },
            {
                id = 7808,
                alias = "Npc7808",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_187:-6.732,-0.077,-13.638]",
                scene_id = 1162,
                room_id = 1,
                data_index = 2
            }
        }
    },
    ["7768103"] = {
        npcs = {
            {
                id = 7467,
                alias = "Npc7467",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19151:9292.637,281.678,6913.291,0.000,67.239,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7768104"] = {
        npcs = {
            {
                id = 7808,
                alias = "Npc7808",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_187:-6.732,-0.077,-13.638]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            }
        }
    },
    ["7768106"] = {
        npcs = {
            {
                id = 7808,
                alias = "Npc7808",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_187:-6.732,-0.077,-13.638]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            }
        }
    },
    ["7768107"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_190:47.351,0.572,0.725,0.000,262.935,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1,
                spawnStateParams = {
                    isResetStateOnReuse = true,
                    lookAtParam = {lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {isSit = true},
                    emotionParam = {autoBlink = true}
                }
            },
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_191:46.882,0.572,-1.014,0.000,312.468,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 2
            }
        }
    },
    ["7768109"] = {},
    ["7768110"] = {}
}
