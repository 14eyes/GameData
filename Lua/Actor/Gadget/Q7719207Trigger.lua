require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7719207Trigger = class("Q7719207Trigger", GadgetActorProxy)
Q7719207Trigger.defaultAlias = "Q7719207Trigger"
local Q77192ClientConfig = require("Quest/Client/Q77192ClientConfig")

local this
local subIDs = Q77192ClientConfig.SubIDs
local datas = Q77192ClientConfig.Datas
local npcs = Q77192ClientConfig.Npcs
local points = Q77192ClientConfig.Points

function Q7719207Trigger:OnPostDataPrepare()
    print("Q7719207Trigger - OnPostDataPrepare")
    this = self
end

function Q7719207Trigger:OnPostComponentPrepare()
    print("Q7719207Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77192)
end

function Q7719207Trigger:TriggerIn()
    print("Q7719207Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7719207})
    this:DestroySelf()
end

function Q7719207Trigger:PreTriggerIn()
    print("Q7719207Trigger - PreTriggerIn")
end

function Q7719207Trigger:LightUpTriggerIn()
    print("Q7719207Trigger - LightUpTriggerIn")
end

function Q7719207Trigger:TriggerOut()
    print("Q7719207Trigger - TriggerOut")
end

return Q7719207Trigger
