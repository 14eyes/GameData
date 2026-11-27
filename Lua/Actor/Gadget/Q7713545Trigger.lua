require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713545Trigger = class("Q7713545Trigger", GadgetActorProxy)
Q7713545Trigger.defaultAlias = "Q7713545Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713545Trigger:OnPostDataPrepare()
    print("Q7713545Trigger - OnPostDataPrepare")
    this = self
end

function Q7713545Trigger:OnPostComponentPrepare()
    print("Q7713545Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(13, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713545Trigger:TriggerIn()
    print("Q7713545Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713545)
    this:DestroySelf()
end

function Q7713545Trigger:PreTriggerIn()
    print("Q7713545Trigger - PreTriggerIn")
end

function Q7713545Trigger:LightUpTriggerIn()
    print("Q7713545Trigger - LightUpTriggerIn")
end

function Q7713545Trigger:TriggerOut()
    print("Q7713545Trigger - TriggerOut")
end

return Q7713545Trigger
