require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713550Trigger = class("Q7713550Trigger", GadgetActorProxy)
Q7713550Trigger.defaultAlias = "Q7713550Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713550Trigger:OnPostDataPrepare()
    print("Q7713550Trigger - OnPostDataPrepare")
    this = self
end

function Q7713550Trigger:OnPostComponentPrepare()
    print("Q7713550Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(4, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713550Trigger:TriggerIn()
    print("Q7713550Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713550)
    this:DestroySelf()
end

function Q7713550Trigger:PreTriggerIn()
    print("Q7713550Trigger - PreTriggerIn")
end

function Q7713550Trigger:LightUpTriggerIn()
    print("Q7713550Trigger - LightUpTriggerIn")
end

function Q7713550Trigger:TriggerOut()
    print("Q7713550Trigger - TriggerOut")
end

return Q7713550Trigger
