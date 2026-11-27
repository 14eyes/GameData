require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713544Trigger = class("Q7713544Trigger", GadgetActorProxy)
Q7713544Trigger.defaultAlias = "Q7713544Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713544Trigger:OnPostDataPrepare()
    print("Q7713544Trigger - OnPostDataPrepare")
    this = self
end

function Q7713544Trigger:OnPostComponentPrepare()
    print("Q7713544Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713544Trigger:TriggerIn()
    print("Q7713544Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713544)
    this:DestroySelf()
end

function Q7713544Trigger:PreTriggerIn()
    print("Q7713544Trigger - PreTriggerIn")
end

function Q7713544Trigger:LightUpTriggerIn()
    print("Q7713544Trigger - LightUpTriggerIn")
end

function Q7713544Trigger:TriggerOut()
    print("Q7713544Trigger - TriggerOut")
end

return Q7713544Trigger
