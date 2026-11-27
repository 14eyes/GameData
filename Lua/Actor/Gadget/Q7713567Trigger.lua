require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713567Trigger = class("Q7713567Trigger", GadgetActorProxy)
Q7713567Trigger.defaultAlias = "Q7713567Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713567Trigger:OnPostDataPrepare()
    print("Q7713567Trigger - OnPostDataPrepare")
    this = self
end

function Q7713567Trigger:OnPostComponentPrepare()
    print("Q7713567Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(6, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713567Trigger:TriggerIn()
    print("Q7713567Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713567)
    this:DestroySelf()
end

function Q7713567Trigger:PreTriggerIn()
    print("Q7713567Trigger - PreTriggerIn")
end

function Q7713567Trigger:LightUpTriggerIn()
    print("Q7713567Trigger - LightUpTriggerIn")
end

function Q7713567Trigger:TriggerOut()
    print("Q7713567Trigger - TriggerOut")
end

return Q7713567Trigger
