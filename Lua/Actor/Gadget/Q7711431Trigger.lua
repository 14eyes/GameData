require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711431Trigger = class("Q7711431Trigger", GadgetActorProxy)
Q7711431Trigger.defaultAlias = "Q7711431Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711431Trigger:OnPostDataPrepare()
    print("Q7711431Trigger - OnPostDataPrepare")
    this = self
end

function Q7711431Trigger:OnPostComponentPrepare()
    print("Q7711431Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711431Trigger:TriggerIn()
    print("Q7711431Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7711431})
    this:DestroySelf()
end

function Q7711431Trigger:PreTriggerIn()
    print("Q7711431Trigger - PreTriggerIn")
end

function Q7711431Trigger:LightUpTriggerIn()
    print("Q7711431Trigger - LightUpTriggerIn")
end

function Q7711431Trigger:TriggerOut()
    print("Q7711431Trigger - TriggerOut")
end

return Q7711431Trigger
