local Q77261ClientConfig = {
    MainID = 77261,
    ActorAlias = "77261",
    SubIDs = {q7726101 = 7726101, q7726102 = 7726102, q7726103 = 7726103, q7726104 = 7726104, q7726105 = 7726105},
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
        Npc1033 = {
            id = 1033,
            alias = "Npc1033",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc1090 = {
            id = 1090,
            alias = "Npc1090",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc3719 = {
            id = 3719,
            alias = "Npc3719",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc17848 = {
            id = 17848,
            alias = "Npc17848",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        }
    },
    Points = {
        _Q77261TriggerPoint_ = {pos = {x = 112.798, y = 10.517, z = 107.188}, rot = {x = 0.0, y = 20.212, z = 0.0}},
        _Q77261Trigger_2Point_ = {pos = {x = 84.1302, y = 10, z = 91.7885}, rot = {x = 0, y = 0, z = 0}},
        _Q77261Trigger_1Point_ = {pos = {x = 101.1744, y = 13.40753, z = 107.7222}, rot = {x = 0, y = 0, z = 0}}
    }
}

local datas = {
    InstanceIDList = {"10010"},
    NarratorWithId_7726101 = {narratorId = 7726101, tag = "StoryInMainPage", startCheckPause = true, resumeReminder = -1}
}

local questOrphanNpcPlaceList = {}
local n = 11640002
local v = 11640003
questOrphanNpcPlaceList[1] = 11640001
questOrphanNpcPlaceList[2] = n
questOrphanNpcPlaceList[3] = v
datas.QuestOrphanNpcPlaceList = questOrphanNpcPlaceList
Q77261ClientConfig.Datas = datas
return Q77261ClientConfig
