require("Actor/ActorCommon")
local NpcConfigCommon = require("Actor/Npc/Config/NpcConfigCommon")

local generalPattern = NpcConfigCommon.GeneralPattern
local dailyCondition = NpcConfigCommon.DailyCondition
local questState = NpcConfigCommon.QuestState
local actionPointType = NpcConfigCommon.ActionPointType
local compareOperation = NpcConfigCommon.CompareOperation
local focusToPlayerType = NpcConfigCommon.FocusToPlayerType
local reactEnableType = NpcConfigCommon.ReactEnableType
local reactEventType = NpcConfigCommon.ReactEventType
local actorMoveType = NpcConfigCommon.ActorMoveType
local Config1054 = {}
local data = {NpcId = "1054", Alias = "Npc1054"}
local nahidaNarratorData = {}

local tbl = {
    validQuestIds = {40100},
    priority = 300,
    dialogDataList = {{dialogId = 401009916, duration = 0, intervalMin = 20, intervalMax = 30}},
    conditions = {
        {
            {
                _type_ = LuaVirtualType.NpcActionSubQuestCondition,
                subQuestId = 4010012,
                questState = questState.Finished
            },
            {
                _type_ = LuaVirtualType.NpcActionSubQuestCondition,
                subQuestId = 4010026,
                questState = questState.None
            }
        },
        {
            {
                _type_ = LuaVirtualType.NpcActionSubQuestCondition,
                subQuestId = 4010026,
                questState = questState.UnFinished
            }
        }
    }
}

local v = {
    validQuestIds = {40101},
    priority = 300,
    dialogDataList = {{dialogId = 401019910, duration = 0, intervalMin = 20, intervalMax = 30}},
    conditions = {
        {
            {
                _type_ = LuaVirtualType.NpcActionSubQuestCondition,
                subQuestId = 4010101,
                questState = questState.Finished
            },
            {
                _type_ = LuaVirtualType.NpcActionSubQuestCondition,
                subQuestId = 4010113,
                questState = questState.None
            }
        },
        {
            {
                _type_ = LuaVirtualType.NpcActionSubQuestCondition,
                subQuestId = 4010113,
                questState = questState.UnFinished
            }
        }
    }
}

local tbl2 = {
    validQuestIds = {40104},
    priority = 300,
    dialogDataList = {{dialogId = 401049906, duration = 0, intervalMin = 20, intervalMax = 30}},
    conditions = {
        {
            {
                _type_ = LuaVirtualType.NpcActionSubQuestCondition,
                subQuestId = 4010401,
                questState = questState.Finished
            },
            {
                _type_ = LuaVirtualType.NpcActionSubQuestCondition,
                subQuestId = 4010406,
                questState = questState.None
            }
        },
        {
            {
                _type_ = LuaVirtualType.NpcActionSubQuestCondition,
                subQuestId = 4010406,
                questState = questState.UnFinished
            }
        }
    }
}

local tbl3 = {
    validQuestIds = {7026},
    priority = 300,
    dialogDataList = {{dialogId = 70269929, duration = 0, intervalMin = 20, intervalMax = 30}}
}

local conditions = {}
local tbl4 = {}
local tbl5 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 1}
local paramList = {}
local n = 2
paramList[1] = 702601
paramList[2] = n
tbl5.paramList = paramList
tbl4[1] = tbl5
conditions[1] = tbl4
tbl3.conditions = conditions

local tbl6 = {
    validQuestIds = {70140},
    priority = 300,
    dialogDataList = {{dialogId = 701409913, duration = 5, intervalMin = 20, intervalMax = 30}},
    conditions = {
        {
            {
                _type_ = LuaVirtualType.NpcActionSubQuestCondition,
                subQuestId = 7014037,
                questState = questState.UnFinished
            }
        }
    }
}

nahidaNarratorData[1] = tbl
nahidaNarratorData[2] = v
nahidaNarratorData[3] = tbl2
nahidaNarratorData[4] = tbl3
nahidaNarratorData[5] = tbl6
data.NahidaNarratorData = nahidaNarratorData
Config1054.Data = data
return Config1054
