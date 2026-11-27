require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713618Trigger = class("Q7713618Trigger", GadgetActorProxy)
Q7713618Trigger.defaultAlias = "Q7713618Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713618Trigger:OnPostDataPrepare()
    print("Q7713618Trigger - OnPostDataPrepare")
    this = self
end

function Q7713618Trigger:OnPostComponentPrepare()
    print("Q7713618Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(23, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713618Trigger:TriggerIn()
    print("Q7713618Trigger - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713618, nil)
    actorUtils.FinishQuestWithParam({false}, {7713618})
    this:DestroySelf()
end

function Q7713618Trigger:PreTriggerIn()
    print("Q7713618Trigger - PreTriggerIn")
end

function Q7713618Trigger:LightUpTriggerIn()
    print("Q7713618Trigger - LightUpTriggerIn")
end

function Q7713618Trigger:TriggerOut()
    print("Q7713618Trigger - TriggerOut")
end

return Q7713618Trigger
