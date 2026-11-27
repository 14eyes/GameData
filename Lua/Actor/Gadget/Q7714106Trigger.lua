require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714106Trigger = class("Q7714106Trigger", GadgetActorProxy)
Q7714106Trigger.defaultAlias = "Q7714106Trigger"
local Q77141ClientConfig = require("Quest/Client/Q77141ClientConfig")

local this
local subIDs = Q77141ClientConfig.SubIDs
local npcs = Q77141ClientConfig.Npcs
local points = Q77141ClientConfig.Points

function Q7714106Trigger:OnPostDataPrepare()
    print("Q7714106Trigger - OnPostDataPrepare")
    this = self
end

function Q7714106Trigger:OnPostComponentPrepare()
    print("Q7714106Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(11, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77141)
end

function Q7714106Trigger:TriggerIn()
    print("Q7714106Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7714106)
    this:DestroySelf()
end

function Q7714106Trigger:PreTriggerIn()
    print("Q7714106Trigger - PreTriggerIn")
end

function Q7714106Trigger:LightUpTriggerIn()
    print("Q7714106Trigger - LightUpTriggerIn")
end

function Q7714106Trigger:TriggerOut()
    print("Q7714106Trigger - TriggerOut")
end

return Q7714106Trigger
