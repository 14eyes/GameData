require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713639Trigger = class("Q7713639Trigger", GadgetActorProxy)
Q7713639Trigger.defaultAlias = "Q7713639Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713639Trigger:OnPostDataPrepare()
    print("Q7713639Trigger - OnPostDataPrepare")
    this = self
end

function Q7713639Trigger:OnPostComponentPrepare()
    print("Q7713639Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713639Trigger:TriggerIn()
    print("Q7713639Trigger - TriggerIn")
    this:DestroySelf()
end

function Q7713639Trigger:PreTriggerIn()
    print("Q7713639Trigger - PreTriggerIn")
end

function Q7713639Trigger:LightUpTriggerIn()
    print("Q7713639Trigger - LightUpTriggerIn")
end

function Q7713639Trigger:TriggerOut()
    print("Q7713639Trigger - TriggerOut")
end

return Q7713639Trigger
