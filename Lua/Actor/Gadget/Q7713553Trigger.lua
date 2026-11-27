require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713553Trigger = class("Q7713553Trigger", GadgetActorProxy)
Q7713553Trigger.defaultAlias = "Q7713553Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713553Trigger:OnPostDataPrepare()
    print("Q7713553Trigger - OnPostDataPrepare")
    this = self
end

function Q7713553Trigger:OnPostComponentPrepare()
    print("Q7713553Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713553Trigger:TriggerIn()
    print("Q7713553Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713553)
    this:DestroySelf()
end

function Q7713553Trigger:PreTriggerIn()
    print("Q7713553Trigger - PreTriggerIn")
end

function Q7713553Trigger:LightUpTriggerIn()
    print("Q7713553Trigger - LightUpTriggerIn")
end

function Q7713553Trigger:TriggerOut()
    print("Q7713553Trigger - TriggerOut")
end

return Q7713553Trigger
