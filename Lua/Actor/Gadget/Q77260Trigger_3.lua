require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77260Trigger_3 = class("Q77260Trigger_3", GadgetActorProxy)
Q77260Trigger_3.defaultAlias = "Q77260Trigger_3"
local Q77260ClientConfig = require("Quest/Client/Q77260ClientConfig")

local this
local subIDs = Q77260ClientConfig.SubIDs
local datas = Q77260ClientConfig.Datas
local npcs = Q77260ClientConfig.Npcs
local points = Q77260ClientConfig.Points

function Q77260Trigger_3:OnPostDataPrepare()
    print("Q77260Trigger_3 - OnPostDataPrepare")
    this = self
end

function Q77260Trigger_3:OnPostComponentPrepare()
    print("Q77260Trigger_3 - OnPostComponentPrepare")
    this:AddComponentTrigger(18, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77260)
end

function Q77260Trigger_3:TriggerIn()
    print("Q77260Trigger_3 - TriggerIn")
    actorMgr:GetActor("77260"):RequestInteraction(npcs.Npc17532.alias, "", true)
    this:DestroySelf()
end

function Q77260Trigger_3:PreTriggerIn()
    print("Q77260Trigger_3 - PreTriggerIn")
end

function Q77260Trigger_3:LightUpTriggerIn()
    print("Q77260Trigger_3 - LightUpTriggerIn")
end

function Q77260Trigger_3:TriggerOut()
    print("Q77260Trigger_3 - TriggerOut")
end

return Q77260Trigger_3
