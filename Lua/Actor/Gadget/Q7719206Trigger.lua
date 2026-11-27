require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7719206Trigger = class("Q7719206Trigger", GadgetActorProxy)
Q7719206Trigger.defaultAlias = "Q7719206Trigger"
local Q77192ClientConfig = require("Quest/Client/Q77192ClientConfig")

local this
local subIDs = Q77192ClientConfig.SubIDs
local datas = Q77192ClientConfig.Datas
local npcs = Q77192ClientConfig.Npcs
local points = Q77192ClientConfig.Points

function Q7719206Trigger:OnPostDataPrepare()
    print("Q7719206Trigger - OnPostDataPrepare")
    this = self
end

function Q7719206Trigger:OnPostComponentPrepare()
    print("Q7719206Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77192)
end

function Q7719206Trigger:TriggerIn()
    print("Q7719206Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7719206})
    this:DestroySelf()
end

function Q7719206Trigger:PreTriggerIn()
    print("Q7719206Trigger - PreTriggerIn")
end

function Q7719206Trigger:LightUpTriggerIn()
    print("Q7719206Trigger - LightUpTriggerIn")
end

function Q7719206Trigger:TriggerOut()
    print("Q7719206Trigger - TriggerOut")
end

return Q7719206Trigger
