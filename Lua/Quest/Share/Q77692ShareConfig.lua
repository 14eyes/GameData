main_id = 77692
local tbl = {}
local n = 7769204
local v = 7769202
local n2 = 7769203
tbl[1] = 7769201
tbl[2] = n
tbl[3] = v
tbl[4] = n2
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7769201"] = {}, ["7769202"] = {}, ["7769203"] = {}, ["7769204"] = {}}

quest_data = {
    ["7769201"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_182:-0.422,0.568,-27.193]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            }
        }
    },
    ["7769202"] = {},
    ["7769203"] = {},
    ["7769204"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19098:9952.953,-314.532,4432.876]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    }
}
