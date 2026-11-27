require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711808Trigger = class("Q7711808Trigger", GadgetActorProxy)
Q7711808Trigger.defaultAlias = "Q7711808Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711808Trigger:OnPostDataPrepare()
    print("Q7711808Trigger - OnPostDataPrepare")
    this = self
end

function Q7711808Trigger:OnPostComponentPrepare()
    print("Q7711808Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711808Trigger:TriggerIn()
    print("Q7711808Trigger - TriggerIn")
    actorMgr:GetActor("77118"):RequestInteraction(npcs.Npc22427.alias, "Q7711808Trigger", true)
    this:DestroySelf()
end

function Q7711808Trigger:PreTriggerIn()
    print("Q7711808Trigger - PreTriggerIn")
end

function Q7711808Trigger:LightUpTriggerIn()
    print("Q7711808Trigger - LightUpTriggerIn")
end

function Q7711808Trigger:TriggerOut()
    print("Q7711808Trigger - TriggerOut")
end

return Q7711808Trigger
