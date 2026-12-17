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
local Config31832 = {}

local data = {
    NpcId = "31832",
    Alias = "Npc31832",
    DailyScheduleData = {
        {
            bornConfigId = 733183200,
            condition = {sceneId = 0, priority = 0},
            actionPoints = {
                {
                    dummypoint = {pos = {x = -1532.662, y = 203.4592, z = 9876.184}, rot = {x = 0, y = 359.7635, z = 0}},
                    freestyle = 1240,
                    disableBlink = false,
                    lookAtType = focusToPlayerType.Ignore,
                    reactOnCollide = reactEnableType.Ignore,
                    reactOnBodyLang = reactEnableType.Ignore,
                    action = generalPattern.Stand
                }
            }
        }
    }
}

local titleDataNew = {}
local titleDatas = {}
local tbl = {titleStr = "NPC_TITLE_31832", priority = 1}
local conditions = {}
local v = {}
local tbl2 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 43}
local paramList = {}
local n = 2053005
local n2 = 1
paramList[1] = 2053
paramList[2] = n
paramList[3] = n2
tbl2.paramList = paramList
local tbl3 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 170}
local paramList2 = {}
local n3 = 218
local n4 = 1
paramList2[1] = 3
paramList2[2] = n3
paramList2[3] = n4
tbl3.paramList = paramList2
v[1] = tbl2
v[2] = tbl3
conditions[1] = v
tbl.conditions = conditions
titleDatas[1] = tbl
titleDataNew.titleDatas = titleDatas
data.TitleDataNew = titleDataNew
Config31832.Data = data
return Config31832
