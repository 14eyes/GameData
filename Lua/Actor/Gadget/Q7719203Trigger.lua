require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7719203Trigger = class("Q7719203Trigger", GadgetActorProxy)
Q7719203Trigger.defaultAlias = "Q7719203Trigger"
local Q77192ClientConfig = require("Quest/Client/Q77192ClientConfig")

local this
local subIDs = Q77192ClientConfig.SubIDs
local datas = Q77192ClientConfig.Datas
local npcs = Q77192ClientConfig.Npcs
local points = Q77192ClientConfig.Points

function Q7719203Trigger:OnPostDataPrepare()
    print("Q7719203Trigger - OnPostDataPrepare")
    this = self
end

function Q7719203Trigger:OnPostComponentPrepare()
    print("Q7719203Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77192)
end

function Q7719203Trigger:TriggerIn()
    print("Q7719203Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7719203})
    this:DestroySelf()
end

function Q7719203Trigger:PreTriggerIn()
    print("Q7719203Trigger - PreTriggerIn")
end

function Q7719203Trigger:LightUpTriggerIn()
    print("Q7719203Trigger - LightUpTriggerIn")
end

function Q7719203Trigger:TriggerOut()
    print("Q7719203Trigger - TriggerOut")
end

return Q7719203Trigger
