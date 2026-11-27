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
local Config3210 = {}
local data = {NpcId = "3210", Alias = "Npc3210"}
local dailyScheduleData = {refreshDailyActionImmediately = true}

local tbl = {
    bornConfigId = 543210000,
    condition = {sceneId = 1202, priority = 0},
    conditionGrp = {{{_type_ = LuaVirtualType.NpcActionDayNightCondition, daily = dailyCondition.AllDay}}},
    actionPoints = {
        {
            dummypoint = {pos = {x = -10.74469, y = 2.036259, z = -10.57505}, rot = {x = 0, y = 197.9555, z = 0}},
            freestyle = 1130,
            lookAtType = focusToPlayerType.Default,
            reactOnCollide = reactEnableType.Ignore,
            reactOnBodyLang = reactEnableType.Ignore,
            action = generalPattern.Stand
        }
    }
}

local v = {bornConfigId = 543210000, condition = {sceneId = 0, priority = 1}}
local conditionGrp = {}
local tbl2 = {}
local tbl3 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 43}
local paramList = {}
local n = 5352001
local n2 = 1
paramList[1] = 5352
paramList[2] = n
paramList[3] = n2
tbl3.paramList = paramList
tbl2[1] = tbl3
conditionGrp[1] = tbl2
v.conditionGrp = conditionGrp
v.actionPoints = {{action = generalPattern.Hide}}
dailyScheduleData[1] = tbl
dailyScheduleData[2] = v
data.DailyScheduleData = dailyScheduleData
local explicitNameData = {}
local nameDatas = {}
local tbl4 = {nameStr = "NPC_EXPNAME_3210", priority = 0, hideInBillboard = true}
local conditions = {}
local tbl5 = {}
local tbl6 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 1}
local paramList2 = {}
local n3 = 2
paramList2[1] = 7154601
paramList2[2] = n3
tbl6.paramList = paramList2
tbl5[1] = tbl6
conditions[1] = tbl5
tbl4.conditions = conditions
nameDatas[1] = tbl4
explicitNameData.nameDatas = nameDatas
data.ExplicitNameData = explicitNameData
Config3210.Data = data
return Config3210
