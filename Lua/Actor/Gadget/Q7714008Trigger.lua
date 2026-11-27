require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714008Trigger = class("Q7714008Trigger", GadgetActorProxy)
Q7714008Trigger.defaultAlias = "Q7714008Trigger"
local Q77140ClientConfig = require("Quest/Client/Q77140ClientConfig")

local this
local subIDs = Q77140ClientConfig.SubIDs
local npcs = Q77140ClientConfig.Npcs
local points = Q77140ClientConfig.Points

function Q7714008Trigger:OnPostDataPrepare()
    print("Q7714008Trigger - OnPostDataPrepare")
    this = self
end

function Q7714008Trigger:OnPostComponentPrepare()
    print("Q7714008Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77140)
end

function Q7714008Trigger:TriggerIn()
    print("Q7714008Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7714008)
    this:DestroySelf()
end

function Q7714008Trigger:PreTriggerIn()
    print("Q7714008Trigger - PreTriggerIn")
end

function Q7714008Trigger:LightUpTriggerIn()
    print("Q7714008Trigger - LightUpTriggerIn")
end

function Q7714008Trigger:TriggerOut()
    print("Q7714008Trigger - TriggerOut")
end

return Q7714008Trigger
