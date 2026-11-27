require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7727601Trigger = class("Q7727601Trigger", GadgetActorProxy)
Q7727601Trigger.defaultAlias = "Q7727601Trigger"
local Q77276ClientConfig = require("Quest/Client/Q77276ClientConfig")

local this
local subIDs = Q77276ClientConfig.SubIDs
local points = Q77276ClientConfig.Points

function Q7727601Trigger:OnPostDataPrepare()
    print("Q7727601Trigger - OnPostDataPrepare")
    this = self
end

function Q7727601Trigger:OnPostComponentPrepare()
    print("Q7727601Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77276)
end

function Q7727601Trigger:TriggerIn()
    print("Q7727601Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7727601})
    this:DestroySelf()
end

function Q7727601Trigger:PreTriggerIn()
    print("Q7727601Trigger - PreTriggerIn")
end

function Q7727601Trigger:LightUpTriggerIn()
    print("Q7727601Trigger - LightUpTriggerIn")
end

function Q7727601Trigger:TriggerOut()
    print("Q7727601Trigger - TriggerOut")
end

return Q7727601Trigger
