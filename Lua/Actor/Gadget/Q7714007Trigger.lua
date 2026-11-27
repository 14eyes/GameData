require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714007Trigger = class("Q7714007Trigger", GadgetActorProxy)
Q7714007Trigger.defaultAlias = "Q7714007Trigger"
local Q77140ClientConfig = require("Quest/Client/Q77140ClientConfig")

local this
local subIDs = Q77140ClientConfig.SubIDs
local npcs = Q77140ClientConfig.Npcs
local points = Q77140ClientConfig.Points

function Q7714007Trigger:OnPostDataPrepare()
    print("Q7714007Trigger - OnPostDataPrepare")
    this = self
end

function Q7714007Trigger:OnPostComponentPrepare()
    print("Q7714007Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77140)
end

function Q7714007Trigger:TriggerIn()
    print("Q7714007Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7714007)
    this:DestroySelf()
end

function Q7714007Trigger:PreTriggerIn()
    print("Q7714007Trigger - PreTriggerIn")
end

function Q7714007Trigger:LightUpTriggerIn()
    print("Q7714007Trigger - LightUpTriggerIn")
end

function Q7714007Trigger:TriggerOut()
    print("Q7714007Trigger - TriggerOut")
end

return Q7714007Trigger
