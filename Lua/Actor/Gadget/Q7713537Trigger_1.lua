require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713537Trigger_1 = class("Q7713537Trigger_1", GadgetActorProxy)
Q7713537Trigger_1.defaultAlias = "Q7713537Trigger_1"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713537Trigger_1:OnPostDataPrepare()
    print("Q7713537Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q7713537Trigger_1:OnPostComponentPrepare()
    print("Q7713537Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(12, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713537Trigger_1:TriggerIn()
    print("Q7713537Trigger_1 - TriggerIn")
    actorMgr:GetActor("77135"):QuestNarratorTask(datas.NarratorWithId_7713537, nil)
    this:DestroySelf()
end

function Q7713537Trigger_1:PreTriggerIn()
    print("Q7713537Trigger_1 - PreTriggerIn")
end

function Q7713537Trigger_1:LightUpTriggerIn()
    print("Q7713537Trigger_1 - LightUpTriggerIn")
end

function Q7713537Trigger_1:TriggerOut()
    print("Q7713537Trigger_1 - TriggerOut")
end

return Q7713537Trigger_1
