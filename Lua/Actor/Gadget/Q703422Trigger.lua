require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703422Trigger = class("Q703422Trigger", GadgetActorProxy)
Q703422Trigger.defaultAlias = "Q703422Trigger"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703422Trigger:OnPostDataPrepare()
    print("Q703422Trigger - OnPostDataPrepare")
    this = self
end

function Q703422Trigger:OnPostComponentPrepare()
    print("Q703422Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703422Trigger:TriggerIn()
    print("Q703422Trigger - TriggerIn")
    actorMgr:GetActor("7034"):TransmitPlayerWithQuestIdByData(703422, 1, datas.TransmitData_01black, nil, nil, nil)
    this:DestroySelf()
end

function Q703422Trigger:PreTriggerIn()
    print("Q703422Trigger - PreTriggerIn")
end

function Q703422Trigger:LightUpTriggerIn()
    print("Q703422Trigger - LightUpTriggerIn")
end

function Q703422Trigger:TriggerOut()
    print("Q703422Trigger - TriggerOut")
end

return Q703422Trigger
