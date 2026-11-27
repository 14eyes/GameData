require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724901Trigger = class("Q7724901Trigger", GadgetActorProxy)
Q7724901Trigger.defaultAlias = "Q7724901Trigger"
local Q77249ClientConfig = require("Quest/Client/Q77249ClientConfig")

local this
local subIDs = Q77249ClientConfig.SubIDs

function Q7724901Trigger:OnPostDataPrepare()
    print("Q7724901Trigger - OnPostDataPrepare")
    this = self
end

function Q7724901Trigger:OnPostComponentPrepare()
    print("Q7724901Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77249)
end

function Q7724901Trigger:TriggerIn()
    print("Q7724901Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7724901})
    this:DestroySelf()
end

function Q7724901Trigger:PreTriggerIn()
    print("Q7724901Trigger - PreTriggerIn")
end

function Q7724901Trigger:LightUpTriggerIn()
    print("Q7724901Trigger - LightUpTriggerIn")
end

function Q7724901Trigger:TriggerOut()
    print("Q7724901Trigger - TriggerOut")
end

return Q7724901Trigger
