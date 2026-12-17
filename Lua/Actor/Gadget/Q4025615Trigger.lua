require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q4025615Trigger = class("Q4025615Trigger", GadgetActorProxy)
Q4025615Trigger.defaultAlias = "Q4025615Trigger"
local Q40256ClientConfig = require("Quest/Client/Q40256ClientConfig")

local this
local subIDs = Q40256ClientConfig.SubIDs
local datas = Q40256ClientConfig.Datas
local npcs = Q40256ClientConfig.Npcs
local points = Q40256ClientConfig.Points

function Q4025615Trigger:OnPostDataPrepare()
    print("Q4025615Trigger - OnPostDataPrepare")
    this = self
end

function Q4025615Trigger:OnPostComponentPrepare()
    print("Q4025615Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 40256)
end

function Q4025615Trigger:TriggerIn()
    print("Q4025615Trigger - TriggerIn")
    actorMgr:GetActor("40256"):RemoveLocalGadget(73233004, "1")
    actorMgr:GetActor("40256"):NatsaurusVehicleOff()
    this:DestroySelf()
end

function Q4025615Trigger:PreTriggerIn()
    print("Q4025615Trigger - PreTriggerIn")
end

function Q4025615Trigger:LightUpTriggerIn()
    print("Q4025615Trigger - LightUpTriggerIn")
end

function Q4025615Trigger:TriggerOut()
    print("Q4025615Trigger - TriggerOut")
end

return Q4025615Trigger
