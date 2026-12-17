main_id = 77263
local tbl = {}
local n = 7726302
local v = 7726303
local n2 = 7726304
tbl[1] = 7726301
tbl[2] = n
tbl[3] = v
tbl[4] = n2
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}
rewind_data = {["7726301"] = {}, ["7726302"] = {}, ["7726303"] = {}, ["7726304"] = {}}

quest_data = {
    ["7726301"] = {},
    ["7726302"] = {},
    ["7726303"] = {
        npcs = {
            {
                id = 1005,
                alias = "Paimon",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_227:15.911,-1.906,132.849,0.000,261.580,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            }
        }
    },
    ["7726304"] = {
        npcs = {
            {
                id = 1338,
                alias = "Npc1338",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_110:-10.379,6.002,10.535,0.000,309.422,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 1
            },
            {
                id = 17532,
                alias = "Npc17532",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_111:-11.931,6.002,10.895,0.000,103.693,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 2
            },
            {
                id = 1312,
                alias = "Npc1312",
                script = "Actor/Npc/TempNPC",
                pos = "[1158_112:-11.580,6.002,11.773,0.000,137.588,0.000]",
                scene_id = 1158,
                room_id = 1,
                data_index = 3
            },
            {
                id = 3533,
                alias = "Npc3533",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_229:17.855,0.062,134.297,0.000,255.993,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 4
            }
        }
    }
}
