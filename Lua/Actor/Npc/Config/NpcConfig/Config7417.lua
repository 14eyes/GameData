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
local Config7417 = {}

local data = {
    NpcId = "7417",
    Alias = "Npc7417",
    DailyScheduleData = {
        {
            bornConfigId = 707417000,
            condition = {sceneId = 0, priority = 0},
            actionPoints = {
                {
                    dummypoint = {pos = {x = 9623.708, y = 385.6917, z = 6443.595}, rot = {x = 0, y = 35.53657, z = 0}},
                    freestyle = 1230,
                    lookAtType = focusToPlayerType.Default,
                    reactOnCollide = reactEnableType.Default,
                    reactOnBodyLang = reactEnableType.Default,
                    action = generalPattern.Stand
                }
            }
        }
    },
    TitleData = {titleDatas = {{titleStr = "NPC_TITLE_7417", priority = 0}}}
}

local billboardMarkData = {}
local markDatas = {}
local tbl = {icon = "UI_NPCTopIcon_ReputationSnez", priority = 0, isBanDaily = false}
local validQuestIds = {}
local n = 77658
local v = 77659
local n2 = 77660
local n3 = 77661
local n4 = 77662
local n5 = 77663
validQuestIds[1] = 77657
validQuestIds[2] = n
validQuestIds[3] = v
validQuestIds[4] = n2
validQuestIds[5] = n3
validQuestIds[6] = n4
validQuestIds[7] = n5
tbl.validQuestIds = validQuestIds
local conditions = {}
local tbl2 = {}
local tbl3 = {_type_ = LuaVirtualType.NpcActionCommonCondition, condType = 1}
local paramList = {}
local n6 = 3
paramList[1] = 7765701
paramList[2] = n6
tbl3.paramList = paramList
tbl2[1] = tbl3
conditions[1] = tbl2
tbl.conditions = conditions
markDatas[1] = tbl
billboardMarkData.markDatas = markDatas
data.BillboardMarkData = billboardMarkData
Config7417.Data = data
return Config7417
