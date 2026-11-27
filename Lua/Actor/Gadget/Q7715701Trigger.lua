require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7715701Trigger = class("Q7715701Trigger", GadgetActorProxy)
Q7715701Trigger.defaultAlias = "Q7715701Trigger"
local Q77157ClientConfig = require("Quest/Client/Q77157ClientConfig")

local this
local subIDs = Q77157ClientConfig.SubIDs
local points = Q77157ClientConfig.Points

function Q7715701Trigger:OnPostDataPrepare()
    print("Q7715701Trigger - OnPostDataPrepare")
    this = self
end

function Q7715701Trigger:OnPostComponentPrepare()
    print("Q7715701Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15.706764, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77157)
end

function Q7715701Trigger:TriggerIn()
    print("Q7715701Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7715701})
    this:DestroySelf()
end

function Q7715701Trigger:PreTriggerIn()
    print("Q7715701Trigger - PreTriggerIn")
end

function Q7715701Trigger:LightUpTriggerIn()
    print("Q7715701Trigger - LightUpTriggerIn")
end

function Q7715701Trigger:TriggerOut()
    print("Q7715701Trigger - TriggerOut")
end

return Q7715701Trigger
