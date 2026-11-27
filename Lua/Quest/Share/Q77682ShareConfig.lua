main_id = 77682
local tbl = {}
local n = 7768202
local v = 7768203
local n2 = 7768204
tbl[1] = 7768201
tbl[2] = n
tbl[3] = v
tbl[4] = n2
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
local tbl2 = {CLIENT = {}}
local server = {}
local qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP = {}
local tbl3 = {}
local str = ""
local str2 = ""
tbl3[1] = "133712162"
tbl3[2] = str
tbl3[3] = str2
qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP[1] = tbl3
server.QUEST_EXEC_UNREGISTER_DYNAMIC_GROUP = qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP
tbl2.SERVER = server
cancel_action = tbl2
rewind_data = {["7768201"] = {}, ["7768202"] = {}, ["7768203"] = {}, ["7768204"] = {}}

quest_data = {
    ["7768201"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_193:0.049,3.521,-53.609,0.000,356.921,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 7808,
                alias = "Npc7808",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_247:4.180,1.883,-45.724,0.000,4.331,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 2
            }
        }
    },
    ["7768202"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19152:9624.259,395.974,6500.315,0.000,199.263,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1341,
                alias = "Npc1341",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19517:9624.740,395.974,6500.104,0.000,125.500,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_19157:9616.227,384.888,6469.367,0.000,236.287,0.000]"}}
    },
    ["7768203"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19152:9624.259,395.974,6500.315,0.000,199.263,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1341,
                alias = "Npc1341",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19162:9628.896,395.974,6498.300,0.000,197.082,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        }
    },
    ["7768204"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19160:9616.740,384.888,6470.972,0.000,232.696,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1341,
                alias = "Npc1341",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19163:9617.541,384.888,6469.956,0.000,232.033,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 7417,
                alias = "Npc7417",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19164:9620.354,384.888,6470.889,0.000,0.567,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            }
        }
    }
}
