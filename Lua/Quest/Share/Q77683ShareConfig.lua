main_id = 77683
local tbl = {}
local n = 7768302
local v = 7768307
local n2 = 7768303
local n3 = 7768304
local n4 = 7768305
tbl[1] = 7768301
tbl[2] = n
tbl[3] = v
tbl[4] = n2
tbl[5] = n3
tbl[6] = n4
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
local tbl2 = {CLIENT = {}}
local server = {}
local qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP = {}
local tbl3 = {}
local str = ""
local str2 = ""
tbl3[1] = "133712180"
tbl3[2] = str
tbl3[3] = str2
qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP[1] = tbl3
server.QUEST_EXEC_UNREGISTER_DYNAMIC_GROUP = qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP
tbl2.SERVER = server
cancel_action = tbl2

rewind_data = {
    ["7768301"] = {},
    ["7768302"] = {},
    ["7768303"] = {},
    ["7768304"] = {},
    ["7768305"] = {},
    ["7768307"] = {}
}

quest_data = {
    ["7768301"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_195:0.433,0.568,-27.007,0.000,91.607,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 7808,
                alias = "Npc7808",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_248:0.203,0.568,-28.066,0.000,68.448,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 2
            }
        }
    },
    ["7768302"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_195:0.433,0.568,-27.007,0.000,91.607,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            },
            {
                id = 1334,
                alias = "Npc1334",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19166:9897.393,411.596,6690.027,0.000,246.912,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1333,
                alias = "Npc1333",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19167:9556.443,201.610,7164.103,0.000,4.654,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_19168:9556.855,201.672,7162.404,0.000,4.654,0.000]"}}
    },
    ["7768303"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19171:9921.790,414.525,6739.331,0.000,221.032,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1334,
                alias = "Npc1334",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19166:9897.393,411.596,6690.027,0.000,246.912,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1333,
                alias = "Npc1333",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19167:9556.443,201.610,7164.103,0.000,4.654,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            }
        },
        transmit_points = {{point_id = 2, scene_id = 3, pos = "[3_19169:9922.176,414.525,6741.338,0.000,68.483,0.000]"}}
    },
    ["7768304"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19170:9923.200,414.525,6741.808,0.000,242.353,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1334,
                alias = "Npc1334",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19166:9897.393,411.596,6690.027,0.000,246.912,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1333,
                alias = "Npc1333",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19167:9556.443,201.610,7164.103,0.000,4.654,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            }
        }
    },
    ["7768305"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19171:9921.790,414.525,6739.331,0.000,221.032,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1334,
                alias = "Npc1334",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19174:9910.401,411.597,6685.395,0.000,20.135,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1333,
                alias = "Npc1333",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19173:9910.452,411.597,6686.027,0.000,200.841,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19172:9921.082,414.525,6738.429,0.000,30.254,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 17724,
                alias = "Npc17724",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20146:9923.271,414.525,6739.951,0.000,211.515,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 17725,
                alias = "Npc17725",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20148:9922.081,414.525,6740.681,0.000,211.515,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            }
        }
    },
    ["7768307"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19171:9921.790,414.525,6739.331,0.000,221.032,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1334,
                alias = "Npc1334",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19166:9897.393,411.596,6690.027,0.000,246.912,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1333,
                alias = "Npc1333",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19167:9556.443,201.610,7164.103,0.000,4.654,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            }
        }
    }
}
