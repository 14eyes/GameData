local Q77259ClientConfig = {
    MainID = 77259,
    ActorAlias = "77259",
    SubIDs = {q7725901 = 7725901, q7725902 = 7725902, q7725903 = 7725903, q7725904 = 7725904, q7725905 = 7725905},
    Npcs = {
        Npc1338 = {
            id = 1338,
            alias = "Npc1338",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc17532 = {
            id = 17532,
            alias = "Npc17532",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc17598 = {
            id = 17598,
            alias = "Npc17598",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc3449 = {
            id = 3449,
            alias = "Npc3449",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        }
    },
    Points = {
        _Q77259TriggerPoint_ = {pos = {x = 9759.745, y = 450, z = 6478.655}, rot = {x = 0, y = 0, z = 0}},
        _Q77259Trigger_1Point_ = {pos = {x = 13.62416, y = 0, z = 132}, rot = {x = 0, y = 0, z = 0}},
        _Q77259Trigger_2Point_ = {pos = {x = 11.893, y = -1.906, z = 141.297}, rot = {x = 0.0, y = 80.495, z = 0.0}}
    }
}

local datas = {}
local instanceIDList_1 = {}
local str = "140026"
local v = "140027"
instanceIDList_1[1] = "140029"
instanceIDList_1[2] = str
instanceIDList_1[3] = v
datas.InstanceIDList_1 = instanceIDList_1
datas.NarratorWithId_7725901 = {narratorId = 7725901, tag = "StoryInMainPage", startCheckPause = true, resumeReminder = -1}
Q77259ClientConfig.Datas = datas
return Q77259ClientConfig
