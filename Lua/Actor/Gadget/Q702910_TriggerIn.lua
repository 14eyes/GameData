require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702910_TriggerIn = class("Q702910_TriggerIn", GadgetActorProxy)
Q702910_TriggerIn.defaultAlias = "Q702910_TriggerIn"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702910_TriggerIn:OnPostDataPrepare()
    print("Q702910_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702910_TriggerIn:OnPostComponentPrepare()
    print("Q702910_TriggerIn - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(40, 100, 30, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702910_TriggerIn:TriggerIn()
    print("Q702910_TriggerIn - TriggerIn")
    actorMgr:GetActor("7029"):QuestNarratorTask(datas.NarratorWithId_Q702919, function(arg1)
        actorMgr:GetActor("7029"):ShowBlackScreenWithDialogText(3, 5, 1, function(arg1)
            actorUtils.FinishQuestWithParam({false}, {702919})
        end, nil, nil, 0, true, true)
    end)

    this:DestroySelf()
end

function Q702910_TriggerIn:PreTriggerIn()
    print("Q702910_TriggerIn - PreTriggerIn")
end

function Q702910_TriggerIn:LightUpTriggerIn()
    print("Q702910_TriggerIn - LightUpTriggerIn")
end

function Q702910_TriggerIn:TriggerOut()
    print("Q702910_TriggerIn - TriggerOut")
end

return Q702910_TriggerIn
