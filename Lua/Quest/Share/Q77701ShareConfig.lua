main_id = 77701
local tbl = {}
local n = 7770102
tbl[1] = 7770101
tbl[2] = n
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7770101"] = {}, ["7770102"] = {}}

quest_data = {
    ["7770101"] = {
        npcs = {
            {
                id = 17837,
                alias = "Npc17837",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200187:9625.629,395.007,6662.402]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_371200186:9940.216,411.597,6662.481,0.000,32.100,0.000]"}}
    },
    ["7770102"] = {
        npcs = {
            {
                id = 31725,
                alias = "Npc31725",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200186:9940.216,411.597,6662.481,0.000,32.100,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 7463,
                alias = "Npc7463",
                script = "Actor/Npc/NpcFSMBehaviour",
                pos = "[3_371200186:9940.216,411.597,6662.481,0.000,32.100,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            }
        }
    }
}
