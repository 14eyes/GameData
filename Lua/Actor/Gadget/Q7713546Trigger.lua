require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713546Trigger = class("Q7713546Trigger", GadgetActorProxy)
Q7713546Trigger.defaultAlias = "Q7713546Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713546Trigger:OnPostDataPrepare()
    print("Q7713546Trigger - OnPostDataPrepare")
    this = self
end

function Q7713546Trigger:OnPostComponentPrepare()
    print("Q7713546Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713546Trigger:TriggerIn()
    print("Q7713546Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713546)
    this:DestroySelf()
end

function Q7713546Trigger:PreTriggerIn()
    print("Q7713546Trigger - PreTriggerIn")
end

function Q7713546Trigger:LightUpTriggerIn()
    print("Q7713546Trigger - LightUpTriggerIn")
end

function Q7713546Trigger:TriggerOut()
    print("Q7713546Trigger - TriggerOut")
end

return Q7713546Trigger
