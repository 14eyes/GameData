require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724804Trigger = class("Q7724804Trigger", GadgetActorProxy)
Q7724804Trigger.defaultAlias = "Q7724804Trigger"
local Q77248ClientConfig = require("Quest/Client/Q77248ClientConfig")

local this
local subIDs = Q77248ClientConfig.SubIDs
local datas = Q77248ClientConfig.Datas
local npcs = Q77248ClientConfig.Npcs
local points = Q77248ClientConfig.Points

function Q7724804Trigger:OnPostDataPrepare()
    print("Q7724804Trigger - OnPostDataPrepare")
    this = self
end

function Q7724804Trigger:OnPostComponentPrepare()
    print("Q7724804Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77248)
end

function Q7724804Trigger:TriggerIn()
    print("Q7724804Trigger - TriggerIn")
    actorMgr:GetActor("77248"):QuestNarratorTask(datas.NarratorWithId_7713417, nil)
    this:DestroySelf()
end

function Q7724804Trigger:PreTriggerIn()
    print("Q7724804Trigger - PreTriggerIn")
end

function Q7724804Trigger:LightUpTriggerIn()
    print("Q7724804Trigger - LightUpTriggerIn")
end

function Q7724804Trigger:TriggerOut()
    print("Q7724804Trigger - TriggerOut")
end

return Q7724804Trigger
