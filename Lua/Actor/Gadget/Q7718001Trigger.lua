require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7718001Trigger = class("Q7718001Trigger", GadgetActorProxy)
Q7718001Trigger.defaultAlias = "Q7718001Trigger"
local Q77180ClientConfig = require("Quest/Client/Q77180ClientConfig")

local this
local subIDs = Q77180ClientConfig.SubIDs
local npcs = Q77180ClientConfig.Npcs
local points = Q77180ClientConfig.Points

function Q7718001Trigger:OnPostDataPrepare()
    print("Q7718001Trigger - OnPostDataPrepare")
    this = self
end

function Q7718001Trigger:OnPostComponentPrepare()
    print("Q7718001Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(39.952812, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77180)
end

function Q7718001Trigger:TriggerIn()
    print("Q7718001Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7718001})
    this:DestroySelf()
end

function Q7718001Trigger:PreTriggerIn()
    print("Q7718001Trigger - PreTriggerIn")
end

function Q7718001Trigger:LightUpTriggerIn()
    print("Q7718001Trigger - LightUpTriggerIn")
end

function Q7718001Trigger:TriggerOut()
    print("Q7718001Trigger - TriggerOut")
end

return Q7718001Trigger
