require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711338Trigger = class("Q7711338Trigger", GadgetActorProxy)
Q7711338Trigger.defaultAlias = "Q7711338Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711338Trigger:OnPostDataPrepare()
    print("Q7711338Trigger - OnPostDataPrepare")
    this = self
end

function Q7711338Trigger:OnPostComponentPrepare()
    print("Q7711338Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(1.9235057, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711338Trigger:TriggerIn()
    print("Q7711338Trigger - TriggerIn")
    actorMgr:GetActor("77113"):QuestNarratorTask(datas.NarratorWithId_7711338, nil)
    this:DestroySelf()
end

function Q7711338Trigger:PreTriggerIn()
    print("Q7711338Trigger - PreTriggerIn")
end

function Q7711338Trigger:LightUpTriggerIn()
    print("Q7711338Trigger - LightUpTriggerIn")
end

function Q7711338Trigger:TriggerOut()
    print("Q7711338Trigger - TriggerOut")
end

return Q7711338Trigger
