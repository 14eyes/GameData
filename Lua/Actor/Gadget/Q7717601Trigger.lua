require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7717601Trigger = class("Q7717601Trigger", GadgetActorProxy)
Q7717601Trigger.defaultAlias = "Q7717601Trigger"
local Q77176ClientConfig = require("Quest/Client/Q77176ClientConfig")

local this
local subIDs = Q77176ClientConfig.SubIDs
local npcs = Q77176ClientConfig.Npcs
local points = Q77176ClientConfig.Points

function Q7717601Trigger:OnPostDataPrepare()
    print("Q7717601Trigger - OnPostDataPrepare")
    this = self
end

function Q7717601Trigger:OnPostComponentPrepare()
    print("Q7717601Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(31.840313, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77176)
end

function Q7717601Trigger:TriggerIn()
    print("Q7717601Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7717601})
    this:DestroySelf()
end

function Q7717601Trigger:PreTriggerIn()
    print("Q7717601Trigger - PreTriggerIn")
end

function Q7717601Trigger:LightUpTriggerIn()
    print("Q7717601Trigger - LightUpTriggerIn")
end

function Q7717601Trigger:TriggerOut()
    print("Q7717601Trigger - TriggerOut")
end

return Q7717601Trigger
