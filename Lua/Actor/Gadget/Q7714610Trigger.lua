require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714610Trigger = class("Q7714610Trigger", GadgetActorProxy)
Q7714610Trigger.defaultAlias = "Q7714610Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714610Trigger:OnPostDataPrepare()
    print("Q7714610Trigger - OnPostDataPrepare")
    this = self
end

function Q7714610Trigger:OnPostComponentPrepare()
    print("Q7714610Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(1, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714610Trigger:TriggerIn()
    print("Q7714610Trigger - TriggerIn")
end

function Q7714610Trigger:PreTriggerIn()
    print("Q7714610Trigger - PreTriggerIn")
end

function Q7714610Trigger:LightUpTriggerIn()
    print("Q7714610Trigger - LightUpTriggerIn")
end

function Q7714610Trigger:TriggerOut()
    print("Q7714610Trigger - TriggerOut")
end

return Q7714610Trigger
