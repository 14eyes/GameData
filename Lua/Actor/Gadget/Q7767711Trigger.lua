require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7767711Trigger = class("Q7767711Trigger", GadgetActorProxy)
Q7767711Trigger.defaultAlias = "Q7767711Trigger"
local Q77677ClientConfig = require("Quest/Client/Q77677ClientConfig")

local this
local subIDs = Q77677ClientConfig.SubIDs
local datas = Q77677ClientConfig.Datas
local npcs = Q77677ClientConfig.Npcs
local points = Q77677ClientConfig.Points

function Q7767711Trigger:OnPostDataPrepare()
    print("Q7767711Trigger - OnPostDataPrepare")
    this = self
end

function Q7767711Trigger:OnPostComponentPrepare()
    print("Q7767711Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77677)
end

function Q7767711Trigger:TriggerIn()
    print("Q7767711Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7767711})
    this:DestroySelf()
end

function Q7767711Trigger:PreTriggerIn()
    print("Q7767711Trigger - PreTriggerIn")
end

function Q7767711Trigger:LightUpTriggerIn()
    print("Q7767711Trigger - LightUpTriggerIn")
end

function Q7767711Trigger:TriggerOut()
    print("Q7767711Trigger - TriggerOut")
end

return Q7767711Trigger
