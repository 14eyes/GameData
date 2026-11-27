require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711811Trigger = class("Q7711811Trigger", GadgetActorProxy)
Q7711811Trigger.defaultAlias = "Q7711811Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711811Trigger:OnPostDataPrepare()
    print("Q7711811Trigger - OnPostDataPrepare")
    this = self
end

function Q7711811Trigger:OnPostComponentPrepare()
    print("Q7711811Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711811Trigger:TriggerIn()
    print("Q7711811Trigger - TriggerIn")
    actorMgr:GetActor("77118"):QuestNarratorTask(datas.NarratorWithIdRoboP, nil)
    this:DestroySelf()
end

function Q7711811Trigger:PreTriggerIn()
    print("Q7711811Trigger - PreTriggerIn")
end

function Q7711811Trigger:LightUpTriggerIn()
    print("Q7711811Trigger - LightUpTriggerIn")
end

function Q7711811Trigger:TriggerOut()
    print("Q7711811Trigger - TriggerOut")
end

return Q7711811Trigger
