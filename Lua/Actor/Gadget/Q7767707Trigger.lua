require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7767707Trigger = class("Q7767707Trigger", GadgetActorProxy)
Q7767707Trigger.defaultAlias = "Q7767707Trigger"
local Q77677ClientConfig = require("Quest/Client/Q77677ClientConfig")

local this
local subIDs = Q77677ClientConfig.SubIDs
local datas = Q77677ClientConfig.Datas
local npcs = Q77677ClientConfig.Npcs
local points = Q77677ClientConfig.Points

function Q7767707Trigger:OnPostDataPrepare()
    print("Q7767707Trigger - OnPostDataPrepare")
    this = self
end

function Q7767707Trigger:OnPostComponentPrepare()
    print("Q7767707Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77677)
end

function Q7767707Trigger:TriggerIn()
    print("Q7767707Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7767707})
    this:DestroySelf()
end

function Q7767707Trigger:PreTriggerIn()
    print("Q7767707Trigger - PreTriggerIn")
end

function Q7767707Trigger:LightUpTriggerIn()
    print("Q7767707Trigger - LightUpTriggerIn")
end

function Q7767707Trigger:TriggerOut()
    print("Q7767707Trigger - TriggerOut")
end

return Q7767707Trigger
