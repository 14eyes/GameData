require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713514Trigger = class("Q7713514Trigger", GadgetActorProxy)
Q7713514Trigger.defaultAlias = "Q7713514Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713514Trigger:OnPostDataPrepare()
    print("Q7713514Trigger - OnPostDataPrepare")
    this = self
end

function Q7713514Trigger:OnPostComponentPrepare()
    print("Q7713514Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(16, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713514Trigger:TriggerIn()
    print("Q7713514Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713514)
    this:DestroySelf()
end

function Q7713514Trigger:PreTriggerIn()
    print("Q7713514Trigger - PreTriggerIn")
end

function Q7713514Trigger:LightUpTriggerIn()
    print("Q7713514Trigger - LightUpTriggerIn")
end

function Q7713514Trigger:TriggerOut()
    print("Q7713514Trigger - TriggerOut")
end

return Q7713514Trigger
