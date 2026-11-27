main_id = 77139
local tbl = {}
local n = 7713902
local v = 7713903
local n2 = 7713904
tbl[1] = 7713901
tbl[2] = n
tbl[3] = v
tbl[4] = n2
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7713901"] = {}, ["7713902"] = {}, ["7713903"] = {}, ["7713904"] = {}}

quest_data = {
    ["7713901"] = {},
    ["7713902"] = {},
    ["7713903"] = {},
    ["7713904"] = {
        npcs = {
            {
                id = 22442,
                alias = "Npc22442",
                script = "Actor/Npc/TempNPC",
                pos = "[3_17027:10484.200,-82.963,3990.301,0.000,285.706,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1005,
                alias = "Paimon",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18370:10483.370,-83.064,3993.139,0.000,218.737,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        }
    }
}
