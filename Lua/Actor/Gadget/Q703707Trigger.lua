require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703707Trigger = class("Q703707Trigger", GadgetActorProxy)
Q703707Trigger.defaultAlias = "Q703707Trigger"
local Q7037ClientConfig = require("Quest/Client/Q7037ClientConfig")

local this
local subIDs = Q7037ClientConfig.SubIDs
local datas = Q7037ClientConfig.Datas
local npcs = Q7037ClientConfig.Npcs
local points = Q7037ClientConfig.Points

function Q703707Trigger:OnPostDataPrepare()
    print("Q703707Trigger - OnPostDataPrepare")
    this = self
end

function Q703707Trigger:OnPostComponentPrepare()
    print("Q703707Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7037)
end

function Q703707Trigger:TriggerIn()
    print("Q703707Trigger - TriggerIn")
    actorMgr:GetActor("7037"):TransmitPlayerWithQuestIdByData(703707, 1, datas.TransmitDatablack, nil, nil, nil)
end

function Q703707Trigger:PreTriggerIn()
    print("Q703707Trigger - PreTriggerIn")
end

function Q703707Trigger:LightUpTriggerIn()
    print("Q703707Trigger - LightUpTriggerIn")
end

function Q703707Trigger:TriggerOut()
    print("Q703707Trigger - TriggerOut")
end

return Q703707Trigger
