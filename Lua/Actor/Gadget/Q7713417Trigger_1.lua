require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713417Trigger_1 = class("Q7713417Trigger_1", GadgetActorProxy)
Q7713417Trigger_1.defaultAlias = "Q7713417Trigger_1"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713417Trigger_1:OnPostDataPrepare()
    print("Q7713417Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q7713417Trigger_1:OnPostComponentPrepare()
    print("Q7713417Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713417Trigger_1:TriggerIn()
    print("Q7713417Trigger_1 - TriggerIn")
    actorMgr:GetActor("77134"):QuestNarratorTask(datas.NarratorWithId_7713417, nil)
    this:DestroySelf()
end

function Q7713417Trigger_1:PreTriggerIn()
    print("Q7713417Trigger_1 - PreTriggerIn")
end

function Q7713417Trigger_1:LightUpTriggerIn()
    print("Q7713417Trigger_1 - LightUpTriggerIn")
end

function Q7713417Trigger_1:TriggerOut()
    print("Q7713417Trigger_1 - TriggerOut")
end

return Q7713417Trigger_1
