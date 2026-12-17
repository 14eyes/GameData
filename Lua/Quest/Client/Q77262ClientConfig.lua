local Q77262ClientConfig = {
    MainID = 77262,
    ActorAlias = "77262",
    SubIDs = {
        q7726201 = 7726201,
        q7726202 = 7726202,
        q7726203 = 7726203,
        q7726204 = 7726204,
        q7726205 = 7726205,
        q7726209 = 7726209,
        q7726206 = 7726206,
        q7726207 = 7726207,
        q7726208 = 7726208
    },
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
        Npc7437 = {
            id = 7437,
            alias = "Npc7437",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc7438 = {
            id = 7438,
            alias = "Npc7438",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc7439 = {
            id = 7439,
            alias = "Npc7439",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc14235 = {
            id = 14235,
            alias = "Npc14235",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        },
        Npc1341 = {
            id = 1341,
            alias = "Npc1341",
            script = "Actor/Npc/TempNPC",
            point = {pos = {x = 0, y = 0, z = 0}, rot = {x = 0, y = 0, z = 0}}
        }
    },
    Points = {
        _Q77262Trigger_5Point_ = {pos = {x = 9607.146, y = 384.888, z = 6466.928}, rot = {x = 0.0, y = 157.749, z = 0.0}},
        _Q77262TriggerPoint_ = {pos = {x = 7959.694, y = 197.0, z = 7581.058}, rot = {x = 0.0, y = 0.0, z = 0.0}},
        _Q77262Trigger_2Point_ = {pos = {x = 7959.694, y = 197.0, z = 7581.058}, rot = {x = 0.0, y = 0.0, z = 0.0}},
        _Q77262Trigger_3Point_ = {pos = {x = 7959.694, y = 197.0, z = 7581.058}, rot = {x = 0.0, y = 0.0, z = 0.0}},
        _Q77262Trigger_1Point_ = {pos = {x = 9607.826, y = 384.888, z = 6465.6}, rot = {x = 0.127, y = 333.939, z = 359.762}},
        _Q77262Trigger_4Point_ = {pos = {x = 9607.146, y = 384.888, z = 6466.928}, rot = {x = 0.0, y = 157.749, z = 0.0}}
    }
}

local datas = {
    NarratorWithId_7726201 = {narratorId = 7726201, tag = "StoryInMainPage", startCheckPause = true, resumeReminder = -1},
    __EmbedClientConfig_8 = {
        textMapId = {"QUEST_Black_Clear"},
        useQuestLoadingPage = true,
        useWhiteScreen = false,
        loadCtxCloseDelay = 0,
        isUseQuestRelatedPoint = false
    },
    TransmitData = {
        textMapId = {"QUEST_Black_Clear"},
        textShowTime = 0,
        showBlackScreen = true,
        useWhiteScreen = false,
        disableTPAudio = false,
        loadCtxCloseDelay = 0,
        isKeepVehicle = false,
        interruptInteract = false
    }
}

local questOrphanNpcPlaceList_1 = {}
local n = 37120896
questOrphanNpcPlaceList_1[1] = 37120939
questOrphanNpcPlaceList_1[2] = n
datas.QuestOrphanNpcPlaceList_1 = questOrphanNpcPlaceList_1
Q77262ClientConfig.Datas = datas
return Q77262ClientConfig
