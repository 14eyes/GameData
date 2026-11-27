require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713417Trigger_3 = class("Q7713417Trigger_3", GadgetActorProxy)
Q7713417Trigger_3.defaultAlias = "Q7713417Trigger_3"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713417Trigger_3:OnPostDataPrepare()
    print("Q7713417Trigger_3 - OnPostDataPrepare")
    this = self
end

function Q7713417Trigger_3:OnPostComponentPrepare()
    print("Q7713417Trigger_3 - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713417Trigger_3:TriggerIn()
    print("Q7713417Trigger_3 - TriggerIn")
    actorMgr:GetActor("77134"):QuestNarratorTask(datas.NarratorWithId_7713419, nil)
    this:DestroySelf()
end

function Q7713417Trigger_3:PreTriggerIn()
    print("Q7713417Trigger_3 - PreTriggerIn")
end

function Q7713417Trigger_3:LightUpTriggerIn()
    print("Q7713417Trigger_3 - LightUpTriggerIn")
end

function Q7713417Trigger_3:TriggerOut()
    print("Q7713417Trigger_3 - TriggerOut")
end

return Q7713417Trigger_3
