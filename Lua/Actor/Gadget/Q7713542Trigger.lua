require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713542Trigger = class("Q7713542Trigger", GadgetActorProxy)
Q7713542Trigger.defaultAlias = "Q7713542Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713542Trigger:OnPostDataPrepare()
    print("Q7713542Trigger - OnPostDataPrepare")
    this = self
end

function Q7713542Trigger:OnPostComponentPrepare()
    print("Q7713542Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713542Trigger:TriggerIn()
    print("Q7713542Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713542)
    this:DestroySelf()
end

function Q7713542Trigger:PreTriggerIn()
    print("Q7713542Trigger - PreTriggerIn")
end

function Q7713542Trigger:LightUpTriggerIn()
    print("Q7713542Trigger - LightUpTriggerIn")
end

function Q7713542Trigger:TriggerOut()
    print("Q7713542Trigger - TriggerOut")
end

return Q7713542Trigger
