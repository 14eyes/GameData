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

return {
    Data = {
        NpcId = "3738",
        Alias = "Npc3738",
        DailyScheduleData = {
            {
                bornConfigId = 723738000,
                condition = {sceneId = 0, priority = 0},
                actionPoints = {
                    {
                        dummypoint = {pos = {x = 10042.09, y = -300.4931, z = 4525.642}, rot = {x = 0, y = 174.9709, z = 0}},
                        action = generalPattern.Patrol
                    },
                    {
                        dummypoint = {pos = {x = 10049.93, y = -300.4931, z = 4516.617}, rot = {x = 0, y = 137.5669, z = 0}},
                        action = generalPattern.Patrol
                    },
                    {
                        dummypoint = {pos = {x = 10061.7, y = -300.493, z = 4504.639}, rot = {x = 0, y = 94.85761, z = 0}},
                        action = generalPattern.Patrol
                    },
                    {
                        dummypoint = {pos = {x = 10088.84, y = -300.493, z = 4504.61}, rot = {x = 0, y = 9.753969, z = 0}},
                        action = generalPattern.Patrol
                    },
                    {
                        dummypoint = {pos = {x = 10089.4, y = -300.4931, z = 4508.591}, rot = {x = 0, y = 270.4669, z = 0}},
                        action = generalPattern.Patrol
                    },
                    {
                        dummypoint = {pos = {x = 10063.94, y = -300.4931, z = 4508.441}, rot = {x = 0, y = 313.5509, z = 0}},
                        action = generalPattern.Patrol
                    },
                    {
                        dummypoint = {pos = {x = 10045.53, y = -300.4931, z = 4526.857}, rot = {x = 0, y = 0, z = 0}},
                        action = generalPattern.Patrol
                    },
                    {
                        dummypoint = {pos = {x = 10045.14, y = -300.4931, z = 4537.962}, rot = {x = 0, y = 264.1243, z = 0}},
                        action = generalPattern.Patrol
                    },
                    {
                        dummypoint = {pos = {x = 10042.06, y = -300.4931, z = 4537.984}, rot = {x = 0, y = 178.314, z = 0}},
                        action = generalPattern.Patrol
                    }
                }
            }
        }
    }
}
