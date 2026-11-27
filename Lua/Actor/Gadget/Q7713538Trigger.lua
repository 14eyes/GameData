require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713538Trigger = class("Q7713538Trigger", GadgetActorProxy)
Q7713538Trigger.defaultAlias = "Q7713538Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713538Trigger:OnPostDataPrepare()
    print("Q7713538Trigger - OnPostDataPrepare")
    this = self
end

function Q7713538Trigger:OnPostComponentPrepare()
    print("Q7713538Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(12, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713538Trigger:TriggerIn()
    print("Q7713538Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713538)
    this:DestroySelf()
end

function Q7713538Trigger:PreTriggerIn()
    print("Q7713538Trigger - PreTriggerIn")
end

function Q7713538Trigger:LightUpTriggerIn()
    print("Q7713538Trigger - LightUpTriggerIn")
end

function Q7713538Trigger:TriggerOut()
    print("Q7713538Trigger - TriggerOut")
end

return Q7713538Trigger
