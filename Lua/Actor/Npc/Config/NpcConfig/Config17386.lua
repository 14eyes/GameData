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
local Config17386 = {}
local data = {NpcId = "17386", Alias = "Npc17386"}
local inteeData = {}
local inteeDatas = {}
local tbl = {icon = "UI_Icon_Intee_Attack", priority = 0}
local validQuestIds = {}
local n = 7033
validQuestIds[1] = 0
validQuestIds[2] = n
tbl.validQuestIds = validQuestIds
inteeDatas[1] = tbl
inteeData.inteeDatas = inteeDatas
data.InteeData = inteeData
Config17386.Data = data
return Config17386
