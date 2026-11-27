require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7768107Trigger = class("Q7768107Trigger", GadgetActorProxy)
Q7768107Trigger.defaultAlias = "Q7768107Trigger"
local Q77681ClientConfig = require("Quest/Client/Q77681ClientConfig")

local this
local subIDs = Q77681ClientConfig.SubIDs
local datas = Q77681ClientConfig.Datas
local npcs = Q77681ClientConfig.Npcs
local points = Q77681ClientConfig.Points

function Q7768107Trigger:OnPostDataPrepare()
    print("Q7768107Trigger - OnPostDataPrepare")
    this = self
end

function Q7768107Trigger:OnPostComponentPrepare()
    print("Q7768107Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(70, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77681)
end

function Q7768107Trigger:TriggerIn()
    print("Q7768107Trigger - TriggerIn")
end

function Q7768107Trigger:PreTriggerIn()
    print("Q7768107Trigger - PreTriggerIn")
end

function Q7768107Trigger:LightUpTriggerIn()
    print("Q7768107Trigger - LightUpTriggerIn")
end

function Q7768107Trigger:TriggerOut()
    print("Q7768107Trigger - TriggerOut")
    actorMgr:GetActor("77681"):SafeDestroyQuestNpc(npcs.Npc1339.alias, 1162)
    actorMgr:GetActor("77681"):SafeDestroyQuestNpc(npcs.Npc1338.alias, 1162)
    this:DestroySelf()
end

return Q7768107Trigger
