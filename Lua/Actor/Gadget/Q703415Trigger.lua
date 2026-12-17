require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703415Trigger = class("Q703415Trigger", GadgetActorProxy)
Q703415Trigger.defaultAlias = "Q703415Trigger"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703415Trigger:OnPostDataPrepare()
    print("Q703415Trigger - OnPostDataPrepare")
    this = self
end

function Q703415Trigger:OnPostComponentPrepare()
    print("Q703415Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703415Trigger:TriggerIn()
    print("Q703415Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703415})
    this:DestroySelf()
end

function Q703415Trigger:PreTriggerIn()
    print("Q703415Trigger - PreTriggerIn")
end

function Q703415Trigger:LightUpTriggerIn()
    print("Q703415Trigger - LightUpTriggerIn")
end

function Q703415Trigger:TriggerOut()
    print("Q703415Trigger - TriggerOut")
end

return Q703415Trigger
