require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713660Trigger = class("Q7713660Trigger", GadgetActorProxy)
Q7713660Trigger.defaultAlias = "Q7713660Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713660Trigger:OnPostDataPrepare()
    print("Q7713660Trigger - OnPostDataPrepare")
    this = self
end

function Q7713660Trigger:OnPostComponentPrepare()
    print("Q7713660Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(6, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713660Trigger:TriggerIn()
    print("Q7713660Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7713660})
    this:DestroySelf()
end

function Q7713660Trigger:PreTriggerIn()
    print("Q7713660Trigger - PreTriggerIn")
end

function Q7713660Trigger:LightUpTriggerIn()
    print("Q7713660Trigger - LightUpTriggerIn")
end

function Q7713660Trigger:TriggerOut()
    print("Q7713660Trigger - TriggerOut")
end

return Q7713660Trigger
