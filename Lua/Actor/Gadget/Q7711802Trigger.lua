require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711802Trigger = class("Q7711802Trigger", GadgetActorProxy)
Q7711802Trigger.defaultAlias = "Q7711802Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711802Trigger:OnPostDataPrepare()
    print("Q7711802Trigger - OnPostDataPrepare")
    this = self
end

function Q7711802Trigger:OnPostComponentPrepare()
    print("Q7711802Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(12, 30, 5, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711802Trigger:TriggerIn()
    print("Q7711802Trigger - TriggerIn")
    actorMgr:GetActor("77118"):RequestInteraction(npcs.Npc22427.alias, "Q7711802Trigger", true)
    this:DestroySelf()
end

function Q7711802Trigger:PreTriggerIn()
    print("Q7711802Trigger - PreTriggerIn")
end

function Q7711802Trigger:LightUpTriggerIn()
    print("Q7711802Trigger - LightUpTriggerIn")
end

function Q7711802Trigger:TriggerOut()
    print("Q7711802Trigger - TriggerOut")
end

return Q7711802Trigger
