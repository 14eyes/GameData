require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703602Trigger = class("Q703602Trigger", GadgetActorProxy)
Q703602Trigger.defaultAlias = "Q703602Trigger"
local Q7036ClientConfig = require("Quest/Client/Q7036ClientConfig")

local this
local subIDs = Q7036ClientConfig.SubIDs
local datas = Q7036ClientConfig.Datas
local npcs = Q7036ClientConfig.Npcs
local points = Q7036ClientConfig.Points

function Q703602Trigger:OnPostDataPrepare()
    print("Q703602Trigger - OnPostDataPrepare")
    this = self
end

function Q703602Trigger:OnPostComponentPrepare()
    print("Q703602Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7036)
end

function Q703602Trigger:TriggerIn()
    print("Q703602Trigger - TriggerIn")
    actorMgr:GetActor("7036"):TransmitPlayerWithQuestIdByData(703602, 1, datas.TransmitDatablack, nil, nil, nil)
    this:DestroySelf()
end

function Q703602Trigger:PreTriggerIn()
    print("Q703602Trigger - PreTriggerIn")
end

function Q703602Trigger:LightUpTriggerIn()
    print("Q703602Trigger - LightUpTriggerIn")
end

function Q703602Trigger:TriggerOut()
    print("Q703602Trigger - TriggerOut")
end

return Q703602Trigger
