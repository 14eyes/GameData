require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7727701Trigger = class("Q7727701Trigger", GadgetActorProxy)
Q7727701Trigger.defaultAlias = "Q7727701Trigger"
local Q77277ClientConfig = require("Quest/Client/Q77277ClientConfig")

local this
local subIDs = Q77277ClientConfig.SubIDs
local points = Q77277ClientConfig.Points

function Q7727701Trigger:OnPostDataPrepare()
    print("Q7727701Trigger - OnPostDataPrepare")
    this = self
end

function Q7727701Trigger:OnPostComponentPrepare()
    print("Q7727701Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77277)
end

function Q7727701Trigger:TriggerIn()
    print("Q7727701Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7727701})
    this:DestroySelf()
end

function Q7727701Trigger:PreTriggerIn()
    print("Q7727701Trigger - PreTriggerIn")
end

function Q7727701Trigger:LightUpTriggerIn()
    print("Q7727701Trigger - LightUpTriggerIn")
end

function Q7727701Trigger:TriggerOut()
    print("Q7727701Trigger - TriggerOut")
end

return Q7727701Trigger
