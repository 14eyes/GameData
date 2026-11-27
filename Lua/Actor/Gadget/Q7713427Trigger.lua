require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713427Trigger = class("Q7713427Trigger", GadgetActorProxy)
Q7713427Trigger.defaultAlias = "Q7713427Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713427Trigger:OnPostDataPrepare()
    print("Q7713427Trigger - OnPostDataPrepare")
    this = self
end

function Q7713427Trigger:OnPostComponentPrepare()
    print("Q7713427Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713427Trigger:TriggerIn()
    print("Q7713427Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7722401)
    this:DestroySelf()
end

function Q7713427Trigger:PreTriggerIn()
    print("Q7713427Trigger - PreTriggerIn")
end

function Q7713427Trigger:LightUpTriggerIn()
    print("Q7713427Trigger - LightUpTriggerIn")
end

function Q7713427Trigger:TriggerOut()
    print("Q7713427Trigger - TriggerOut")
end

return Q7713427Trigger
