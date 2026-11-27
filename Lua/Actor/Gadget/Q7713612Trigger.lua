require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713612Trigger = class("Q7713612Trigger", GadgetActorProxy)
Q7713612Trigger.defaultAlias = "Q7713612Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713612Trigger:OnPostDataPrepare()
    print("Q7713612Trigger - OnPostDataPrepare")
    this = self
end

function Q7713612Trigger:OnPostComponentPrepare()
    print("Q7713612Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713612Trigger:TriggerIn()
    print("Q7713612Trigger - TriggerIn")
    this:DestroySelf()
end

function Q7713612Trigger:PreTriggerIn()
    print("Q7713612Trigger - PreTriggerIn")
end

function Q7713612Trigger:LightUpTriggerIn()
    print("Q7713612Trigger - LightUpTriggerIn")
end

function Q7713612Trigger:TriggerOut()
    print("Q7713612Trigger - TriggerOut")
end

return Q7713612Trigger
