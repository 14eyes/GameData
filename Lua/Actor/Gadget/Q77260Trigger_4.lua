require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77260Trigger_4 = class("Q77260Trigger_4", GadgetActorProxy)
Q77260Trigger_4.defaultAlias = "Q77260Trigger_4"
local Q77260ClientConfig = require("Quest/Client/Q77260ClientConfig")

local this
local subIDs = Q77260ClientConfig.SubIDs
local datas = Q77260ClientConfig.Datas
local npcs = Q77260ClientConfig.Npcs
local points = Q77260ClientConfig.Points

function Q77260Trigger_4:OnPostDataPrepare()
    print("Q77260Trigger_4 - OnPostDataPrepare")
    this = self
end

function Q77260Trigger_4:OnPostComponentPrepare()
    print("Q77260Trigger_4 - OnPostComponentPrepare")
    this:AddComponentTrigger(18, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77260)
end

function Q77260Trigger_4:TriggerIn()
    print("Q77260Trigger_4 - TriggerIn")
    actorMgr:GetActor("77260"):QuestNarratorTask(datas.NarratorWithId_7726004, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7726012})
        this:DestroySelf()
    end)
end

function Q77260Trigger_4:PreTriggerIn()
    print("Q77260Trigger_4 - PreTriggerIn")
end

function Q77260Trigger_4:LightUpTriggerIn()
    print("Q77260Trigger_4 - LightUpTriggerIn")
end

function Q77260Trigger_4:TriggerOut()
    print("Q77260Trigger_4 - TriggerOut")
end

return Q77260Trigger_4
