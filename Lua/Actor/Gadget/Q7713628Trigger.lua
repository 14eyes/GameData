require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713628Trigger = class("Q7713628Trigger", GadgetActorProxy)
Q7713628Trigger.defaultAlias = "Q7713628Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713628Trigger:OnPostDataPrepare()
    print("Q7713628Trigger - OnPostDataPrepare")
    this = self
end

function Q7713628Trigger:OnPostComponentPrepare()
    print("Q7713628Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713628Trigger:TriggerIn()
    print("Q7713628Trigger - TriggerIn")
    this:DestroySelf()
end

function Q7713628Trigger:PreTriggerIn()
    print("Q7713628Trigger - PreTriggerIn")
end

function Q7713628Trigger:LightUpTriggerIn()
    print("Q7713628Trigger - LightUpTriggerIn")
end

function Q7713628Trigger:TriggerOut()
    print("Q7713628Trigger - TriggerOut")
end

return Q7713628Trigger
