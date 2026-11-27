main_id = 77257
local tbl = {}
local n = 7725702
local v = 7725703
tbl[1] = 7725701
tbl[2] = n
tbl[3] = v
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7725701"] = {}, ["7725703"] = {}}

quest_data = {
    ["7725701"] = {
        npcs = {
            {
                id = 22893,
                alias = "Npc22893",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19238:9910.390,-330.651,4506.680,0.000,224.381,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7725702"] = {},
    ["7725703"] = {
        npcs = {
            {
                id = 22893,
                alias = "Npc22893",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19238:9910.390,-330.651,4506.680,0.000,224.381,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    }
}
