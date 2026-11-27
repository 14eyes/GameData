require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713630Trigger = class("Q7713630Trigger", GadgetActorProxy)
Q7713630Trigger.defaultAlias = "Q7713630Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713630Trigger:OnPostDataPrepare()
    print("Q7713630Trigger - OnPostDataPrepare")
    this = self
end

function Q7713630Trigger:OnPostComponentPrepare()
    print("Q7713630Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713630Trigger:TriggerIn()
    print("Q7713630Trigger - TriggerIn")
    actorMgr:GetActor("77136"):EnterSceneLookCamera({x = 10876.34, y = -55.977, z = 4226.707}, 0, 4, true, false)
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713630, nil)
    actorUtils.FinishQuestID(false, 7713630)
    this:DestroySelf()
end

function Q7713630Trigger:PreTriggerIn()
    print("Q7713630Trigger - PreTriggerIn")
end

function Q7713630Trigger:LightUpTriggerIn()
    print("Q7713630Trigger - LightUpTriggerIn")
end

function Q7713630Trigger:TriggerOut()
    print("Q7713630Trigger - TriggerOut")
end

return Q7713630Trigger
