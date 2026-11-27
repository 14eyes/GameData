require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7717602Trigger = class("Q7717602Trigger", GadgetActorProxy)
Q7717602Trigger.defaultAlias = "Q7717602Trigger"
local Q77176ClientConfig = require("Quest/Client/Q77176ClientConfig")

local this
local subIDs = Q77176ClientConfig.SubIDs
local npcs = Q77176ClientConfig.Npcs
local points = Q77176ClientConfig.Points

function Q7717602Trigger:OnPostDataPrepare()
    print("Q7717602Trigger - OnPostDataPrepare")
    this = self
end

function Q7717602Trigger:OnPostComponentPrepare()
    print("Q7717602Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(4.2, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77176)
end

function Q7717602Trigger:TriggerIn()
    print("Q7717602Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7717602})
    this:DestroySelf()
end

function Q7717602Trigger:PreTriggerIn()
    print("Q7717602Trigger - PreTriggerIn")
end

function Q7717602Trigger:LightUpTriggerIn()
    print("Q7717602Trigger - LightUpTriggerIn")
end

function Q7717602Trigger:TriggerOut()
    print("Q7717602Trigger - TriggerOut")
end

return Q7717602Trigger
