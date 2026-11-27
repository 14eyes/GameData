require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714613Trigger = class("Q7714613Trigger", GadgetActorProxy)
Q7714613Trigger.defaultAlias = "Q7714613Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714613Trigger:OnPostDataPrepare()
    print("Q7714613Trigger - OnPostDataPrepare")
    this = self
end

function Q7714613Trigger:OnPostComponentPrepare()
    print("Q7714613Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(17.75308, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714613Trigger:TriggerIn()
    print("Q7714613Trigger - TriggerIn")
    actorMgr:GetActor("77146"):QuestNarratorTask(datas.NarratorWithId_771461301, nil)
    actorUtils.FinishQuestID(false, 7714613)
    this:DestroySelf()
end

function Q7714613Trigger:PreTriggerIn()
    print("Q7714613Trigger - PreTriggerIn")
end

function Q7714613Trigger:LightUpTriggerIn()
    print("Q7714613Trigger - LightUpTriggerIn")
end

function Q7714613Trigger:TriggerOut()
    print("Q7714613Trigger - TriggerOut")
end

return Q7714613Trigger
