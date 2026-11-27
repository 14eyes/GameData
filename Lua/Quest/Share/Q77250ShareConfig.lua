main_id = 77250
local tbl = {}
local n = 7725002
tbl[1] = 7725001
tbl[2] = n
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7725001"] = {}, ["7725002"] = {}}

quest_data = {
    ["7725001"] = {
        npcs = {
            {
                id = 22441,
                alias = "Npc22441",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18753:9978.688,-315.426,4451.910,0.000,236.084,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7725002"] = {
        npcs = {
            {
                id = 22442,
                alias = "Npc22442",
                script = "Actor/Npc/TempNPC",
                pos = "[3_18752:10069.940,-294.708,4537.679,0.000,183.654,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {{point_id = 4, scene_id = 3, pos = "[3_19401:9566.332,-332.844,4304.629,0.000,65.870,0.000]"}}
    }
}
