require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713408Trigger = class("Q7713408Trigger", GadgetActorProxy)
Q7713408Trigger.defaultAlias = "Q7713408Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713408Trigger:OnPostDataPrepare()
    print("Q7713408Trigger - OnPostDataPrepare")
    this = self
end

function Q7713408Trigger:OnPostComponentPrepare()
    print("Q7713408Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713408Trigger:TriggerIn()
    print("Q7713408Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713408)
    this:DestroySelf()
end

function Q7713408Trigger:PreTriggerIn()
    print("Q7713408Trigger - PreTriggerIn")
end

function Q7713408Trigger:LightUpTriggerIn()
    print("Q7713408Trigger - LightUpTriggerIn")
end

function Q7713408Trigger:TriggerOut()
    print("Q7713408Trigger - TriggerOut")
end

return Q7713408Trigger
