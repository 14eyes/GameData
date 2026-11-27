main_id = 77306
local tbl = {}
local n = 7730602
tbl[1] = 7730601
tbl[2] = n
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7730601"] = {}}

quest_data = {
    ["7730601"] = {
        npcs = {
            {
                id = 22922,
                alias = "Npc22922",
                script = "Actor/Npc/TempNPC",
                pos = "[3_19732:9839.246,-442.754,4187.736]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 22787,
                alias = "Npc22787",
                script = "Actor/Npc/TempNPC",
                pos = "[3_20122:9833.472,-442.258,4195.248]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_19569:9826.605,-441.681,4224.138,0.000,178.234,0.000]"}}
    },
    ["7730602"] = {
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_19569:9826.605,-441.681,4224.138,0.000,178.234,0.000]"}}
    }
}
