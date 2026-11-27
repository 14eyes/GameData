require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7719205Trigger = class("Q7719205Trigger", GadgetActorProxy)
Q7719205Trigger.defaultAlias = "Q7719205Trigger"
local Q77192ClientConfig = require("Quest/Client/Q77192ClientConfig")

local this
local subIDs = Q77192ClientConfig.SubIDs
local datas = Q77192ClientConfig.Datas
local npcs = Q77192ClientConfig.Npcs
local points = Q77192ClientConfig.Points

function Q7719205Trigger:OnPostDataPrepare()
    print("Q7719205Trigger - OnPostDataPrepare")
    this = self
end

function Q7719205Trigger:OnPostComponentPrepare()
    print("Q7719205Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(1, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77192)
end

function Q7719205Trigger:TriggerIn()
    print("Q7719205Trigger - TriggerIn")
    this:DestroySelf()
end

function Q7719205Trigger:PreTriggerIn()
    print("Q7719205Trigger - PreTriggerIn")
end

function Q7719205Trigger:LightUpTriggerIn()
    print("Q7719205Trigger - LightUpTriggerIn")
end

function Q7719205Trigger:TriggerOut()
    print("Q7719205Trigger - TriggerOut")
end

return Q7719205Trigger
