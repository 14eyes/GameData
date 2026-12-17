main_id = 77262
local tbl = {}
local n = 7726202
local v = 7726203
local n2 = 7726204
local n3 = 7726205
local n4 = 7726209
local n5 = 7726206
local n6 = 7726207
local n7 = 7726208
tbl[1] = 7726201
tbl[2] = n
tbl[3] = v
tbl[4] = n2
tbl[5] = n3
tbl[6] = n4
tbl[7] = n5
tbl[8] = n6
tbl[9] = n7
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}

local tbl2 = {
    ["7726201"] = {},
    ["7726202"] = {},
    ["7726203"] = {},
    ["7726204"] = {},
    ["7726205"] = {},
    ["7726206"] = {},
    ["7726207"] = {},
    ["7726208"] = {}
}

local tbl3 = {}
local quest_var = {}
local n8 = 0
local n9 = 0
local n10 = 0
local n11 = 0
quest_var[1] = 1
quest_var[2] = n8
quest_var[3] = n9
quest_var[4] = n10
quest_var[5] = n11
tbl3.quest_var = quest_var
tbl2["7726209"] = tbl3
rewind_data = tbl2

quest_data = {
    ["7726201"] = {},
    ["7726202"] = {},
    ["7726203"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 17532,
                alias = "Npc17532",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200114:9607.826,384.888,6465.600,0.127,333.939,359.762]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 7437,
                alias = "Npc7437",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 7438,
                alias = "Npc7438",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 7439,
                alias = "Npc7439",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1341,
                alias = "Npc1341",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200145:9609.968,384.888,6467.962,0.000,184.041,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            }
        },
        transmit_points_enter_dungeon = {{point_id = 1, dungeon_id = 1372, pos = "[20405_2:7961.566,197.000,7584.560,0.000,226.953,0.000]"}}
    },
    ["7726204"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 17532,
                alias = "Npc17532",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200114:9607.826,384.888,6465.600,0.127,333.939,359.762]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 7437,
                alias = "Npc7437",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 7438,
                alias = "Npc7438",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 7439,
                alias = "Npc7439",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1341,
                alias = "Npc1341",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200145:9609.968,384.888,6467.962,0.000,184.041,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            },
            {
                id = 14235,
                alias = "Npc14235",
                script = "Actor/Npc/TempNPC",
                pos = "[20405_1:7959.694,197.000,7581.058]",
                scene_id = 20405,
                room_id = 0,
                data_index = 7
            }
        }
    },
    ["7726205"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 17532,
                alias = "Npc17532",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200114:9607.826,384.888,6465.600,0.127,333.939,359.762]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 7437,
                alias = "Npc7437",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 7438,
                alias = "Npc7438",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 7439,
                alias = "Npc7439",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1341,
                alias = "Npc1341",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200145:9609.968,384.888,6467.962,0.000,184.041,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            }
        }
    },
    ["7726206"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 17532,
                alias = "Npc17532",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200114:9607.826,384.888,6465.600,0.127,333.939,359.762]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 7437,
                alias = "Npc7437",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 7438,
                alias = "Npc7438",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 7439,
                alias = "Npc7439",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1341,
                alias = "Npc1341",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200145:9609.968,384.888,6467.962,0.000,184.041,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            }
        }
    },
    ["7726207"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 17532,
                alias = "Npc17532",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200114:9607.826,384.888,6465.600,0.127,333.939,359.762]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 7437,
                alias = "Npc7437",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 7438,
                alias = "Npc7438",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 7439,
                alias = "Npc7439",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1341,
                alias = "Npc1341",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200145:9609.968,384.888,6467.962,0.000,184.041,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            },
            {
                id = 14235,
                alias = "Npc14235",
                script = "Actor/Npc/TempNPC",
                pos = "[20405_1:7959.694,197.000,7581.058]",
                scene_id = 20405,
                room_id = 0,
                data_index = 7
            }
        }
    },
    ["7726208"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200144:9609.873,384.888,6466.769,0.000,8.586,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 17532,
                alias = "Npc17532",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200114:9607.826,384.888,6465.600,0.127,333.939,359.762]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 7437,
                alias = "Npc7437",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 7438,
                alias = "Npc7438",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 7439,
                alias = "Npc7439",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1341,
                alias = "Npc1341",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200145:9609.968,384.888,6467.962,0.000,184.041,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            }
        },
        transmit_points = {{point_id = 1, scene_id = 3, pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]"}}
    },
    ["7726209"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 1
            },
            {
                id = 17532,
                alias = "Npc17532",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200114:9607.826,384.888,6465.600,0.127,333.939,359.762]",
                scene_id = 3,
                room_id = 0,
                data_index = 2
            },
            {
                id = 7437,
                alias = "Npc7437",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 3
            },
            {
                id = 7438,
                alias = "Npc7438",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 4
            },
            {
                id = 7439,
                alias = "Npc7439",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200116:9607.146,384.888,6466.928,0.000,157.749,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1341,
                alias = "Npc1341",
                script = "Actor/Npc/TempNPC",
                pos = "[3_371200145:9609.968,384.888,6467.962,0.000,184.041,0.000]",
                scene_id = 3,
                room_id = 0,
                data_index = 6
            },
            {
                id = 14235,
                alias = "Npc14235",
                script = "Actor/Npc/TempNPC",
                pos = "[20405_1:7959.694,197.000,7581.058]",
                scene_id = 20405,
                room_id = 0,
                data_index = 7
            }
        }
    }
}
