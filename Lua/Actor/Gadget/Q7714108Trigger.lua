require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714108Trigger = class("Q7714108Trigger", GadgetActorProxy)
Q7714108Trigger.defaultAlias = "Q7714108Trigger"
local Q77141ClientConfig = require("Quest/Client/Q77141ClientConfig")

local this
local subIDs = Q77141ClientConfig.SubIDs
local npcs = Q77141ClientConfig.Npcs
local points = Q77141ClientConfig.Points

function Q7714108Trigger:OnPostDataPrepare()
    print("Q7714108Trigger - OnPostDataPrepare")
    this = self
end

function Q7714108Trigger:OnPostComponentPrepare()
    print("Q7714108Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77141)
end

function Q7714108Trigger:TriggerIn()
    print("Q7714108Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7714108)
    this:DestroySelf()
end

function Q7714108Trigger:PreTriggerIn()
    print("Q7714108Trigger - PreTriggerIn")
end

function Q7714108Trigger:LightUpTriggerIn()
    print("Q7714108Trigger - LightUpTriggerIn")
end

function Q7714108Trigger:TriggerOut()
    print("Q7714108Trigger - TriggerOut")
end

return Q7714108Trigger
