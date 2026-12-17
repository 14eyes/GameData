require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77259Trigger = class("Q77259Trigger", GadgetActorProxy)
Q77259Trigger.defaultAlias = "Q77259Trigger"
local Q77259ClientConfig = require("Quest/Client/Q77259ClientConfig")

local this
local subIDs = Q77259ClientConfig.SubIDs
local datas = Q77259ClientConfig.Datas
local npcs = Q77259ClientConfig.Npcs
local points = Q77259ClientConfig.Points

function Q77259Trigger:OnPostDataPrepare()
    print("Q77259Trigger - OnPostDataPrepare")
    this = self
end

function Q77259Trigger:OnPostComponentPrepare()
    print("Q77259Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(22, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77259)
end

function Q77259Trigger:TriggerIn()
    print("Q77259Trigger - TriggerIn")
    actorMgr:GetActor("77259"):RequestInteraction(npcs.Npc1338.alias, "", true)
    this:DestroySelf()
end

function Q77259Trigger:PreTriggerIn()
    print("Q77259Trigger - PreTriggerIn")
end

function Q77259Trigger:LightUpTriggerIn()
    print("Q77259Trigger - LightUpTriggerIn")
end

function Q77259Trigger:TriggerOut()
    print("Q77259Trigger - TriggerOut")
end

return Q77259Trigger
