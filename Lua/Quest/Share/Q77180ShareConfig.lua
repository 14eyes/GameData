main_id = 77180
local tbl = {}
local n = 7718003
local v = 7718002
tbl[1] = 7718001
tbl[2] = n
tbl[3] = v
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7718001"] = {}, ["7718002"] = {}, ["7718003"] = {}}

quest_data = {
    ["7718001"] = {},
    ["7718002"] = {
        npcs = {
            {
                id = 22759,
                alias = "Npc22759",
                script = "Actor/Npc/TempNPC",
                pos = "[3_17565:10003.610,-504.613,3874.895,0.000,317.682,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7718003"] = {}
}
