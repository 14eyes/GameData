main_id = 77232
local tbl = {}
local n = 7723202
local v = 7723203
tbl[1] = 7723201
tbl[2] = n
tbl[3] = v
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}

rewind_data = {
    ["7723201"] = {},
    ["7723202"] = {
        npcs = {
            {
                id = 21822,
                alias = "Npc21822",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20213:10143.270,164.364,3791.249,0.000,337.831,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 22426,
                alias = "Npc22426",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20214:10142.760,164.364,3792.365,0.000,158.591,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        }
    },
    ["7723203"] = {}
}

quest_data = {
    ["7723201"] = {
        npcs = {
            {
                id = 21822,
                alias = "Npc21822",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20213:10143.270,164.364,3791.249,0.000,337.831,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 22426,
                alias = "Npc22426",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20214:10142.760,164.364,3792.365,0.000,158.591,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        }
    },
    ["7723202"] = {},
    ["7723203"] = {
        npcs = {
            {
                id = 21822,
                alias = "Npc21822",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20215:10117.840,164.467,3773.952,0.000,145.159,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 22426,
                alias = "Npc22426",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20216:10143.210,164.364,3792.962,0.000,214.021,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        }
    }
}
