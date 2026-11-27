require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713602Trigger = class("Q7713602Trigger", GadgetActorProxy)
Q7713602Trigger.defaultAlias = "Q7713602Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713602Trigger:OnPostDataPrepare()
    print("Q7713602Trigger - OnPostDataPrepare")
    this = self
end

function Q7713602Trigger:OnPostComponentPrepare()
    print("Q7713602Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713602Trigger:TriggerIn()
    print("Q7713602Trigger - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713655, nil)
    actorUtils.FinishQuestWithParam({false}, {7713602})
    this:DestroySelf()
end

function Q7713602Trigger:PreTriggerIn()
    print("Q7713602Trigger - PreTriggerIn")
end

function Q7713602Trigger:LightUpTriggerIn()
    print("Q7713602Trigger - LightUpTriggerIn")
end

function Q7713602Trigger:TriggerOut()
    print("Q7713602Trigger - TriggerOut")
end

return Q7713602Trigger
