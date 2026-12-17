require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77261Trigger_1 = class("Q77261Trigger_1", GadgetActorProxy)
Q77261Trigger_1.defaultAlias = "Q77261Trigger_1"
local Q77261ClientConfig = require("Quest/Client/Q77261ClientConfig")

local this
local subIDs = Q77261ClientConfig.SubIDs
local datas = Q77261ClientConfig.Datas
local npcs = Q77261ClientConfig.Npcs
local points = Q77261ClientConfig.Points

function Q77261Trigger_1:OnPostDataPrepare()
    print("Q77261Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q77261Trigger_1:OnPostComponentPrepare()
    print("Q77261Trigger_1 - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(45, 45, 20, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77261)
end

function Q77261Trigger_1:TriggerIn()
    print("Q77261Trigger_1 - TriggerIn")
end

function Q77261Trigger_1:PreTriggerIn()
    print("Q77261Trigger_1 - PreTriggerIn")
end

function Q77261Trigger_1:LightUpTriggerIn()
    print("Q77261Trigger_1 - LightUpTriggerIn")
end

function Q77261Trigger_1:TriggerOut()
    print("Q77261Trigger_1 - TriggerOut")
    actorMgr:GetActor("77261"):DestroyQuestNpcActor(npcs.Npc17532.alias, 1164)
    actorMgr:GetActor("77261"):DestroyQuestNpcActor(npcs.Npc1033.alias, 1164)
    actorMgr:GetActor("77261"):DestroyQuestNpcActor(npcs.Npc1090.alias, 1164)
    actorMgr:GetActor("77261"):DestroyQuestNpcActor(npcs.Npc17848.alias, 1164)
    this:DestroySelf()
end

return Q77261Trigger_1
