require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7727401Trigger = class("Q7727401Trigger", GadgetActorProxy)
Q7727401Trigger.defaultAlias = "Q7727401Trigger"
local Q77274ClientConfig = require("Quest/Client/Q77274ClientConfig")

local this
local subIDs = Q77274ClientConfig.SubIDs
local points = Q77274ClientConfig.Points

function Q7727401Trigger:OnPostDataPrepare()
    print("Q7727401Trigger - OnPostDataPrepare")
    this = self
end

function Q7727401Trigger:OnPostComponentPrepare()
    print("Q7727401Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77274)
end

function Q7727401Trigger:TriggerIn()
    print("Q7727401Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7727401})
    this:DestroySelf()
end

function Q7727401Trigger:PreTriggerIn()
    print("Q7727401Trigger - PreTriggerIn")
end

function Q7727401Trigger:LightUpTriggerIn()
    print("Q7727401Trigger - LightUpTriggerIn")
end

function Q7727401Trigger:TriggerOut()
    print("Q7727401Trigger - TriggerOut")
end

return Q7727401Trigger
