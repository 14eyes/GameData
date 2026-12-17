require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77262Trigger_4 = class("Q77262Trigger_4", GadgetActorProxy)
Q77262Trigger_4.defaultAlias = "Q77262Trigger_4"
local Q77262ClientConfig = require("Quest/Client/Q77262ClientConfig")

local this
local subIDs = Q77262ClientConfig.SubIDs
local datas = Q77262ClientConfig.Datas
local npcs = Q77262ClientConfig.Npcs
local points = Q77262ClientConfig.Points

function Q77262Trigger_4:OnPostDataPrepare()
    print("Q77262Trigger_4 - OnPostDataPrepare")
    this = self
end

function Q77262Trigger_4:OnPostComponentPrepare()
    print("Q77262Trigger_4 - OnPostComponentPrepare")
    this:AddComponentTrigger(60, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77262)
end

function Q77262Trigger_4:TriggerIn()
    print("Q77262Trigger_4 - TriggerIn")
end

function Q77262Trigger_4:PreTriggerIn()
    print("Q77262Trigger_4 - PreTriggerIn")
end

function Q77262Trigger_4:LightUpTriggerIn()
    print("Q77262Trigger_4 - LightUpTriggerIn")
end

function Q77262Trigger_4:TriggerOut()
    print("Q77262Trigger_4 - TriggerOut")
    actorMgr:GetActor("77262"):DestroyQuestNpcActor(npcs.Npc1341.alias, 3)
    actorMgr:GetActor("77262"):DestroyQuestNpcActor(npcs.Npc1338.alias, 3)
    this:DestroySelf()
end

return Q77262Trigger_4
