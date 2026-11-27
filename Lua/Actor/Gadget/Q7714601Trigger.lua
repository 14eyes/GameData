require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714601Trigger = class("Q7714601Trigger", GadgetActorProxy)
Q7714601Trigger.defaultAlias = "Q7714601Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714601Trigger:OnPostDataPrepare()
    print("Q7714601Trigger - OnPostDataPrepare")
    this = self
end

function Q7714601Trigger:OnPostComponentPrepare()
    print("Q7714601Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714601Trigger:TriggerIn()
    print("Q7714601Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7714601)
    this:DestroySelf()
end

function Q7714601Trigger:PreTriggerIn()
    print("Q7714601Trigger - PreTriggerIn")
end

function Q7714601Trigger:LightUpTriggerIn()
    print("Q7714601Trigger - LightUpTriggerIn")
end

function Q7714601Trigger:TriggerOut()
    print("Q7714601Trigger - TriggerOut")
end

return Q7714601Trigger
