require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714611Trigger = class("Q7714611Trigger", GadgetActorProxy)
Q7714611Trigger.defaultAlias = "Q7714611Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714611Trigger:OnPostDataPrepare()
    print("Q7714611Trigger - OnPostDataPrepare")
    this = self
end

function Q7714611Trigger:OnPostComponentPrepare()
    print("Q7714611Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(22, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714611Trigger:TriggerIn()
    print("Q7714611Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7714611})
    this:DestroySelf()
end

function Q7714611Trigger:PreTriggerIn()
    print("Q7714611Trigger - PreTriggerIn")
end

function Q7714611Trigger:LightUpTriggerIn()
    print("Q7714611Trigger - LightUpTriggerIn")
end

function Q7714611Trigger:TriggerOut()
    print("Q7714611Trigger - TriggerOut")
end

return Q7714611Trigger
