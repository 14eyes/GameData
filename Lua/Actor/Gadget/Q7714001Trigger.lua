require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714001Trigger = class("Q7714001Trigger", GadgetActorProxy)
Q7714001Trigger.defaultAlias = "Q7714001Trigger"
local Q77140ClientConfig = require("Quest/Client/Q77140ClientConfig")

local this
local subIDs = Q77140ClientConfig.SubIDs
local npcs = Q77140ClientConfig.Npcs
local points = Q77140ClientConfig.Points

function Q7714001Trigger:OnPostDataPrepare()
    print("Q7714001Trigger - OnPostDataPrepare")
    this = self
end

function Q7714001Trigger:OnPostComponentPrepare()
    print("Q7714001Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77140)
end

function Q7714001Trigger:TriggerIn()
    print("Q7714001Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7714001)
    this:DestroySelf()
end

function Q7714001Trigger:PreTriggerIn()
    print("Q7714001Trigger - PreTriggerIn")
end

function Q7714001Trigger:LightUpTriggerIn()
    print("Q7714001Trigger - LightUpTriggerIn")
end

function Q7714001Trigger:TriggerOut()
    print("Q7714001Trigger - TriggerOut")
end

return Q7714001Trigger
