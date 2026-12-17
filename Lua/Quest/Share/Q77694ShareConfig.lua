main_id = 77694
local tbl = {}
local n = 7769402
tbl[1] = 7769401
tbl[2] = n
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7769401"] = {}, ["7769402"] = {}}

quest_data = {
    ["7769401"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_184:-40.797,0.578,-1.027]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_19099:9680.877,398.854,6583.870]"}}
    },
    ["7769402"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19099:9680.877,398.854,6583.870]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    }
}
