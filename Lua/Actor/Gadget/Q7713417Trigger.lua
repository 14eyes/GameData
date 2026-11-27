require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713417Trigger = class("Q7713417Trigger", GadgetActorProxy)
Q7713417Trigger.defaultAlias = "Q7713417Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713417Trigger:OnPostDataPrepare()
    print("Q7713417Trigger - OnPostDataPrepare")
    this = self
end

function Q7713417Trigger:OnPostComponentPrepare()
    print("Q7713417Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713417Trigger:TriggerIn()
    print("Q7713417Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713417)
    this:DestroySelf()
end

function Q7713417Trigger:PreTriggerIn()
    print("Q7713417Trigger - PreTriggerIn")
end

function Q7713417Trigger:LightUpTriggerIn()
    print("Q7713417Trigger - LightUpTriggerIn")
end

function Q7713417Trigger:TriggerOut()
    print("Q7713417Trigger - TriggerOut")
end

return Q7713417Trigger
