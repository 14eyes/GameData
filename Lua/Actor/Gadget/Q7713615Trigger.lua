require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713615Trigger = class("Q7713615Trigger", GadgetActorProxy)
Q7713615Trigger.defaultAlias = "Q7713615Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713615Trigger:OnPostDataPrepare()
    print("Q7713615Trigger - OnPostDataPrepare")
    this = self
end

function Q7713615Trigger:OnPostComponentPrepare()
    print("Q7713615Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713615Trigger:TriggerIn()
    print("Q7713615Trigger - TriggerIn")
end

function Q7713615Trigger:PreTriggerIn()
    print("Q7713615Trigger - PreTriggerIn")
end

function Q7713615Trigger:LightUpTriggerIn()
    print("Q7713615Trigger - LightUpTriggerIn")
end

function Q7713615Trigger:TriggerOut()
    print("Q7713615Trigger - TriggerOut")
    actorUtils.FinishQuestWithParam({false}, {7713657})
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_771361501, nil)
    this:DestroySelf()
end

return Q7713615Trigger
