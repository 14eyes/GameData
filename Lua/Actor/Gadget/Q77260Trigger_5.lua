require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77260Trigger_5 = class("Q77260Trigger_5", GadgetActorProxy)
Q77260Trigger_5.defaultAlias = "Q77260Trigger_5"
local Q77260ClientConfig = require("Quest/Client/Q77260ClientConfig")

local this
local subIDs = Q77260ClientConfig.SubIDs
local datas = Q77260ClientConfig.Datas
local npcs = Q77260ClientConfig.Npcs
local points = Q77260ClientConfig.Points

function Q77260Trigger_5:OnPostDataPrepare()
    print("Q77260Trigger_5 - OnPostDataPrepare")
    this = self
end

function Q77260Trigger_5:OnPostComponentPrepare()
    print("Q77260Trigger_5 - OnPostComponentPrepare")
    this:AddComponentTrigger(12, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77260)
end

function Q77260Trigger_5:TriggerIn()
    print("Q77260Trigger_5 - TriggerIn")
    actorMgr:GetActor("77260"):RequestInteraction(npcs.Npc1338.alias, "", true)
    this:DestroySelf()
end

function Q77260Trigger_5:PreTriggerIn()
    print("Q77260Trigger_5 - PreTriggerIn")
end

function Q77260Trigger_5:LightUpTriggerIn()
    print("Q77260Trigger_5 - LightUpTriggerIn")
end

function Q77260Trigger_5:TriggerOut()
    print("Q77260Trigger_5 - TriggerOut")
end

return Q77260Trigger_5
