require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713441Trigger = class("Q7713441Trigger", GadgetActorProxy)
Q7713441Trigger.defaultAlias = "Q7713441Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713441Trigger:OnPostDataPrepare()
    print("Q7713441Trigger - OnPostDataPrepare")
    this = self
end

function Q7713441Trigger:OnPostComponentPrepare()
    print("Q7713441Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(55, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713441Trigger:TriggerIn()
    print("Q7713441Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713441)
    this:DestroySelf()
end

function Q7713441Trigger:PreTriggerIn()
    print("Q7713441Trigger - PreTriggerIn")
end

function Q7713441Trigger:LightUpTriggerIn()
    print("Q7713441Trigger - LightUpTriggerIn")
end

function Q7713441Trigger:TriggerOut()
    print("Q7713441Trigger - TriggerOut")
end

return Q7713441Trigger
