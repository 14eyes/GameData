require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713561Trigger = class("Q7713561Trigger", GadgetActorProxy)
Q7713561Trigger.defaultAlias = "Q7713561Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713561Trigger:OnPostDataPrepare()
    print("Q7713561Trigger - OnPostDataPrepare")
    this = self
end

function Q7713561Trigger:OnPostComponentPrepare()
    print("Q7713561Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713561Trigger:TriggerIn()
    print("Q7713561Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713561)
    this:DestroySelf()
end

function Q7713561Trigger:PreTriggerIn()
    print("Q7713561Trigger - PreTriggerIn")
end

function Q7713561Trigger:LightUpTriggerIn()
    print("Q7713561Trigger - LightUpTriggerIn")
end

function Q7713561Trigger:TriggerOut()
    print("Q7713561Trigger - TriggerOut")
end

return Q7713561Trigger
