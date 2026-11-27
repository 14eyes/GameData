require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7727501Trigger = class("Q7727501Trigger", GadgetActorProxy)
Q7727501Trigger.defaultAlias = "Q7727501Trigger"
local Q77275ClientConfig = require("Quest/Client/Q77275ClientConfig")

local this
local subIDs = Q77275ClientConfig.SubIDs
local points = Q77275ClientConfig.Points

function Q7727501Trigger:OnPostDataPrepare()
    print("Q7727501Trigger - OnPostDataPrepare")
    this = self
end

function Q7727501Trigger:OnPostComponentPrepare()
    print("Q7727501Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77275)
end

function Q7727501Trigger:TriggerIn()
    print("Q7727501Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7727501})
    this:DestroySelf()
end

function Q7727501Trigger:PreTriggerIn()
    print("Q7727501Trigger - PreTriggerIn")
end

function Q7727501Trigger:LightUpTriggerIn()
    print("Q7727501Trigger - LightUpTriggerIn")
end

function Q7727501Trigger:TriggerOut()
    print("Q7727501Trigger - TriggerOut")
end

return Q7727501Trigger
