require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724122Trigger = class("Q7724122Trigger", GadgetActorProxy)
Q7724122Trigger.defaultAlias = "Q7724122Trigger"
local Q77241ClientConfig = require("Quest/Client/Q77241ClientConfig")

local this
local subIDs = Q77241ClientConfig.SubIDs
local datas = Q77241ClientConfig.Datas
local npcs = Q77241ClientConfig.Npcs
local points = Q77241ClientConfig.Points

function Q7724122Trigger:OnPostDataPrepare()
    print("Q7724122Trigger - OnPostDataPrepare")
    this = self
end

function Q7724122Trigger:OnPostComponentPrepare()
    print("Q7724122Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77241)
end

function Q7724122Trigger:TriggerIn()
    print("Q7724122Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7724122})
    this:DestroySelf()
end

function Q7724122Trigger:PreTriggerIn()
    print("Q7724122Trigger - PreTriggerIn")
end

function Q7724122Trigger:LightUpTriggerIn()
    print("Q7724122Trigger - LightUpTriggerIn")
end

function Q7724122Trigger:TriggerOut()
    print("Q7724122Trigger - TriggerOut")
end

return Q7724122Trigger
