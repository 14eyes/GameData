main_id = 77309
local tbl = {}
local n = 7730902
local v = 7730903
tbl[1] = 7730901
tbl[2] = n
tbl[3] = v
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7730901"] = {}, ["7730902"] = {}, ["7730903"] = {}}

quest_data = {
    ["7730901"] = {},
    ["7730902"] = {},
    ["7730903"] = {
        npcs = {
            {
                id = 1005,
                alias = "Paimon",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19701:10160.650,168.699,3914.514,0.000,309.482,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    }
}
