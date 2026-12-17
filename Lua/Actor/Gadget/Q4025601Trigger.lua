require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q4025601Trigger = class("Q4025601Trigger", GadgetActorProxy)
Q4025601Trigger.defaultAlias = "Q4025601Trigger"
local Q40256ClientConfig = require("Quest/Client/Q40256ClientConfig")

local this
local subIDs = Q40256ClientConfig.SubIDs
local datas = Q40256ClientConfig.Datas
local npcs = Q40256ClientConfig.Npcs
local points = Q40256ClientConfig.Points

function Q4025601Trigger:OnPostDataPrepare()
    print("Q4025601Trigger - OnPostDataPrepare")
    this = self
end

function Q4025601Trigger:OnPostComponentPrepare()
    print("Q4025601Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(70, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 40256)
end

function Q4025601Trigger:TriggerIn()
    print("Q4025601Trigger - TriggerIn")
    actorMgr:GetActor("40256"):QuestNarratorTask(datas.NarratorWithId_4025601, nil)
    this:DestroySelf()
end

function Q4025601Trigger:PreTriggerIn()
    print("Q4025601Trigger - PreTriggerIn")
end

function Q4025601Trigger:LightUpTriggerIn()
    print("Q4025601Trigger - LightUpTriggerIn")
end

function Q4025601Trigger:TriggerOut()
    print("Q4025601Trigger - TriggerOut")
end

return Q4025601Trigger
