require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77261Trigger_2 = class("Q77261Trigger_2", GadgetActorProxy)
Q77261Trigger_2.defaultAlias = "Q77261Trigger_2"
local Q77261ClientConfig = require("Quest/Client/Q77261ClientConfig")

local this
local subIDs = Q77261ClientConfig.SubIDs
local datas = Q77261ClientConfig.Datas
local npcs = Q77261ClientConfig.Npcs
local points = Q77261ClientConfig.Points

function Q77261Trigger_2:OnPostDataPrepare()
    print("Q77261Trigger_2 - OnPostDataPrepare")
    this = self
end

function Q77261Trigger_2:OnPostComponentPrepare()
    print("Q77261Trigger_2 - OnPostComponentPrepare")
    this:AddComponentTrigger(6, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77261)
end

function Q77261Trigger_2:TriggerIn()
    print("Q77261Trigger_2 - TriggerIn")
    actorMgr:GetActor("77261"):RequestInteraction(npcs.Npc1338.alias, "", true)
    this:DestroySelf()
end

function Q77261Trigger_2:PreTriggerIn()
    print("Q77261Trigger_2 - PreTriggerIn")
end

function Q77261Trigger_2:LightUpTriggerIn()
    print("Q77261Trigger_2 - LightUpTriggerIn")
end

function Q77261Trigger_2:TriggerOut()
    print("Q77261Trigger_2 - TriggerOut")
end

return Q77261Trigger_2
