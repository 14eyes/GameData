require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713636Trigger = class("Q7713636Trigger", GadgetActorProxy)
Q7713636Trigger.defaultAlias = "Q7713636Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713636Trigger:OnPostDataPrepare()
    print("Q7713636Trigger - OnPostDataPrepare")
    this = self
end

function Q7713636Trigger:OnPostComponentPrepare()
    print("Q7713636Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713636Trigger:TriggerIn()
    print("Q7713636Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7713636})
    this:DestroySelf()
end

function Q7713636Trigger:PreTriggerIn()
    print("Q7713636Trigger - PreTriggerIn")
end

function Q7713636Trigger:LightUpTriggerIn()
    print("Q7713636Trigger - LightUpTriggerIn")
end

function Q7713636Trigger:TriggerOut()
    print("Q7713636Trigger - TriggerOut")
end

return Q7713636Trigger
