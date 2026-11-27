require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713558Trigger = class("Q7713558Trigger", GadgetActorProxy)
Q7713558Trigger.defaultAlias = "Q7713558Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713558Trigger:OnPostDataPrepare()
    print("Q7713558Trigger - OnPostDataPrepare")
    this = self
end

function Q7713558Trigger:OnPostComponentPrepare()
    print("Q7713558Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713558Trigger:TriggerIn()
    print("Q7713558Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713558)
    this:DestroySelf()
end

function Q7713558Trigger:PreTriggerIn()
    print("Q7713558Trigger - PreTriggerIn")
end

function Q7713558Trigger:LightUpTriggerIn()
    print("Q7713558Trigger - LightUpTriggerIn")
end

function Q7713558Trigger:TriggerOut()
    print("Q7713558Trigger - TriggerOut")
end

return Q7713558Trigger
