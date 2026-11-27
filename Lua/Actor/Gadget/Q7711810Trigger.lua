require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711810Trigger = class("Q7711810Trigger", GadgetActorProxy)
Q7711810Trigger.defaultAlias = "Q7711810Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711810Trigger:OnPostDataPrepare()
    print("Q7711810Trigger - OnPostDataPrepare")
    this = self
end

function Q7711810Trigger:OnPostComponentPrepare()
    print("Q7711810Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(25, 20, 5, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711810Trigger:TriggerIn()
    print("Q7711810Trigger - TriggerIn")
    actorMgr:GetActor("77118"):QuestNarratorTask(datas.RecycleThreeDevicesHint, nil)
    this:DestroySelf()
end

function Q7711810Trigger:PreTriggerIn()
    print("Q7711810Trigger - PreTriggerIn")
end

function Q7711810Trigger:LightUpTriggerIn()
    print("Q7711810Trigger - LightUpTriggerIn")
end

function Q7711810Trigger:TriggerOut()
    print("Q7711810Trigger - TriggerOut")
end

return Q7711810Trigger
