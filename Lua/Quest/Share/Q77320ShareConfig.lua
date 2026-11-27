main_id = 77320
local tbl = {}
local n = 7732002
tbl[1] = 7732001
tbl[2] = n
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}

rewind_data = {
    ["7732001"] = {},
    ["7732002"] = {
        npcs = {
            {
                id = 22994,
                alias = "Npc22994",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19872:10165.870,165.922,3773.188,0.000,279.816,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    }
}

quest_data = {
    ["7732001"] = {
        npcs = {
            {
                id = 22994,
                alias = "Npc22994",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19872:10165.870,165.922,3773.188,0.000,279.816,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["7732002"] = {}
}
