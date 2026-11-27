require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713565Trigger = class("Q7713565Trigger", GadgetActorProxy)
Q7713565Trigger.defaultAlias = "Q7713565Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713565Trigger:OnPostDataPrepare()
    print("Q7713565Trigger - OnPostDataPrepare")
    this = self
end

function Q7713565Trigger:OnPostComponentPrepare()
    print("Q7713565Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713565Trigger:TriggerIn()
    print("Q7713565Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713565)
    this:DestroySelf()
end

function Q7713565Trigger:PreTriggerIn()
    print("Q7713565Trigger - PreTriggerIn")
end

function Q7713565Trigger:LightUpTriggerIn()
    print("Q7713565Trigger - LightUpTriggerIn")
end

function Q7713565Trigger:TriggerOut()
    print("Q7713565Trigger - TriggerOut")
end

return Q7713565Trigger
