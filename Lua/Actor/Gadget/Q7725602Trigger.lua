require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7725602Trigger = class("Q7725602Trigger", GadgetActorProxy)
Q7725602Trigger.defaultAlias = "Q7725602Trigger"
local Q77256ClientConfig = require("Quest/Client/Q77256ClientConfig")

local this
local subIDs = Q77256ClientConfig.SubIDs
local npcs = Q77256ClientConfig.Npcs
local points = Q77256ClientConfig.Points

function Q7725602Trigger:OnPostDataPrepare()
    print("Q7725602Trigger - OnPostDataPrepare")
    this = self
end

function Q7725602Trigger:OnPostComponentPrepare()
    print("Q7725602Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(150, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77256)
end

function Q7725602Trigger:TriggerIn()
    print("Q7725602Trigger - TriggerIn")
end

function Q7725602Trigger:PreTriggerIn()
    print("Q7725602Trigger - PreTriggerIn")
end

function Q7725602Trigger:LightUpTriggerIn()
    print("Q7725602Trigger - LightUpTriggerIn")
end

function Q7725602Trigger:TriggerOut()
    print("Q7725602Trigger - TriggerOut")
    actorUtils.FinishQuestWithParam({false}, {7725602})
    this:DestroySelf()
end

return Q7725602Trigger
