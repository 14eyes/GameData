require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703502Trigger = class("Q703502Trigger", GadgetActorProxy)
Q703502Trigger.defaultAlias = "Q703502Trigger"
local Q7035ClientConfig = require("Quest/Client/Q7035ClientConfig")

local this
local subIDs = Q7035ClientConfig.SubIDs
local datas = Q7035ClientConfig.Datas
local npcs = Q7035ClientConfig.Npcs
local points = Q7035ClientConfig.Points

function Q703502Trigger:OnPostDataPrepare()
    print("Q703502Trigger - OnPostDataPrepare")
    this = self
end

function Q703502Trigger:OnPostComponentPrepare()
    print("Q703502Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7035)
end

function Q703502Trigger:TriggerIn()
    print("Q703502Trigger - TriggerIn")
    actorMgr:GetActor("7035"):TransmitPlayerWithQuestIdByData(703502, 2, datas.TransmitDataStop, nil, nil, nil)
    this:DestroySelf()
end

function Q703502Trigger:PreTriggerIn()
    print("Q703502Trigger - PreTriggerIn")
end

function Q703502Trigger:LightUpTriggerIn()
    print("Q703502Trigger - LightUpTriggerIn")
end

function Q703502Trigger:TriggerOut()
    print("Q703502Trigger - TriggerOut")
end

return Q703502Trigger
