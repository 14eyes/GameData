require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714603Trigger = class("Q7714603Trigger", GadgetActorProxy)
Q7714603Trigger.defaultAlias = "Q7714603Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714603Trigger:OnPostDataPrepare()
    print("Q7714603Trigger - OnPostDataPrepare")
    this = self
end

function Q7714603Trigger:OnPostComponentPrepare()
    print("Q7714603Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(28.39388, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714603Trigger:TriggerIn()
    print("Q7714603Trigger - TriggerIn")
    actorMgr:GetActor("77146"):EnterSceneLookCamera({x = 9935.06, y = -320.71, z = 4395.87}, 0, 2, false, false)
    this:DestroySelf()
end

function Q7714603Trigger:PreTriggerIn()
    print("Q7714603Trigger - PreTriggerIn")
    actorMgr:GetActor("77146"):QuestNarratorTask(datas.NarratorWithId7714603, nil)
end

function Q7714603Trigger:LightUpTriggerIn()
    print("Q7714603Trigger - LightUpTriggerIn")
end

function Q7714603Trigger:TriggerOut()
    print("Q7714603Trigger - TriggerOut")
end

return Q7714603Trigger
