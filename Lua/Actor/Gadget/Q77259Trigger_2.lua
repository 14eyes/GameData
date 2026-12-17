require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77259Trigger_2 = class("Q77259Trigger_2", GadgetActorProxy)
Q77259Trigger_2.defaultAlias = "Q77259Trigger_2"
local Q77259ClientConfig = require("Quest/Client/Q77259ClientConfig")

local this
local subIDs = Q77259ClientConfig.SubIDs
local datas = Q77259ClientConfig.Datas
local npcs = Q77259ClientConfig.Npcs
local points = Q77259ClientConfig.Points

function Q77259Trigger_2:OnPostDataPrepare()
    print("Q77259Trigger_2 - OnPostDataPrepare")
    this = self
end

function Q77259Trigger_2:OnPostComponentPrepare()
    print("Q77259Trigger_2 - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77259)
end

function Q77259Trigger_2:TriggerIn()
    print("Q77259Trigger_2 - TriggerIn")
    actorMgr:GetActor("77259"):RequestInteraction(npcs.Npc17532.alias, "", true)
    this:DestroySelf()
end

function Q77259Trigger_2:PreTriggerIn()
    print("Q77259Trigger_2 - PreTriggerIn")
end

function Q77259Trigger_2:LightUpTriggerIn()
    print("Q77259Trigger_2 - LightUpTriggerIn")
end

function Q77259Trigger_2:TriggerOut()
    print("Q77259Trigger_2 - TriggerOut")
end

return Q77259Trigger_2
