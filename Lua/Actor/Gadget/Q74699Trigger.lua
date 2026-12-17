require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q74699Trigger = class("Q74699Trigger", GadgetActorProxy)
Q74699Trigger.defaultAlias = "Q74699Trigger"
local Q74699ClientConfig = require("Quest/Client/Q74699ClientConfig")

local this
local subIDs = Q74699ClientConfig.SubIDs
local npcs = Q74699ClientConfig.Npcs
local points = Q74699ClientConfig.Points

function Q74699Trigger:OnPostDataPrepare()
    print("Q74699Trigger - OnPostDataPrepare")
    this = self
end

function Q74699Trigger:OnPostComponentPrepare()
    print("Q74699Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(7, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 74699)
end

function Q74699Trigger:TriggerIn()
    print("Q74699Trigger - TriggerIn")
    actorMgr:GetActor("74699"):RequestInteraction(npcs.Npc31726.alias, "", true)
    this:DestroySelf()
end

function Q74699Trigger:PreTriggerIn()
    print("Q74699Trigger - PreTriggerIn")
end

function Q74699Trigger:LightUpTriggerIn()
    print("Q74699Trigger - LightUpTriggerIn")
end

function Q74699Trigger:TriggerOut()
    print("Q74699Trigger - TriggerOut")
end

return Q74699Trigger
