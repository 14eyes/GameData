main_id = 77330
local tbl = {}
local n = 7733002
tbl[1] = 7733001
tbl[2] = n
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7733001"] = {}, ["7733002"] = {}}

quest_data = {
    ["7733001"] = {
        npcs = {
            {
                id = 23002,
                alias = "Npc23002",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20164:9988.697,-316.577,4421.197,0.000,68.391,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7733002"] = {}
}
