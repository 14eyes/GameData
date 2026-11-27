require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7719217Trigger = class("Q7719217Trigger", GadgetActorProxy)
Q7719217Trigger.defaultAlias = "Q7719217Trigger"
local Q77192ClientConfig = require("Quest/Client/Q77192ClientConfig")

local this
local subIDs = Q77192ClientConfig.SubIDs
local datas = Q77192ClientConfig.Datas
local npcs = Q77192ClientConfig.Npcs
local points = Q77192ClientConfig.Points

function Q7719217Trigger:OnPostDataPrepare()
    print("Q7719217Trigger - OnPostDataPrepare")
    this = self
end

function Q7719217Trigger:OnPostComponentPrepare()
    print("Q7719217Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77192)
end

function Q7719217Trigger:TriggerIn()
    print("Q7719217Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7719217})
    this:DestroySelf()
end

function Q7719217Trigger:PreTriggerIn()
    print("Q7719217Trigger - PreTriggerIn")
end

function Q7719217Trigger:LightUpTriggerIn()
    print("Q7719217Trigger - LightUpTriggerIn")
end

function Q7719217Trigger:TriggerOut()
    print("Q7719217Trigger - TriggerOut")
end

return Q7719217Trigger
