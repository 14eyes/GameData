require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77264Trigger = class("Q77264Trigger", GadgetActorProxy)
Q77264Trigger.defaultAlias = "Q77264Trigger"
local Q77264ClientConfig = require("Quest/Client/Q77264ClientConfig")

local this
local subIDs = Q77264ClientConfig.SubIDs
local datas = Q77264ClientConfig.Datas
local npcs = Q77264ClientConfig.Npcs
local points = Q77264ClientConfig.Points

function Q77264Trigger:OnPostDataPrepare()
    print("Q77264Trigger - OnPostDataPrepare")
    this = self
end

function Q77264Trigger:OnPostComponentPrepare()
    print("Q77264Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77264)
end

function Q77264Trigger:TriggerIn()
    print("Q77264Trigger - TriggerIn")
    actorMgr:GetActor("77264"):RequestInteraction(npcs.Npc1338.alias, "", true)
    this:DestroySelf()
end

function Q77264Trigger:PreTriggerIn()
    print("Q77264Trigger - PreTriggerIn")
end

function Q77264Trigger:LightUpTriggerIn()
    print("Q77264Trigger - LightUpTriggerIn")
end

function Q77264Trigger:TriggerOut()
    print("Q77264Trigger - TriggerOut")
end

return Q77264Trigger
