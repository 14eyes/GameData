require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713568Trigger = class("Q7713568Trigger", GadgetActorProxy)
Q7713568Trigger.defaultAlias = "Q7713568Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713568Trigger:OnPostDataPrepare()
    print("Q7713568Trigger - OnPostDataPrepare")
    this = self
end

function Q7713568Trigger:OnPostComponentPrepare()
    print("Q7713568Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(9, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713568Trigger:TriggerIn()
    print("Q7713568Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713568)
    this:DestroySelf()
end

function Q7713568Trigger:PreTriggerIn()
    print("Q7713568Trigger - PreTriggerIn")
end

function Q7713568Trigger:LightUpTriggerIn()
    print("Q7713568Trigger - LightUpTriggerIn")
end

function Q7713568Trigger:TriggerOut()
    print("Q7713568Trigger - TriggerOut")
end

return Q7713568Trigger
