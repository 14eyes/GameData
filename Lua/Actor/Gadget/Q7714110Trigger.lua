require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714110Trigger = class("Q7714110Trigger", GadgetActorProxy)
Q7714110Trigger.defaultAlias = "Q7714110Trigger"
local Q77141ClientConfig = require("Quest/Client/Q77141ClientConfig")

local this
local subIDs = Q77141ClientConfig.SubIDs
local npcs = Q77141ClientConfig.Npcs
local points = Q77141ClientConfig.Points

function Q7714110Trigger:OnPostDataPrepare()
    print("Q7714110Trigger - OnPostDataPrepare")
    this = self
end

function Q7714110Trigger:OnPostComponentPrepare()
    print("Q7714110Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(7, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77141)
end

function Q7714110Trigger:TriggerIn()
    print("Q7714110Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7714110})
    this:DestroySelf()
end

function Q7714110Trigger:PreTriggerIn()
    print("Q7714110Trigger - PreTriggerIn")
end

function Q7714110Trigger:LightUpTriggerIn()
    print("Q7714110Trigger - LightUpTriggerIn")
end

function Q7714110Trigger:TriggerOut()
    print("Q7714110Trigger - TriggerOut")
end

return Q7714110Trigger
