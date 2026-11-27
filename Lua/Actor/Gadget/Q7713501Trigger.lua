require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713501Trigger = class("Q7713501Trigger", GadgetActorProxy)
Q7713501Trigger.defaultAlias = "Q7713501Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713501Trigger:OnPostDataPrepare()
    print("Q7713501Trigger - OnPostDataPrepare")
    this = self
end

function Q7713501Trigger:OnPostComponentPrepare()
    print("Q7713501Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713501Trigger:TriggerIn()
    print("Q7713501Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713501)
    this:DestroySelf()
end

function Q7713501Trigger:PreTriggerIn()
    print("Q7713501Trigger - PreTriggerIn")
end

function Q7713501Trigger:LightUpTriggerIn()
    print("Q7713501Trigger - LightUpTriggerIn")
end

function Q7713501Trigger:TriggerOut()
    print("Q7713501Trigger - TriggerOut")
end

return Q7713501Trigger
