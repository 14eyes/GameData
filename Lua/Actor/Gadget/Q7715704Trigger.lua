require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7715704Trigger = class("Q7715704Trigger", GadgetActorProxy)
Q7715704Trigger.defaultAlias = "Q7715704Trigger"
local Q77157ClientConfig = require("Quest/Client/Q77157ClientConfig")

local this
local subIDs = Q77157ClientConfig.SubIDs
local points = Q77157ClientConfig.Points

function Q7715704Trigger:OnPostDataPrepare()
    print("Q7715704Trigger - OnPostDataPrepare")
    this = self
end

function Q7715704Trigger:OnPostComponentPrepare()
    print("Q7715704Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(27.362608, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77157)
end

function Q7715704Trigger:TriggerIn()
    print("Q7715704Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7715704})
    this:DestroySelf()
end

function Q7715704Trigger:PreTriggerIn()
    print("Q7715704Trigger - PreTriggerIn")
end

function Q7715704Trigger:LightUpTriggerIn()
    print("Q7715704Trigger - LightUpTriggerIn")
end

function Q7715704Trigger:TriggerOut()
    print("Q7715704Trigger - TriggerOut")
end

return Q7715704Trigger
