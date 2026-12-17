require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77259Trigger_1 = class("Q77259Trigger_1", GadgetActorProxy)
Q77259Trigger_1.defaultAlias = "Q77259Trigger_1"
local Q77259ClientConfig = require("Quest/Client/Q77259ClientConfig")

local this
local subIDs = Q77259ClientConfig.SubIDs
local datas = Q77259ClientConfig.Datas
local npcs = Q77259ClientConfig.Npcs
local points = Q77259ClientConfig.Points

function Q77259Trigger_1:OnPostDataPrepare()
    print("Q77259Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q77259Trigger_1:OnPostComponentPrepare()
    print("Q77259Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(7, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77259)
end

function Q77259Trigger_1:TriggerIn()
    print("Q77259Trigger_1 - TriggerIn")
    actorMgr:GetActor("77259"):RequestInteraction(npcs.Npc1338.alias, "", true)
    this:DestroySelf()
end

function Q77259Trigger_1:PreTriggerIn()
    print("Q77259Trigger_1 - PreTriggerIn")
end

function Q77259Trigger_1:LightUpTriggerIn()
    print("Q77259Trigger_1 - LightUpTriggerIn")
end

function Q77259Trigger_1:TriggerOut()
    print("Q77259Trigger_1 - TriggerOut")
end

return Q77259Trigger_1
