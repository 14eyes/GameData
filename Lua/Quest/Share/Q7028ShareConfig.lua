main_id = 7028
local tbl = {}
local n = 702802
local v = 702803
local n2 = 702804
tbl[1] = 702801
tbl[2] = n
tbl[3] = v
tbl[4] = n2
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["702801"] = {}, ["702802"] = {}, ["702804"] = {}}

quest_data = {
    ["702801"] = {
        npcs = {
            {
                id = 17200,
                alias = "Npc17200",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_35:1602.370,409.838,2876.573,0.000,358.731,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {
            {
                point_id = 1,
                scene_id = 20374,
                pos = "[20374_142:1602.556,409.635,2873.937]",
                set_revive_point = true
            }
        }
    },
    ["702802"] = {
        npcs = {
            {
                id = 17200,
                alias = "Npc17200",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_266:1622.221,416.039,2915.900]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {
            {
                point_id = 1,
                scene_id = 20374,
                pos = "[20374_142:1602.556,409.635,2873.937]",
                set_revive_point = true
            }
        },
        transmit_points_enter_dungeon = {
            {
                point_id = 1,
                dungeon_id = 1357,
                pos = "[20390_2:491.053,267.739,610.670,0.000,180.000,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702803"] = {
        npcs = {
            {
                id = 17340,
                alias = "Npc17340",
                script = "Actor/Npc/TempNPC",
                pos = "[20390_2:491.053,267.739,610.670,0.000,180.000,0.000]",
                scene_id = 20390,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["702804"] = {
        npcs = {
            {
                id = 17200,
                alias = "Npc17200",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_151:1599.534,409.572,2878.577,0.000,156.542,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {
            {
                point_id = 1,
                scene_id = 20374,
                pos = "[20374_142:1602.556,409.635,2873.937]",
                set_revive_point = true
            }
        },
        transmit_points_enter_dungeon = {
            {
                point_id = 1,
                dungeon_id = 1345,
                pos = "[20374_151:1599.534,409.572,2878.577,0.000,156.542,0.000]",
                set_revive_point = true
            }
        }
    }
}
