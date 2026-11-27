require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713647Trigger = class("Q7713647Trigger", GadgetActorProxy)
Q7713647Trigger.defaultAlias = "Q7713647Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713647Trigger:OnPostDataPrepare()
    print("Q7713647Trigger - OnPostDataPrepare")
    this = self
end

function Q7713647Trigger:OnPostComponentPrepare()
    print("Q7713647Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713647Trigger:TriggerIn()
    print("Q7713647Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713647)
    this:DestroySelf()
end

function Q7713647Trigger:PreTriggerIn()
    print("Q7713647Trigger - PreTriggerIn")
end

function Q7713647Trigger:LightUpTriggerIn()
    print("Q7713647Trigger - LightUpTriggerIn")
end

function Q7713647Trigger:TriggerOut()
    print("Q7713647Trigger - TriggerOut")
end

return Q7713647Trigger
