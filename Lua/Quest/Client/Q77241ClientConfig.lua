local Q77241ClientConfig = {
    MainID = 77241,
    ActorAlias = "77241",
    SubIDs = {
        q7724101 = 7724101,
        q7724119 = 7724119,
        q7724113 = 7724113,
        q7724118 = 7724118,
        q7724102 = 7724102,
        q7724114 = 7724114,
        q7724103 = 7724103,
        q7724104 = 7724104,
        q7724120 = 7724120,
        q7724121 = 7724121,
        q7724105 = 7724105,
        q7724106 = 7724106,
        q7724117 = 7724117,
        q7724107 = 7724107,
        q7724122 = 7724122,
        q7724116 = 7724116,
        q7724108 = 7724108,
        q7724109 = 7724109,
        q7724110 = 7724110,
        q7724111 = 7724111,
        q7724112 = 7724112,
        q7724115 = 7724115
    },
    Npcs = {
        Npc1338 = {
            id = 1338,
            alias = "Npc1338",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc17295 = {
            id = 17295,
            alias = "Npc17295",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc17575 = {
            id = 17575,
            alias = "Npc17575",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        }
    },
    Points = {
        _Q7724101TriggerPoint_ = {pos = {x = 105.266, y = 10.546, z = 102.249}, rot = {x = 0.0, y = 0.0, z = 0.0}},
        _Q7724118TriggerPoint_ = {pos = {x = 9652.321, y = -323.1118, z = 4370.425}, rot = {x = 0, y = 0, z = 0}},
        _Q7724103TriggerPoint_ = {pos = {x = 9143.678, y = 218.6958, z = 3444.159}, rot = {x = 0, y = 0, z = 0}},
        _Q7724106TriggerPoint_ = {pos = {x = 9652.321, y = -323.1118, z = 4370.425}, rot = {x = 0, y = 0, z = 0}},
        _Q7724122TriggerPoint_ = {pos = {x = 8907.979, y = 204.158, z = 3546.277}, rot = {x = 0.0, y = 0.0, z = 0.0}},
        _Q7724109TriggerPoint_ = {pos = {x = 9652.321, y = -323.1118, z = 4370.425}, rot = {x = 0, y = 0, z = 0}}
    }
}

local datas = {}
local instanceIDList = {}
local str = "10016"
local v = "10017"
instanceIDList[1] = "10015"
instanceIDList[2] = str
instanceIDList[3] = v
datas.InstanceIDList = instanceIDList
local instanceIDList_2 = {}
local str2 = "290006"
local str3 = "290014"
local str4 = "290015"
local str5 = "290017"
local str6 = "290018"
local str7 = "290019"
instanceIDList_2[1] = "290003"
instanceIDList_2[2] = str2
instanceIDList_2[3] = str3
instanceIDList_2[4] = str4
instanceIDList_2[5] = str5
instanceIDList_2[6] = str6
instanceIDList_2[7] = str7
datas.InstanceIDList_2 = instanceIDList_2
datas.NarratorWithId_7724107 = {narratorId = 7724107, tag = "StoryInMainPage", startCheckPause = true, resumeReminder = -1}
Q77241ClientConfig.Datas = datas
return Q77241ClientConfig
