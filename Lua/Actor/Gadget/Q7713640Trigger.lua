require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713640Trigger = class("Q7713640Trigger", GadgetActorProxy)
Q7713640Trigger.defaultAlias = "Q7713640Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713640Trigger:OnPostDataPrepare()
    print("Q7713640Trigger - OnPostDataPrepare")
    this = self
end

function Q7713640Trigger:OnPostComponentPrepare()
    print("Q7713640Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713640Trigger:TriggerIn()
    print("Q7713640Trigger - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713640, nil)
    actorUtils.FinishQuestID(false, 7713640)
    this:DestroySelf()
end

function Q7713640Trigger:PreTriggerIn()
    print("Q7713640Trigger - PreTriggerIn")
end

function Q7713640Trigger:LightUpTriggerIn()
    print("Q7713640Trigger - LightUpTriggerIn")
end

function Q7713640Trigger:TriggerOut()
    print("Q7713640Trigger - TriggerOut")
end

return Q7713640Trigger
