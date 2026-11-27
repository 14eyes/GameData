require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713415Trigger = class("Q7713415Trigger", GadgetActorProxy)
Q7713415Trigger.defaultAlias = "Q7713415Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713415Trigger:OnPostDataPrepare()
    print("Q7713415Trigger - OnPostDataPrepare")
    this = self
end

function Q7713415Trigger:OnPostComponentPrepare()
    print("Q7713415Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713415Trigger:TriggerIn()
    print("Q7713415Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713415)
    this:DestroySelf()
end

function Q7713415Trigger:PreTriggerIn()
    print("Q7713415Trigger - PreTriggerIn")
end

function Q7713415Trigger:LightUpTriggerIn()
    print("Q7713415Trigger - LightUpTriggerIn")
end

function Q7713415Trigger:TriggerOut()
    print("Q7713415Trigger - TriggerOut")
end

return Q7713415Trigger
