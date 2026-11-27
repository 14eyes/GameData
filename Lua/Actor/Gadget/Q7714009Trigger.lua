require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714009Trigger = class("Q7714009Trigger", GadgetActorProxy)
Q7714009Trigger.defaultAlias = "Q7714009Trigger"
local Q77140ClientConfig = require("Quest/Client/Q77140ClientConfig")

local this
local subIDs = Q77140ClientConfig.SubIDs
local npcs = Q77140ClientConfig.Npcs
local points = Q77140ClientConfig.Points

function Q7714009Trigger:OnPostDataPrepare()
    print("Q7714009Trigger - OnPostDataPrepare")
    this = self
end

function Q7714009Trigger:OnPostComponentPrepare()
    print("Q7714009Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77140)
end

function Q7714009Trigger:TriggerIn()
    print("Q7714009Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7714009)
    this:DestroySelf()
end

function Q7714009Trigger:PreTriggerIn()
    print("Q7714009Trigger - PreTriggerIn")
end

function Q7714009Trigger:LightUpTriggerIn()
    print("Q7714009Trigger - LightUpTriggerIn")
end

function Q7714009Trigger:TriggerOut()
    print("Q7714009Trigger - TriggerOut")
end

return Q7714009Trigger
