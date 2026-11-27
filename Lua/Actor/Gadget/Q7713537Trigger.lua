require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713537Trigger = class("Q7713537Trigger", GadgetActorProxy)
Q7713537Trigger.defaultAlias = "Q7713537Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713537Trigger:OnPostDataPrepare()
    print("Q7713537Trigger - OnPostDataPrepare")
    this = self
end

function Q7713537Trigger:OnPostComponentPrepare()
    print("Q7713537Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(10, 40, 27.601833, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713537Trigger:TriggerIn()
    print("Q7713537Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713537)
    this:DestroySelf()
end

function Q7713537Trigger:PreTriggerIn()
    print("Q7713537Trigger - PreTriggerIn")
end

function Q7713537Trigger:LightUpTriggerIn()
    print("Q7713537Trigger - LightUpTriggerIn")
end

function Q7713537Trigger:TriggerOut()
    print("Q7713537Trigger - TriggerOut")
end

return Q7713537Trigger
