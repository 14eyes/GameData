require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713621Trigger = class("Q7713621Trigger", GadgetActorProxy)
Q7713621Trigger.defaultAlias = "Q7713621Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713621Trigger:OnPostDataPrepare()
    print("Q7713621Trigger - OnPostDataPrepare")
    this = self
end

function Q7713621Trigger:OnPostComponentPrepare()
    print("Q7713621Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713621Trigger:TriggerIn()
    print("Q7713621Trigger - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713621, nil)
    actorUtils.FinishQuestWithParam({false}, {7713621})
    actorUtils.FinishQuestWithParam({false}, {7713618})
    this:DestroySelf()
end

function Q7713621Trigger:PreTriggerIn()
    print("Q7713621Trigger - PreTriggerIn")
end

function Q7713621Trigger:LightUpTriggerIn()
    print("Q7713621Trigger - LightUpTriggerIn")
end

function Q7713621Trigger:TriggerOut()
    print("Q7713621Trigger - TriggerOut")
end

return Q7713621Trigger
