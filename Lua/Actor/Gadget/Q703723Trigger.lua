require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703723Trigger = class("Q703723Trigger", GadgetActorProxy)
Q703723Trigger.defaultAlias = "Q703723Trigger"
local Q7037ClientConfig = require("Quest/Client/Q7037ClientConfig")

local this
local subIDs = Q7037ClientConfig.SubIDs
local datas = Q7037ClientConfig.Datas
local npcs = Q7037ClientConfig.Npcs
local points = Q7037ClientConfig.Points

function Q703723Trigger:OnPostDataPrepare()
    print("Q703723Trigger - OnPostDataPrepare")
    this = self
end

function Q703723Trigger:OnPostComponentPrepare()
    print("Q703723Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7037)
end

function Q703723Trigger:TriggerIn()
    print("Q703723Trigger - TriggerIn")
    actorMgr:GetActor("7037"):TransmitPlayerWithQuestIdByData(703723, 1, datas.TransmitDatablack, nil, nil, nil)
    this:DestroySelf()
end

function Q703723Trigger:PreTriggerIn()
    print("Q703723Trigger - PreTriggerIn")
end

function Q703723Trigger:LightUpTriggerIn()
    print("Q703723Trigger - LightUpTriggerIn")
end

function Q703723Trigger:TriggerOut()
    print("Q703723Trigger - TriggerOut")
end

return Q703723Trigger
