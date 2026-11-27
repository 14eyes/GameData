require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7722904Trigger = class("Q7722904Trigger", GadgetActorProxy)
Q7722904Trigger.defaultAlias = "Q7722904Trigger"
local Q77229ClientConfig = require("Quest/Client/Q77229ClientConfig")

local this
local subIDs = Q77229ClientConfig.SubIDs
local npcs = Q77229ClientConfig.Npcs
local points = Q77229ClientConfig.Points

function Q7722904Trigger:OnPostDataPrepare()
    print("Q7722904Trigger - OnPostDataPrepare")
    this = self
end

function Q7722904Trigger:OnPostComponentPrepare()
    print("Q7722904Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77229)
end

function Q7722904Trigger:TriggerIn()
    print("Q7722904Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7722905})
    this:DestroySelf()
end

function Q7722904Trigger:PreTriggerIn()
    print("Q7722904Trigger - PreTriggerIn")
end

function Q7722904Trigger:LightUpTriggerIn()
    print("Q7722904Trigger - LightUpTriggerIn")
end

function Q7722904Trigger:TriggerOut()
    print("Q7722904Trigger - TriggerOut")
end

return Q7722904Trigger
