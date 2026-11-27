require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713551Trigger = class("Q7713551Trigger", GadgetActorProxy)
Q7713551Trigger.defaultAlias = "Q7713551Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713551Trigger:OnPostDataPrepare()
    print("Q7713551Trigger - OnPostDataPrepare")
    this = self
end

function Q7713551Trigger:OnPostComponentPrepare()
    print("Q7713551Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(7.5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713551Trigger:TriggerIn()
    print("Q7713551Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713551)
    this:DestroySelf()
end

function Q7713551Trigger:PreTriggerIn()
    print("Q7713551Trigger - PreTriggerIn")
end

function Q7713551Trigger:LightUpTriggerIn()
    print("Q7713551Trigger - LightUpTriggerIn")
end

function Q7713551Trigger:TriggerOut()
    print("Q7713551Trigger - TriggerOut")
end

return Q7713551Trigger
