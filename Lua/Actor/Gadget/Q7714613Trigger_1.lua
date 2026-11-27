require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714613Trigger_1 = class("Q7714613Trigger_1", GadgetActorProxy)
Q7714613Trigger_1.defaultAlias = "Q7714613Trigger_1"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714613Trigger_1:OnPostDataPrepare()
    print("Q7714613Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q7714613Trigger_1:OnPostComponentPrepare()
    print("Q7714613Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(20.84836, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714613Trigger_1:TriggerIn()
    print("Q7714613Trigger_1 - TriggerIn")
    actorMgr:GetActor("77146"):QuestNarratorTask(datas.NarratorWithId_7714613, nil)
    this:DestroySelf()
end

function Q7714613Trigger_1:PreTriggerIn()
    print("Q7714613Trigger_1 - PreTriggerIn")
    actorMgr:GetActor("77146"):EnterSceneLookCamera({x = 9777.586, y = 184.3, z = 3820.823}, 0, 2, false, false)
end

function Q7714613Trigger_1:LightUpTriggerIn()
    print("Q7714613Trigger_1 - LightUpTriggerIn")
end

function Q7714613Trigger_1:TriggerOut()
    print("Q7714613Trigger_1 - TriggerOut")
end

return Q7714613Trigger_1
