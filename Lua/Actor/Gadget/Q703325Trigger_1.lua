require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703325Trigger_1 = class("Q703325Trigger_1", GadgetActorProxy)
Q703325Trigger_1.defaultAlias = "Q703325Trigger_1"
local Q7033ClientConfig = require("Quest/Client/Q7033ClientConfig")

local this
local subIDs = Q7033ClientConfig.SubIDs
local datas = Q7033ClientConfig.Datas
local npcs = Q7033ClientConfig.Npcs
local points = Q7033ClientConfig.Points

function Q703325Trigger_1:OnPostDataPrepare()
    print("Q703325Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q703325Trigger_1:OnPostComponentPrepare()
    print("Q703325Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7033)
end

function Q703325Trigger_1:TriggerIn()
    print("Q703325Trigger_1 - TriggerIn")
    actorMgr:GetActor("7033"):TransmitPlayerWithQuestIdByData(703325, 1, datas.TransmitData_01black, nil, nil, nil)
    this:DestroySelf()
end

function Q703325Trigger_1:PreTriggerIn()
    print("Q703325Trigger_1 - PreTriggerIn")
end

function Q703325Trigger_1:LightUpTriggerIn()
    print("Q703325Trigger_1 - LightUpTriggerIn")
end

function Q703325Trigger_1:TriggerOut()
    print("Q703325Trigger_1 - TriggerOut")
end

return Q703325Trigger_1
