require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713529Trigger = class("Q7713529Trigger", GadgetActorProxy)
Q7713529Trigger.defaultAlias = "Q7713529Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713529Trigger:OnPostDataPrepare()
    print("Q7713529Trigger - OnPostDataPrepare")
    this = self
end

function Q7713529Trigger:OnPostComponentPrepare()
    print("Q7713529Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(25, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713529Trigger:TriggerIn()
    print("Q7713529Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713529)
    this:DestroySelf()
end

function Q7713529Trigger:PreTriggerIn()
    print("Q7713529Trigger - PreTriggerIn")
end

function Q7713529Trigger:LightUpTriggerIn()
    print("Q7713529Trigger - LightUpTriggerIn")
end

function Q7713529Trigger:TriggerOut()
    print("Q7713529Trigger - TriggerOut")
end

return Q7713529Trigger
