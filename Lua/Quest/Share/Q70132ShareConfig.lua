main_id = 70132
local tbl = {}
local n = 7013201
tbl[1] = 7013202
tbl[2] = n
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7013201"] = {}, ["7013202"] = {}}

quest_data = {
    ["7013201"] = {
        npcs = {
            {
                id = 10211,
                alias = "Npc10211",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_60:-380.536,215.336,-1153.059]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7013202"] = {}
}
