require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77261Trigger = class("Q77261Trigger", GadgetActorProxy)
Q77261Trigger.defaultAlias = "Q77261Trigger"
local Q77261ClientConfig = require("Quest/Client/Q77261ClientConfig")

local this
local subIDs = Q77261ClientConfig.SubIDs
local datas = Q77261ClientConfig.Datas
local npcs = Q77261ClientConfig.Npcs
local points = Q77261ClientConfig.Points

function Q77261Trigger:OnPostDataPrepare()
    print("Q77261Trigger - OnPostDataPrepare")
    this = self
end

function Q77261Trigger:OnPostComponentPrepare()
    print("Q77261Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(4, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77261)
end

function Q77261Trigger:TriggerIn()
    print("Q77261Trigger - TriggerIn")
    actorMgr:GetActor("77261"):RequestInteraction(npcs.Npc1338.alias, "", true)
    this:DestroySelf()
end

function Q77261Trigger:PreTriggerIn()
    print("Q77261Trigger - PreTriggerIn")
end

function Q77261Trigger:LightUpTriggerIn()
    print("Q77261Trigger - LightUpTriggerIn")
end

function Q77261Trigger:TriggerOut()
    print("Q77261Trigger - TriggerOut")
end

return Q77261Trigger
