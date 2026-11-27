require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713552Trigger = class("Q7713552Trigger", GadgetActorProxy)
Q7713552Trigger.defaultAlias = "Q7713552Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713552Trigger:OnPostDataPrepare()
    print("Q7713552Trigger - OnPostDataPrepare")
    this = self
end

function Q7713552Trigger:OnPostComponentPrepare()
    print("Q7713552Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(4, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713552Trigger:TriggerIn()
    print("Q7713552Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713552)
    this:DestroySelf()
end

function Q7713552Trigger:PreTriggerIn()
    print("Q7713552Trigger - PreTriggerIn")
end

function Q7713552Trigger:LightUpTriggerIn()
    print("Q7713552Trigger - LightUpTriggerIn")
end

function Q7713552Trigger:TriggerOut()
    print("Q7713552Trigger - TriggerOut")
end

return Q7713552Trigger
