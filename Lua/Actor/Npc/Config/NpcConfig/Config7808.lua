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
local Config7808 = {}
local data = {NpcId = "7808", Alias = "Npc7808"}
local dailyScheduleData = {refreshDailyActionImmediately = true}

local tbl = {
    bornConfigId = 717808000,
    condition = {sceneId = 0, priority = 0},
    actionPoints = {
        {
            dummypoint = {pos = {x = -6.7, y = -0.1, z = -13.6}, rot = {x = 0, y = 0, z = 0}},
            freestyle = 1201,
            lookAtType = focusToPlayerType.Default,
            reactOnCollide = reactEnableType.Default,
            reactOnBodyLang = reactEnableType.Default,
            action = generalPattern.Stand
        }
    }
}

local v = {transTeleport = true, bornConfigId = 717808000, condition = {sceneId = 0, priority = 1}}
local conditionGrp = {}
local tbl2 = {}
local tbl3 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 161}
local paramList = {}
local n = 1
local n2 = 4
local n3 = 0
paramList[1] = 400710001
paramList[2] = n
paramList[3] = n2
paramList[4] = n3
tbl3.paramList = paramList
tbl2[1] = tbl3
conditionGrp[1] = tbl2
v.conditionGrp = conditionGrp

v.actionPoints = {
    {
        dummypoint = {pos = {x = -31.90296, y = 0.5713987, z = -6.273845}, rot = {x = 0, y = 180, z = 0}},
        lookAtType = focusToPlayerType.Default,
        reactOnCollide = reactEnableType.Default,
        reactOnBodyLang = reactEnableType.Default,
        action = generalPattern.Stand
    }
}

dailyScheduleData[1] = tbl
dailyScheduleData[2] = v
data.DailyScheduleData = dailyScheduleData
data.TitleData = {titleDatas = {{titleStr = "NPC_TITLE_7808", priority = 0}}}
local billboardMarkData = {}
local markDatas = {}

local tbl4 = {
    icon = "UI_NPCTopIcon_ReputationSnezQuest",
    priority = 0,
    isBanDaily = false,
    validQuestIds = {77664}
}

local conditions = {}
local tbl5 = {}
local tbl6 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 44}
local paramList2 = {}
local n4 = 1
paramList2[1] = 701701
paramList2[2] = n4
tbl6.paramList = paramList2
tbl5[1] = tbl6
conditions[1] = tbl5
tbl4.conditions = conditions
markDatas[1] = tbl4
billboardMarkData.markDatas = markDatas
data.BillboardMarkData = billboardMarkData
Config7808.Data = data
return Config7808
