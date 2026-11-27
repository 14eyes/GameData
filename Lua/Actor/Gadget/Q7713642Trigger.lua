require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713642Trigger = class("Q7713642Trigger", GadgetActorProxy)
Q7713642Trigger.defaultAlias = "Q7713642Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713642Trigger:OnPostDataPrepare()
    print("Q7713642Trigger - OnPostDataPrepare")
    this = self
end

function Q7713642Trigger:OnPostComponentPrepare()
    print("Q7713642Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713642Trigger:TriggerIn()
    print("Q7713642Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713642)
    this:DestroySelf()
end

function Q7713642Trigger:PreTriggerIn()
    print("Q7713642Trigger - PreTriggerIn")
end

function Q7713642Trigger:LightUpTriggerIn()
    print("Q7713642Trigger - LightUpTriggerIn")
end

function Q7713642Trigger:TriggerOut()
    print("Q7713642Trigger - TriggerOut")
end

return Q7713642Trigger
