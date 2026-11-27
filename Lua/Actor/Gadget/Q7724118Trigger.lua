require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724118Trigger = class("Q7724118Trigger", GadgetActorProxy)
Q7724118Trigger.defaultAlias = "Q7724118Trigger"
local Q77241ClientConfig = require("Quest/Client/Q77241ClientConfig")

local this
local subIDs = Q77241ClientConfig.SubIDs
local datas = Q77241ClientConfig.Datas
local npcs = Q77241ClientConfig.Npcs
local points = Q77241ClientConfig.Points

function Q7724118Trigger:OnPostDataPrepare()
    print("Q7724118Trigger - OnPostDataPrepare")
    this = self
end

function Q7724118Trigger:OnPostComponentPrepare()
    print("Q7724118Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77241)
end

function Q7724118Trigger:TriggerIn()
    print("Q7724118Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7724118})
    this:DestroySelf()
end

function Q7724118Trigger:PreTriggerIn()
    print("Q7724118Trigger - PreTriggerIn")
end

function Q7724118Trigger:LightUpTriggerIn()
    print("Q7724118Trigger - LightUpTriggerIn")
end

function Q7724118Trigger:TriggerOut()
    print("Q7724118Trigger - TriggerOut")
end

return Q7724118Trigger
