require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7715706Trigger = class("Q7715706Trigger", GadgetActorProxy)
Q7715706Trigger.defaultAlias = "Q7715706Trigger"
local Q77157ClientConfig = require("Quest/Client/Q77157ClientConfig")

local this
local subIDs = Q77157ClientConfig.SubIDs
local points = Q77157ClientConfig.Points

function Q7715706Trigger:OnPostDataPrepare()
    print("Q7715706Trigger - OnPostDataPrepare")
    this = self
end

function Q7715706Trigger:OnPostComponentPrepare()
    print("Q7715706Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(43.01591, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77157)
end

function Q7715706Trigger:TriggerIn()
    print("Q7715706Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7715706})
    this:DestroySelf()
end

function Q7715706Trigger:PreTriggerIn()
    print("Q7715706Trigger - PreTriggerIn")
end

function Q7715706Trigger:LightUpTriggerIn()
    print("Q7715706Trigger - LightUpTriggerIn")
end

function Q7715706Trigger:TriggerOut()
    print("Q7715706Trigger - TriggerOut")
end

return Q7715706Trigger
