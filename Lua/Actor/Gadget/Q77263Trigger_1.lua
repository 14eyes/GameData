require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77263Trigger_1 = class("Q77263Trigger_1", GadgetActorProxy)
Q77263Trigger_1.defaultAlias = "Q77263Trigger_1"
local Q77263ClientConfig = require("Quest/Client/Q77263ClientConfig")

local this
local subIDs = Q77263ClientConfig.SubIDs
local datas = Q77263ClientConfig.Datas
local npcs = Q77263ClientConfig.Npcs
local points = Q77263ClientConfig.Points

function Q77263Trigger_1:OnPostDataPrepare()
    print("Q77263Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q77263Trigger_1:OnPostComponentPrepare()
    print("Q77263Trigger_1 - OnPostComponentPrepare")
    this:AddCylinderShapeTrigger(8, 4, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77263)
end

function Q77263Trigger_1:TriggerIn()
    print("Q77263Trigger_1 - TriggerIn")
    actorMgr:GetActor("77263"):RequestInteraction(npcs.Npc1338.alias, "", true)
    this:DestroySelf()
end

function Q77263Trigger_1:PreTriggerIn()
    print("Q77263Trigger_1 - PreTriggerIn")
end

function Q77263Trigger_1:LightUpTriggerIn()
    print("Q77263Trigger_1 - LightUpTriggerIn")
end

function Q77263Trigger_1:TriggerOut()
    print("Q77263Trigger_1 - TriggerOut")
end

return Q77263Trigger_1
