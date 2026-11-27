require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714607Trigger = class("Q7714607Trigger", GadgetActorProxy)
Q7714607Trigger.defaultAlias = "Q7714607Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714607Trigger:OnPostDataPrepare()
    print("Q7714607Trigger - OnPostDataPrepare")
    this = self
end

function Q7714607Trigger:OnPostComponentPrepare()
    print("Q7714607Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(24.632765, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714607Trigger:TriggerIn()
    print("Q7714607Trigger - TriggerIn")
    this:DestroySelf()
end

function Q7714607Trigger:PreTriggerIn()
    print("Q7714607Trigger - PreTriggerIn")
end

function Q7714607Trigger:LightUpTriggerIn()
    print("Q7714607Trigger - LightUpTriggerIn")
end

function Q7714607Trigger:TriggerOut()
    print("Q7714607Trigger - TriggerOut")
end

return Q7714607Trigger
