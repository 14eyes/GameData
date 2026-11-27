main_id = 77686
local tbl = {}
local n = 7768602
tbl[1] = 7768601
tbl[2] = n
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
local v = {CLIENT = {}}
local server = {}
local qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP = {}
local tbl2 = {}
local str = ""
local str2 = ""
tbl2[1] = "201162005"
tbl2[2] = str
tbl2[3] = str2
qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP[1] = tbl2
server.QUEST_EXEC_UNREGISTER_DYNAMIC_GROUP = qUEST_EXEC_UNREGISTER_DYNAMIC_GROUP
v.SERVER = server
cancel_action = v
local tbl3 = {}
local tbl4 = {}
local quest_var = {}
local n2 = 1
local n3 = 0
local n4 = 0
local n5 = 0
quest_var[1] = 0
quest_var[2] = n2
quest_var[3] = n3
quest_var[4] = n4
quest_var[5] = n5
tbl4.quest_var = quest_var
tbl3["7768601"] = tbl4
tbl3["7768602"] = {}
rewind_data = tbl3

quest_data = {
    ["7768601"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_203:-41.845,0.578,-0.635,0.000,352.626,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            }
        }
    },
    ["7768602"] = {
        npcs = {
            {
                id = 1339,
                alias = "Npc1339",
                script = "Actor/Npc/TempNPC",
                pos = "[1162_203:-41.845,0.578,-0.635,0.000,352.626,0.000]",
                scene_id = 1162,
                room_id = 1,
                data_index = 1
            }
        }
    }
}
