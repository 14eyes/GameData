require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713624Trigger = class("Q7713624Trigger", GadgetActorProxy)
Q7713624Trigger.defaultAlias = "Q7713624Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713624Trigger:OnPostDataPrepare()
    print("Q7713624Trigger - OnPostDataPrepare")
    this = self
end

function Q7713624Trigger:OnPostComponentPrepare()
    print("Q7713624Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713624Trigger:TriggerIn()
    print("Q7713624Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713624)
    this:DestroySelf()
end

function Q7713624Trigger:PreTriggerIn()
    print("Q7713624Trigger - PreTriggerIn")
end

function Q7713624Trigger:LightUpTriggerIn()
    print("Q7713624Trigger - LightUpTriggerIn")
end

function Q7713624Trigger:TriggerOut()
    print("Q7713624Trigger - TriggerOut")
end

return Q7713624Trigger
