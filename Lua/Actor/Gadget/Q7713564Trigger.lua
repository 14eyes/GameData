require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713564Trigger = class("Q7713564Trigger", GadgetActorProxy)
Q7713564Trigger.defaultAlias = "Q7713564Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713564Trigger:OnPostDataPrepare()
    print("Q7713564Trigger - OnPostDataPrepare")
    this = self
end

function Q7713564Trigger:OnPostComponentPrepare()
    print("Q7713564Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713564Trigger:TriggerIn()
    print("Q7713564Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713564)
    this:DestroySelf()
end

function Q7713564Trigger:PreTriggerIn()
    print("Q7713564Trigger - PreTriggerIn")
end

function Q7713564Trigger:LightUpTriggerIn()
    print("Q7713564Trigger - LightUpTriggerIn")
end

function Q7713564Trigger:TriggerOut()
    print("Q7713564Trigger - TriggerOut")
end

return Q7713564Trigger
