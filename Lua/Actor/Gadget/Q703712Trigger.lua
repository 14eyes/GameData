require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703712Trigger = class("Q703712Trigger", GadgetActorProxy)
Q703712Trigger.defaultAlias = "Q703712Trigger"
local Q7037ClientConfig = require("Quest/Client/Q7037ClientConfig")

local this
local subIDs = Q7037ClientConfig.SubIDs
local datas = Q7037ClientConfig.Datas
local npcs = Q7037ClientConfig.Npcs
local points = Q7037ClientConfig.Points

function Q703712Trigger:OnPostDataPrepare()
    print("Q703712Trigger - OnPostDataPrepare")
    this = self
end

function Q703712Trigger:OnPostComponentPrepare()
    print("Q703712Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7037)
end

function Q703712Trigger:TriggerIn()
    print("Q703712Trigger - TriggerIn")
    actorMgr:GetActor("7037"):TransmitPlayerWithQuestIdByData(703712, 1, datas.TransmitDatablack, nil, nil, nil)
end

function Q703712Trigger:PreTriggerIn()
    print("Q703712Trigger - PreTriggerIn")
end

function Q703712Trigger:LightUpTriggerIn()
    print("Q703712Trigger - LightUpTriggerIn")
end

function Q703712Trigger:TriggerOut()
    print("Q703712Trigger - TriggerOut")
end

return Q703712Trigger
