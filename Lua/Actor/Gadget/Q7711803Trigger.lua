require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711803Trigger = class("Q7711803Trigger", GadgetActorProxy)
Q7711803Trigger.defaultAlias = "Q7711803Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711803Trigger:OnPostDataPrepare()
    print("Q7711803Trigger - OnPostDataPrepare")
    this = self
end

function Q7711803Trigger:OnPostComponentPrepare()
    print("Q7711803Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711803Trigger:TriggerIn()
    print("Q7711803Trigger - TriggerIn")
    actorMgr:GetActor("77118"):QuestNarratorTask(datas.Narrator_2, nil)
    this:DestroySelf()
end

function Q7711803Trigger:PreTriggerIn()
    print("Q7711803Trigger - PreTriggerIn")
end

function Q7711803Trigger:LightUpTriggerIn()
    print("Q7711803Trigger - LightUpTriggerIn")
end

function Q7711803Trigger:TriggerOut()
    print("Q7711803Trigger - TriggerOut")
    this:DestroySelf()
end

return Q7711803Trigger
