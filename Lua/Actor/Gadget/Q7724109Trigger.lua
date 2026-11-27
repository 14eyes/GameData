require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724109Trigger = class("Q7724109Trigger", GadgetActorProxy)
Q7724109Trigger.defaultAlias = "Q7724109Trigger"
local Q77241ClientConfig = require("Quest/Client/Q77241ClientConfig")

local this
local subIDs = Q77241ClientConfig.SubIDs
local datas = Q77241ClientConfig.Datas
local npcs = Q77241ClientConfig.Npcs
local points = Q77241ClientConfig.Points

function Q7724109Trigger:OnPostDataPrepare()
    print("Q7724109Trigger - OnPostDataPrepare")
    this = self
end

function Q7724109Trigger:OnPostComponentPrepare()
    print("Q7724109Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77241)
end

function Q7724109Trigger:TriggerIn()
    print("Q7724109Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7724109})
    this:DestroySelf()
end

function Q7724109Trigger:PreTriggerIn()
    print("Q7724109Trigger - PreTriggerIn")
end

function Q7724109Trigger:LightUpTriggerIn()
    print("Q7724109Trigger - LightUpTriggerIn")
end

function Q7724109Trigger:TriggerOut()
    print("Q7724109Trigger - TriggerOut")
end

return Q7724109Trigger
