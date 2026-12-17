require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77264Trigger_1 = class("Q77264Trigger_1", GadgetActorProxy)
Q77264Trigger_1.defaultAlias = "Q77264Trigger_1"
local Q77264ClientConfig = require("Quest/Client/Q77264ClientConfig")

local this
local subIDs = Q77264ClientConfig.SubIDs
local datas = Q77264ClientConfig.Datas
local npcs = Q77264ClientConfig.Npcs
local points = Q77264ClientConfig.Points

function Q77264Trigger_1:OnPostDataPrepare()
    print("Q77264Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q77264Trigger_1:OnPostComponentPrepare()
    print("Q77264Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(7, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77264)
end

function Q77264Trigger_1:TriggerIn()
    print("Q77264Trigger_1 - TriggerIn")
    actorMgr:GetActor("77264"):RequestInteraction(npcs.Npc1338.alias, "", true)
    this:DestroySelf()
end

function Q77264Trigger_1:PreTriggerIn()
    print("Q77264Trigger_1 - PreTriggerIn")
end

function Q77264Trigger_1:LightUpTriggerIn()
    print("Q77264Trigger_1 - LightUpTriggerIn")
end

function Q77264Trigger_1:TriggerOut()
    print("Q77264Trigger_1 - TriggerOut")
end

return Q77264Trigger_1
