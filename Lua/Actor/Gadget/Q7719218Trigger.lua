require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7719218Trigger = class("Q7719218Trigger", GadgetActorProxy)
Q7719218Trigger.defaultAlias = "Q7719218Trigger"
local Q77192ClientConfig = require("Quest/Client/Q77192ClientConfig")

local this
local subIDs = Q77192ClientConfig.SubIDs
local datas = Q77192ClientConfig.Datas
local npcs = Q77192ClientConfig.Npcs
local points = Q77192ClientConfig.Points

function Q7719218Trigger:OnPostDataPrepare()
    print("Q7719218Trigger - OnPostDataPrepare")
    this = self
end

function Q7719218Trigger:OnPostComponentPrepare()
    print("Q7719218Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77192)
end

function Q7719218Trigger:TriggerIn()
    print("Q7719218Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7719218})
    this:DestroySelf()
end

function Q7719218Trigger:PreTriggerIn()
    print("Q7719218Trigger - PreTriggerIn")
end

function Q7719218Trigger:LightUpTriggerIn()
    print("Q7719218Trigger - LightUpTriggerIn")
end

function Q7719218Trigger:TriggerOut()
    print("Q7719218Trigger - TriggerOut")
end

return Q7719218Trigger
