require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711328Trigger = class("Q7711328Trigger", GadgetActorProxy)
Q7711328Trigger.defaultAlias = "Q7711328Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711328Trigger:OnPostDataPrepare()
    print("Q7711328Trigger - OnPostDataPrepare")
    this = self
end

function Q7711328Trigger:OnPostComponentPrepare()
    print("Q7711328Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(2, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711328Trigger:TriggerIn()
    print("Q7711328Trigger - TriggerIn")
    actorMgr:GetActor("77113"):QuestNarratorTask(datas.NarratorWithId_7711328, nil)
    this:DestroySelf()
end

function Q7711328Trigger:PreTriggerIn()
    print("Q7711328Trigger - PreTriggerIn")
end

function Q7711328Trigger:LightUpTriggerIn()
    print("Q7711328Trigger - LightUpTriggerIn")
end

function Q7711328Trigger:TriggerOut()
    print("Q7711328Trigger - TriggerOut")
end

return Q7711328Trigger
