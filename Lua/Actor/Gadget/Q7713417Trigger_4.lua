require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713417Trigger_4 = class("Q7713417Trigger_4", GadgetActorProxy)
Q7713417Trigger_4.defaultAlias = "Q7713417Trigger_4"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713417Trigger_4:OnPostDataPrepare()
    print("Q7713417Trigger_4 - OnPostDataPrepare")
    this = self
end

function Q7713417Trigger_4:OnPostComponentPrepare()
    print("Q7713417Trigger_4 - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713417Trigger_4:TriggerIn()
    print("Q7713417Trigger_4 - TriggerIn")
    actorMgr:GetActor("77134"):QuestNarratorTask(datas.NarratorWithId_7713420, nil)
    this:DestroySelf()
end

function Q7713417Trigger_4:PreTriggerIn()
    print("Q7713417Trigger_4 - PreTriggerIn")
end

function Q7713417Trigger_4:LightUpTriggerIn()
    print("Q7713417Trigger_4 - LightUpTriggerIn")
end

function Q7713417Trigger_4:TriggerOut()
    print("Q7713417Trigger_4 - TriggerOut")
end

return Q7713417Trigger_4
