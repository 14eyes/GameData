require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703730Trigger = class("Q703730Trigger", GadgetActorProxy)
Q703730Trigger.defaultAlias = "Q703730Trigger"
local Q7037ClientConfig = require("Quest/Client/Q7037ClientConfig")

local this
local subIDs = Q7037ClientConfig.SubIDs
local datas = Q7037ClientConfig.Datas
local npcs = Q7037ClientConfig.Npcs
local points = Q7037ClientConfig.Points

function Q703730Trigger:OnPostDataPrepare()
    print("Q703730Trigger - OnPostDataPrepare")
    this = self
end

function Q703730Trigger:OnPostComponentPrepare()
    print("Q703730Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(80, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7037)
end

function Q703730Trigger:TriggerIn()
    print("Q703730Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703730})
    this:DestroySelf()
end

function Q703730Trigger:PreTriggerIn()
    print("Q703730Trigger - PreTriggerIn")
end

function Q703730Trigger:LightUpTriggerIn()
    print("Q703730Trigger - LightUpTriggerIn")
end

function Q703730Trigger:TriggerOut()
    print("Q703730Trigger - TriggerOut")
end

return Q703730Trigger
