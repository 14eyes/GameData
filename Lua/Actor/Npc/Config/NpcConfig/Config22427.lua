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
local Config22427 = {}
local data = {NpcId = "22427", Alias = "Npc22427"}
local explicitNameData = {}
local nameDatas = {}
local tbl = {nameStr = "NPC_EXPNAME_22427", priority = 0, isBanDaily = false, validQuestIds = {77118}}
local conditions = {}
local v = {}
local tbl2 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 1}
local paramList = {}
local n = 0
paramList[1] = 7711803
paramList[2] = n
tbl2.paramList = paramList
local tbl3 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 1}
local paramList2 = {}
local n2 = 3
paramList2[1] = 7711801
paramList2[2] = n2
tbl3.paramList = paramList2
v[1] = tbl2
v[2] = tbl3
conditions[1] = v
tbl.conditions = conditions

local tbl4 = {
    nameStr = "NPC_EXPNAME_22427_1",
    priority = 0,
    hideInBillboard = true,
    isBanDaily = false,
    validQuestIds = {77118}
}

local conditions2 = {}
local tbl5 = {}
local tbl6 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 1}
local paramList3 = {}
local n3 = 2
paramList3[1] = 7711801
paramList3[2] = n3
tbl6.paramList = paramList3
tbl5[1] = tbl6
conditions2[1] = tbl5
tbl4.conditions = conditions2
nameDatas[1] = tbl
nameDatas[2] = tbl4
explicitNameData.nameDatas = nameDatas
data.ExplicitNameData = explicitNameData
Config22427.Data = data
return Config22427
