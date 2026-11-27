require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713438Trigger = class("Q7713438Trigger", GadgetActorProxy)
Q7713438Trigger.defaultAlias = "Q7713438Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713438Trigger:OnPostDataPrepare()
    print("Q7713438Trigger - OnPostDataPrepare")
    this = self
end

function Q7713438Trigger:OnPostComponentPrepare()
    print("Q7713438Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713438Trigger:TriggerIn()
    print("Q7713438Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713438)
    this:DestroySelf()
end

function Q7713438Trigger:PreTriggerIn()
    print("Q7713438Trigger - PreTriggerIn")
end

function Q7713438Trigger:LightUpTriggerIn()
    print("Q7713438Trigger - LightUpTriggerIn")
end

function Q7713438Trigger:TriggerOut()
    print("Q7713438Trigger - TriggerOut")
end

return Q7713438Trigger
