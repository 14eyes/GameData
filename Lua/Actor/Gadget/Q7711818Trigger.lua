require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711818Trigger = class("Q7711818Trigger", GadgetActorProxy)
Q7711818Trigger.defaultAlias = "Q7711818Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711818Trigger:OnPostDataPrepare()
    print("Q7711818Trigger - OnPostDataPrepare")
    this = self
end

function Q7711818Trigger:OnPostComponentPrepare()
    print("Q7711818Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711818Trigger:TriggerIn()
    print("Q7711818Trigger - TriggerIn")
    actorMgr:GetActor("77118"):RequestInteraction(npcs.Npc22427.alias, "Q7711818Trigger", true)
    this:DestroySelf()
end

function Q7711818Trigger:PreTriggerIn()
    print("Q7711818Trigger - PreTriggerIn")
end

function Q7711818Trigger:LightUpTriggerIn()
    print("Q7711818Trigger - LightUpTriggerIn")
end

function Q7711818Trigger:TriggerOut()
    print("Q7711818Trigger - TriggerOut")
end

return Q7711818Trigger
