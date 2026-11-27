require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713622Trigger = class("Q7713622Trigger", GadgetActorProxy)
Q7713622Trigger.defaultAlias = "Q7713622Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713622Trigger:OnPostDataPrepare()
    print("Q7713622Trigger - OnPostDataPrepare")
    this = self
end

function Q7713622Trigger:OnPostComponentPrepare()
    print("Q7713622Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713622Trigger:TriggerIn()
    print("Q7713622Trigger - TriggerIn")
    actorMgr:GetActor("77136"):EnterSceneLookCamera({x = 10774.62, y = -50.16, z = 4069.869}, 0, 5, true, false)
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713622, nil)
    this:DestroySelf()
end

function Q7713622Trigger:PreTriggerIn()
    print("Q7713622Trigger - PreTriggerIn")
end

function Q7713622Trigger:LightUpTriggerIn()
    print("Q7713622Trigger - LightUpTriggerIn")
end

function Q7713622Trigger:TriggerOut()
    print("Q7713622Trigger - TriggerOut")
end

return Q7713622Trigger
