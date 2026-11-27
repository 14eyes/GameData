require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713510Trigger = class("Q7713510Trigger", GadgetActorProxy)
Q7713510Trigger.defaultAlias = "Q7713510Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713510Trigger:OnPostDataPrepare()
    print("Q7713510Trigger - OnPostDataPrepare")
    this = self
end

function Q7713510Trigger:OnPostComponentPrepare()
    print("Q7713510Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713510Trigger:TriggerIn()
    print("Q7713510Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713510)
    this:DestroySelf()
end

function Q7713510Trigger:PreTriggerIn()
    print("Q7713510Trigger - PreTriggerIn")
end

function Q7713510Trigger:LightUpTriggerIn()
    print("Q7713510Trigger - LightUpTriggerIn")
end

function Q7713510Trigger:TriggerOut()
    print("Q7713510Trigger - TriggerOut")
end

return Q7713510Trigger
