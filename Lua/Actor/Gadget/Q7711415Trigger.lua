require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711415Trigger = class("Q7711415Trigger", GadgetActorProxy)
Q7711415Trigger.defaultAlias = "Q7711415Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711415Trigger:OnPostDataPrepare()
    print("Q7711415Trigger - OnPostDataPrepare")
    this = self
end

function Q7711415Trigger:OnPostComponentPrepare()
    print("Q7711415Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(8, 12, 20, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711415Trigger:TriggerIn()
    print("Q7711415Trigger - TriggerIn")
    actorMgr:GetActor("77114"):QuestNarratorTask(datas.NarratorWithId7711415FindCore, nil)
    this:DestroySelf()
end

function Q7711415Trigger:PreTriggerIn()
    print("Q7711415Trigger - PreTriggerIn")
end

function Q7711415Trigger:LightUpTriggerIn()
    print("Q7711415Trigger - LightUpTriggerIn")
end

function Q7711415Trigger:TriggerOut()
    print("Q7711415Trigger - TriggerOut")
end

return Q7711415Trigger
