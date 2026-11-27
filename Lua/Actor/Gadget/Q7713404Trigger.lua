require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713404Trigger = class("Q7713404Trigger", GadgetActorProxy)
Q7713404Trigger.defaultAlias = "Q7713404Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713404Trigger:OnPostDataPrepare()
    print("Q7713404Trigger - OnPostDataPrepare")
    this = self
end

function Q7713404Trigger:OnPostComponentPrepare()
    print("Q7713404Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(200, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713404Trigger:TriggerIn()
    print("Q7713404Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713404)
    this:DestroySelf()
end

function Q7713404Trigger:PreTriggerIn()
    print("Q7713404Trigger - PreTriggerIn")
end

function Q7713404Trigger:LightUpTriggerIn()
    print("Q7713404Trigger - LightUpTriggerIn")
end

function Q7713404Trigger:TriggerOut()
    print("Q7713404Trigger - TriggerOut")
end

return Q7713404Trigger
