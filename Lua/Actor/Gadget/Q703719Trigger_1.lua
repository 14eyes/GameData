require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703719Trigger_1 = class("Q703719Trigger_1", GadgetActorProxy)
Q703719Trigger_1.defaultAlias = "Q703719Trigger_1"
local Q7037ClientConfig = require("Quest/Client/Q7037ClientConfig")

local this
local subIDs = Q7037ClientConfig.SubIDs
local datas = Q7037ClientConfig.Datas
local npcs = Q7037ClientConfig.Npcs
local points = Q7037ClientConfig.Points

function Q703719Trigger_1:OnPostDataPrepare()
    print("Q703719Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q703719Trigger_1:OnPostComponentPrepare()
    print("Q703719Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(200, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7037)
end

function Q703719Trigger_1:TriggerIn()
    print("Q703719Trigger_1 - TriggerIn")
    actorMgr:GetActor("7037"):TransmitPlayerWithQuestIdByData(703719, 1, datas.TransmitDatablack, nil, nil, nil)
    this:DestroySelf()
end

function Q703719Trigger_1:PreTriggerIn()
    print("Q703719Trigger_1 - PreTriggerIn")
end

function Q703719Trigger_1:LightUpTriggerIn()
    print("Q703719Trigger_1 - LightUpTriggerIn")
end

function Q703719Trigger_1:TriggerOut()
    print("Q703719Trigger_1 - TriggerOut")
end

return Q703719Trigger_1
