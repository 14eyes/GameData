require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713557Trigger = class("Q7713557Trigger", GadgetActorProxy)
Q7713557Trigger.defaultAlias = "Q7713557Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713557Trigger:OnPostDataPrepare()
    print("Q7713557Trigger - OnPostDataPrepare")
    this = self
end

function Q7713557Trigger:OnPostComponentPrepare()
    print("Q7713557Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(7, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713557Trigger:TriggerIn()
    print("Q7713557Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713557)
    this:DestroySelf()
end

function Q7713557Trigger:PreTriggerIn()
    print("Q7713557Trigger - PreTriggerIn")
end

function Q7713557Trigger:LightUpTriggerIn()
    print("Q7713557Trigger - LightUpTriggerIn")
end

function Q7713557Trigger:TriggerOut()
    print("Q7713557Trigger - TriggerOut")
end

return Q7713557Trigger
