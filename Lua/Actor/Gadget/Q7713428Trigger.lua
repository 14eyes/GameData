require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713428Trigger = class("Q7713428Trigger", GadgetActorProxy)
Q7713428Trigger.defaultAlias = "Q7713428Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713428Trigger:OnPostDataPrepare()
    print("Q7713428Trigger - OnPostDataPrepare")
    this = self
end

function Q7713428Trigger:OnPostComponentPrepare()
    print("Q7713428Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713428Trigger:TriggerIn()
    print("Q7713428Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713428)
    this:DestroySelf()
end

function Q7713428Trigger:PreTriggerIn()
    print("Q7713428Trigger - PreTriggerIn")
end

function Q7713428Trigger:LightUpTriggerIn()
    print("Q7713428Trigger - LightUpTriggerIn")
end

function Q7713428Trigger:TriggerOut()
    print("Q7713428Trigger - TriggerOut")
end

return Q7713428Trigger
