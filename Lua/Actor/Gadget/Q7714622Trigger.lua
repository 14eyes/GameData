require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714622Trigger = class("Q7714622Trigger", GadgetActorProxy)
Q7714622Trigger.defaultAlias = "Q7714622Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714622Trigger:OnPostDataPrepare()
    print("Q7714622Trigger - OnPostDataPrepare")
    this = self
end

function Q7714622Trigger:OnPostComponentPrepare()
    print("Q7714622Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(1, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714622Trigger:TriggerIn()
    print("Q7714622Trigger - TriggerIn")
    this:DestroySelf()
end

function Q7714622Trigger:PreTriggerIn()
    print("Q7714622Trigger - PreTriggerIn")
end

function Q7714622Trigger:LightUpTriggerIn()
    print("Q7714622Trigger - LightUpTriggerIn")
end

function Q7714622Trigger:TriggerOut()
    print("Q7714622Trigger - TriggerOut")
end

return Q7714622Trigger
