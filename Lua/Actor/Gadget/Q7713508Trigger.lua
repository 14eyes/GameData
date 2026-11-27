require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713508Trigger = class("Q7713508Trigger", GadgetActorProxy)
Q7713508Trigger.defaultAlias = "Q7713508Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713508Trigger:OnPostDataPrepare()
    print("Q7713508Trigger - OnPostDataPrepare")
    this = self
end

function Q7713508Trigger:OnPostComponentPrepare()
    print("Q7713508Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(12, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713508Trigger:TriggerIn()
    print("Q7713508Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713508)
    this:DestroySelf()
end

function Q7713508Trigger:PreTriggerIn()
    print("Q7713508Trigger - PreTriggerIn")
end

function Q7713508Trigger:LightUpTriggerIn()
    print("Q7713508Trigger - LightUpTriggerIn")
end

function Q7713508Trigger:TriggerOut()
    print("Q7713508Trigger - TriggerOut")
end

return Q7713508Trigger
