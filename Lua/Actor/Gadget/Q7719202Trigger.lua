require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7719202Trigger = class("Q7719202Trigger", GadgetActorProxy)
Q7719202Trigger.defaultAlias = "Q7719202Trigger"
local Q77192ClientConfig = require("Quest/Client/Q77192ClientConfig")

local this
local subIDs = Q77192ClientConfig.SubIDs
local datas = Q77192ClientConfig.Datas
local npcs = Q77192ClientConfig.Npcs
local points = Q77192ClientConfig.Points

function Q7719202Trigger:OnPostDataPrepare()
    print("Q7719202Trigger - OnPostDataPrepare")
    this = self
end

function Q7719202Trigger:OnPostComponentPrepare()
    print("Q7719202Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(1, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77192)
end

function Q7719202Trigger:TriggerIn()
    print("Q7719202Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7719202})
    this:DestroySelf()
end

function Q7719202Trigger:PreTriggerIn()
    print("Q7719202Trigger - PreTriggerIn")
end

function Q7719202Trigger:LightUpTriggerIn()
    print("Q7719202Trigger - LightUpTriggerIn")
end

function Q7719202Trigger:TriggerOut()
    print("Q7719202Trigger - TriggerOut")
end

return Q7719202Trigger
