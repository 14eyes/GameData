require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7727301Trigger = class("Q7727301Trigger", GadgetActorProxy)
Q7727301Trigger.defaultAlias = "Q7727301Trigger"
local Q77273ClientConfig = require("Quest/Client/Q77273ClientConfig")

local this
local subIDs = Q77273ClientConfig.SubIDs
local points = Q77273ClientConfig.Points

function Q7727301Trigger:OnPostDataPrepare()
    print("Q7727301Trigger - OnPostDataPrepare")
    this = self
end

function Q7727301Trigger:OnPostComponentPrepare()
    print("Q7727301Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77273)
end

function Q7727301Trigger:TriggerIn()
    print("Q7727301Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7727301})
    this:DestroySelf()
end

function Q7727301Trigger:PreTriggerIn()
    print("Q7727301Trigger - PreTriggerIn")
end

function Q7727301Trigger:LightUpTriggerIn()
    print("Q7727301Trigger - LightUpTriggerIn")
end

function Q7727301Trigger:TriggerOut()
    print("Q7727301Trigger - TriggerOut")
end

return Q7727301Trigger
