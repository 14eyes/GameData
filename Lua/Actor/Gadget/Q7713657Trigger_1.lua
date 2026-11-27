require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713657Trigger_1 = class("Q7713657Trigger_1", GadgetActorProxy)
Q7713657Trigger_1.defaultAlias = "Q7713657Trigger_1"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713657Trigger_1:OnPostDataPrepare()
    print("Q7713657Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q7713657Trigger_1:OnPostComponentPrepare()
    print("Q7713657Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713657Trigger_1:TriggerIn()
    print("Q7713657Trigger_1 - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713657, nil)
    this:DestroySelf()
end

function Q7713657Trigger_1:PreTriggerIn()
    print("Q7713657Trigger_1 - PreTriggerIn")
end

function Q7713657Trigger_1:LightUpTriggerIn()
    print("Q7713657Trigger_1 - LightUpTriggerIn")
end

function Q7713657Trigger_1:TriggerOut()
    print("Q7713657Trigger_1 - TriggerOut")
end

return Q7713657Trigger_1
