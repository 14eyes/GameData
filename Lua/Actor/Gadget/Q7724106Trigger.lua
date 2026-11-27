require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724106Trigger = class("Q7724106Trigger", GadgetActorProxy)
Q7724106Trigger.defaultAlias = "Q7724106Trigger"
local Q77241ClientConfig = require("Quest/Client/Q77241ClientConfig")

local this
local subIDs = Q77241ClientConfig.SubIDs
local datas = Q77241ClientConfig.Datas
local npcs = Q77241ClientConfig.Npcs
local points = Q77241ClientConfig.Points

function Q7724106Trigger:OnPostDataPrepare()
    print("Q7724106Trigger - OnPostDataPrepare")
    this = self
end

function Q7724106Trigger:OnPostComponentPrepare()
    print("Q7724106Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77241)
end

function Q7724106Trigger:TriggerIn()
    print("Q7724106Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7724106})
    this:DestroySelf()
end

function Q7724106Trigger:PreTriggerIn()
    print("Q7724106Trigger - PreTriggerIn")
end

function Q7724106Trigger:LightUpTriggerIn()
    print("Q7724106Trigger - LightUpTriggerIn")
end

function Q7724106Trigger:TriggerOut()
    print("Q7724106Trigger - TriggerOut")
end

return Q7724106Trigger
