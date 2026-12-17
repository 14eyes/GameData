require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703511Trigger = class("Q703511Trigger", GadgetActorProxy)
Q703511Trigger.defaultAlias = "Q703511Trigger"
local Q7035ClientConfig = require("Quest/Client/Q7035ClientConfig")

local this
local subIDs = Q7035ClientConfig.SubIDs
local datas = Q7035ClientConfig.Datas
local npcs = Q7035ClientConfig.Npcs
local points = Q7035ClientConfig.Points

function Q703511Trigger:OnPostDataPrepare()
    print("Q703511Trigger - OnPostDataPrepare")
    this = self
end

function Q703511Trigger:OnPostComponentPrepare()
    print("Q703511Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7035)
end

function Q703511Trigger:TriggerIn()
    print("Q703511Trigger - TriggerIn")
    actorMgr:GetActor("7035"):TransmitPlayerWithQuestIdByData(703511, 1, datas.TransmitDatablack, nil, nil, nil)
    this:DestroySelf()
end

function Q703511Trigger:PreTriggerIn()
    print("Q703511Trigger - PreTriggerIn")
end

function Q703511Trigger:LightUpTriggerIn()
    print("Q703511Trigger - LightUpTriggerIn")
end

function Q703511Trigger:TriggerOut()
    print("Q703511Trigger - TriggerOut")
end

return Q703511Trigger
