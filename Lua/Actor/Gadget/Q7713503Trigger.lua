require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713503Trigger = class("Q7713503Trigger", GadgetActorProxy)
Q7713503Trigger.defaultAlias = "Q7713503Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713503Trigger:OnPostDataPrepare()
    print("Q7713503Trigger - OnPostDataPrepare")
    this = self
end

function Q7713503Trigger:OnPostComponentPrepare()
    print("Q7713503Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713503Trigger:TriggerIn()
    print("Q7713503Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713503)
    this:DestroySelf()
end

function Q7713503Trigger:PreTriggerIn()
    print("Q7713503Trigger - PreTriggerIn")
end

function Q7713503Trigger:LightUpTriggerIn()
    print("Q7713503Trigger - LightUpTriggerIn")
end

function Q7713503Trigger:TriggerOut()
    print("Q7713503Trigger - TriggerOut")
end

return Q7713503Trigger
