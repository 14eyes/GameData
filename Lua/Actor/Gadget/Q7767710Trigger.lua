require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7767710Trigger = class("Q7767710Trigger", GadgetActorProxy)
Q7767710Trigger.defaultAlias = "Q7767710Trigger"
local Q77677ClientConfig = require("Quest/Client/Q77677ClientConfig")

local this
local subIDs = Q77677ClientConfig.SubIDs
local datas = Q77677ClientConfig.Datas
local npcs = Q77677ClientConfig.Npcs
local points = Q77677ClientConfig.Points

function Q7767710Trigger:OnPostDataPrepare()
    print("Q7767710Trigger - OnPostDataPrepare")
    this = self
end

function Q7767710Trigger:OnPostComponentPrepare()
    print("Q7767710Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77677)
end

function Q7767710Trigger:TriggerIn()
    print("Q7767710Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7767710})
    this:DestroySelf()
end

function Q7767710Trigger:PreTriggerIn()
    print("Q7767710Trigger - PreTriggerIn")
end

function Q7767710Trigger:LightUpTriggerIn()
    print("Q7767710Trigger - LightUpTriggerIn")
end

function Q7767710Trigger:TriggerOut()
    print("Q7767710Trigger - TriggerOut")
end

return Q7767710Trigger
