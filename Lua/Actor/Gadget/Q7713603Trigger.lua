require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713603Trigger = class("Q7713603Trigger", GadgetActorProxy)
Q7713603Trigger.defaultAlias = "Q7713603Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713603Trigger:OnPostDataPrepare()
    print("Q7713603Trigger - OnPostDataPrepare")
    this = self
end

function Q7713603Trigger:OnPostComponentPrepare()
    print("Q7713603Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713603Trigger:TriggerIn()
    print("Q7713603Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7713603})
    this:DestroySelf()
end

function Q7713603Trigger:PreTriggerIn()
    print("Q7713603Trigger - PreTriggerIn")
end

function Q7713603Trigger:LightUpTriggerIn()
    print("Q7713603Trigger - LightUpTriggerIn")
end

function Q7713603Trigger:TriggerOut()
    print("Q7713603Trigger - TriggerOut")
end

return Q7713603Trigger
