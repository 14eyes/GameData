require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703720Trigger = class("Q703720Trigger", GadgetActorProxy)
Q703720Trigger.defaultAlias = "Q703720Trigger"
local Q7037ClientConfig = require("Quest/Client/Q7037ClientConfig")

local this
local subIDs = Q7037ClientConfig.SubIDs
local datas = Q7037ClientConfig.Datas
local npcs = Q7037ClientConfig.Npcs
local points = Q7037ClientConfig.Points

function Q703720Trigger:OnPostDataPrepare()
    print("Q703720Trigger - OnPostDataPrepare")
    this = self
end

function Q703720Trigger:OnPostComponentPrepare()
    print("Q703720Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7037)
end

function Q703720Trigger:TriggerIn()
    print("Q703720Trigger - TriggerIn")
    actorMgr:GetActor("7037"):TransmitPlayerWithQuestIdByData(703720, 1, datas.TransmitDatablack, nil, nil, nil)
    this:DestroySelf()
end

function Q703720Trigger:PreTriggerIn()
    print("Q703720Trigger - PreTriggerIn")
end

function Q703720Trigger:LightUpTriggerIn()
    print("Q703720Trigger - LightUpTriggerIn")
end

function Q703720Trigger:TriggerOut()
    print("Q703720Trigger - TriggerOut")
end

return Q703720Trigger
