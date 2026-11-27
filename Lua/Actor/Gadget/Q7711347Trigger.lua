require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711347Trigger = class("Q7711347Trigger", GadgetActorProxy)
Q7711347Trigger.defaultAlias = "Q7711347Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711347Trigger:OnPostDataPrepare()
    print("Q7711347Trigger - OnPostDataPrepare")
    this = self
end

function Q7711347Trigger:OnPostComponentPrepare()
    print("Q7711347Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(3, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711347Trigger:TriggerIn()
    print("Q7711347Trigger - TriggerIn")
    actorMgr:GetActor("77113"):QuestNarratorTask(datas.NarratorWithId_7711347, nil)
    this:DestroySelf()
end

function Q7711347Trigger:PreTriggerIn()
    print("Q7711347Trigger - PreTriggerIn")
end

function Q7711347Trigger:LightUpTriggerIn()
    print("Q7711347Trigger - LightUpTriggerIn")
end

function Q7711347Trigger:TriggerOut()
    print("Q7711347Trigger - TriggerOut")
end

return Q7711347Trigger
