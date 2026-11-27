require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713511Trigger = class("Q7713511Trigger", GadgetActorProxy)
Q7713511Trigger.defaultAlias = "Q7713511Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713511Trigger:OnPostDataPrepare()
    print("Q7713511Trigger - OnPostDataPrepare")
    this = self
end

function Q7713511Trigger:OnPostComponentPrepare()
    print("Q7713511Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713511Trigger:TriggerIn()
    print("Q7713511Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713511)
    this:DestroySelf()
end

function Q7713511Trigger:PreTriggerIn()
    print("Q7713511Trigger - PreTriggerIn")
end

function Q7713511Trigger:LightUpTriggerIn()
    print("Q7713511Trigger - LightUpTriggerIn")
end

function Q7713511Trigger:TriggerOut()
    print("Q7713511Trigger - TriggerOut")
end

return Q7713511Trigger
