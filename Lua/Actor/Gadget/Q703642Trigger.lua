require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703642Trigger = class("Q703642Trigger", GadgetActorProxy)
Q703642Trigger.defaultAlias = "Q703642Trigger"
local Q7036ClientConfig = require("Quest/Client/Q7036ClientConfig")

local this
local subIDs = Q7036ClientConfig.SubIDs
local datas = Q7036ClientConfig.Datas
local npcs = Q7036ClientConfig.Npcs
local points = Q7036ClientConfig.Points

function Q703642Trigger:OnPostDataPrepare()
    print("Q703642Trigger - OnPostDataPrepare")
    this = self
end

function Q703642Trigger:OnPostComponentPrepare()
    print("Q703642Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7036)
end

function Q703642Trigger:TriggerIn()
    print("Q703642Trigger - TriggerIn")
    actorMgr:GetActor("7036"):TransmitPlayerWithQuestIdByData(703642, 2, datas.TransmitDatablack, nil, nil, nil)
    this:DestroySelf()
end

function Q703642Trigger:PreTriggerIn()
    print("Q703642Trigger - PreTriggerIn")
end

function Q703642Trigger:LightUpTriggerIn()
    print("Q703642Trigger - LightUpTriggerIn")
end

function Q703642Trigger:TriggerOut()
    print("Q703642Trigger - TriggerOut")
end

return Q703642Trigger
