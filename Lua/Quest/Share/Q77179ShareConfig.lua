main_id = 77179
local tbl = {}
local n = 7717903
local v = 7717902
tbl[1] = 7717901
tbl[2] = n
tbl[3] = v
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7717901"] = {}, ["7717902"] = {}, ["7717903"] = {}}

quest_data = {
    ["7717901"] = {},
    ["7717902"] = {
        npcs = {
            {
                id = 22757,
                alias = "Npc22757",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18178:9981.159,-505.580,3982.698,0.000,109.640,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 22758,
                alias = "Npc22758",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18179:9981.005,-505.688,3981.663,0.000,63.566,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        }
    },
    ["7717903"] = {}
}
