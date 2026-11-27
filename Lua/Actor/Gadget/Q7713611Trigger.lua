require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713611Trigger = class("Q7713611Trigger", GadgetActorProxy)
Q7713611Trigger.defaultAlias = "Q7713611Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713611Trigger:OnPostDataPrepare()
    print("Q7713611Trigger - OnPostDataPrepare")
    this = self
end

function Q7713611Trigger:OnPostComponentPrepare()
    print("Q7713611Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(7, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713611Trigger:TriggerIn()
    print("Q7713611Trigger - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713611, nil)
    actorUtils.FinishQuestWithParam({false}, {7713611})
    this:DestroySelf()
end

function Q7713611Trigger:PreTriggerIn()
    print("Q7713611Trigger - PreTriggerIn")
end

function Q7713611Trigger:LightUpTriggerIn()
    print("Q7713611Trigger - LightUpTriggerIn")
end

function Q7713611Trigger:TriggerOut()
    print("Q7713611Trigger - TriggerOut")
end

return Q7713611Trigger
