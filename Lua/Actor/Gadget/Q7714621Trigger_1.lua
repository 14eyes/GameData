require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714621Trigger_1 = class("Q7714621Trigger_1", GadgetActorProxy)
Q7714621Trigger_1.defaultAlias = "Q7714621Trigger_1"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714621Trigger_1:OnPostDataPrepare()
    print("Q7714621Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q7714621Trigger_1:OnPostComponentPrepare()
    print("Q7714621Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714621Trigger_1:TriggerIn()
    print("Q7714621Trigger_1 - TriggerIn")
    actorMgr:GetActor("77146"):QuestNarratorTask(datas.NarratorWithId_7714603, nil)
    this:DestroySelf()
end

function Q7714621Trigger_1:PreTriggerIn()
    print("Q7714621Trigger_1 - PreTriggerIn")
end

function Q7714621Trigger_1:LightUpTriggerIn()
    print("Q7714621Trigger_1 - LightUpTriggerIn")
end

function Q7714621Trigger_1:TriggerOut()
    print("Q7714621Trigger_1 - TriggerOut")
end

return Q7714621Trigger_1
