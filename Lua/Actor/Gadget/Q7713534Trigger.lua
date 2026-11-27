require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713534Trigger = class("Q7713534Trigger", GadgetActorProxy)
Q7713534Trigger.defaultAlias = "Q7713534Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713534Trigger:OnPostDataPrepare()
    print("Q7713534Trigger - OnPostDataPrepare")
    this = self
end

function Q7713534Trigger:OnPostComponentPrepare()
    print("Q7713534Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713534Trigger:TriggerIn()
    print("Q7713534Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713534)
    this:DestroySelf()
end

function Q7713534Trigger:PreTriggerIn()
    print("Q7713534Trigger - PreTriggerIn")
end

function Q7713534Trigger:LightUpTriggerIn()
    print("Q7713534Trigger - LightUpTriggerIn")
end

function Q7713534Trigger:TriggerOut()
    print("Q7713534Trigger - TriggerOut")
end

return Q7713534Trigger
