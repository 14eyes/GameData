require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713502Trigger = class("Q7713502Trigger", GadgetActorProxy)
Q7713502Trigger.defaultAlias = "Q7713502Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713502Trigger:OnPostDataPrepare()
    print("Q7713502Trigger - OnPostDataPrepare")
    this = self
end

function Q7713502Trigger:OnPostComponentPrepare()
    print("Q7713502Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713502Trigger:TriggerIn()
    print("Q7713502Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713502)
    this:DestroySelf()
end

function Q7713502Trigger:PreTriggerIn()
    print("Q7713502Trigger - PreTriggerIn")
end

function Q7713502Trigger:LightUpTriggerIn()
    print("Q7713502Trigger - LightUpTriggerIn")
end

function Q7713502Trigger:TriggerOut()
    print("Q7713502Trigger - TriggerOut")
end

return Q7713502Trigger
