require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713540Trigger = class("Q7713540Trigger", GadgetActorProxy)
Q7713540Trigger.defaultAlias = "Q7713540Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713540Trigger:OnPostDataPrepare()
    print("Q7713540Trigger - OnPostDataPrepare")
    this = self
end

function Q7713540Trigger:OnPostComponentPrepare()
    print("Q7713540Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(12, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713540Trigger:TriggerIn()
    print("Q7713540Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7713540})
    this:DestroySelf()
end

function Q7713540Trigger:PreTriggerIn()
    print("Q7713540Trigger - PreTriggerIn")
end

function Q7713540Trigger:LightUpTriggerIn()
    print("Q7713540Trigger - LightUpTriggerIn")
end

function Q7713540Trigger:TriggerOut()
    print("Q7713540Trigger - TriggerOut")
end

return Q7713540Trigger
