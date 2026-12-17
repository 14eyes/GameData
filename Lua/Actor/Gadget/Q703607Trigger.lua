require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703607Trigger = class("Q703607Trigger", GadgetActorProxy)
Q703607Trigger.defaultAlias = "Q703607Trigger"
local Q7036ClientConfig = require("Quest/Client/Q7036ClientConfig")

local this
local subIDs = Q7036ClientConfig.SubIDs
local datas = Q7036ClientConfig.Datas
local npcs = Q7036ClientConfig.Npcs
local points = Q7036ClientConfig.Points

function Q703607Trigger:OnPostDataPrepare()
    print("Q703607Trigger - OnPostDataPrepare")
    this = self
end

function Q703607Trigger:OnPostComponentPrepare()
    print("Q703607Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(60, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7036)
end

function Q703607Trigger:TriggerIn()
    print("Q703607Trigger - TriggerIn")
    actorMgr:GetActor("7036"):TransmitPlayerWithQuestIdByData(703607, 2, datas.TransmitDatablack, nil, nil, nil)
    this:DestroySelf()
end

function Q703607Trigger:PreTriggerIn()
    print("Q703607Trigger - PreTriggerIn")
end

function Q703607Trigger:LightUpTriggerIn()
    print("Q703607Trigger - LightUpTriggerIn")
end

function Q703607Trigger:TriggerOut()
    print("Q703607Trigger - TriggerOut")
end

return Q703607Trigger
