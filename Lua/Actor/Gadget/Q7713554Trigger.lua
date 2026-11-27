require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713554Trigger = class("Q7713554Trigger", GadgetActorProxy)
Q7713554Trigger.defaultAlias = "Q7713554Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713554Trigger:OnPostDataPrepare()
    print("Q7713554Trigger - OnPostDataPrepare")
    this = self
end

function Q7713554Trigger:OnPostComponentPrepare()
    print("Q7713554Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713554Trigger:TriggerIn()
    print("Q7713554Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713554)
    this:DestroySelf()
end

function Q7713554Trigger:PreTriggerIn()
    print("Q7713554Trigger - PreTriggerIn")
end

function Q7713554Trigger:LightUpTriggerIn()
    print("Q7713554Trigger - LightUpTriggerIn")
end

function Q7713554Trigger:TriggerOut()
    print("Q7713554Trigger - TriggerOut")
end

return Q7713554Trigger
