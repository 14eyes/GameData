require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711805Trigger = class("Q7711805Trigger", GadgetActorProxy)
Q7711805Trigger.defaultAlias = "Q7711805Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711805Trigger:OnPostDataPrepare()
    print("Q7711805Trigger - OnPostDataPrepare")
    this = self
end

function Q7711805Trigger:OnPostComponentPrepare()
    print("Q7711805Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711805Trigger:TriggerIn()
    print("Q7711805Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7711805})
    this:DestroySelf()
end

function Q7711805Trigger:PreTriggerIn()
    print("Q7711805Trigger - PreTriggerIn")
end

function Q7711805Trigger:LightUpTriggerIn()
    print("Q7711805Trigger - LightUpTriggerIn")
end

function Q7711805Trigger:TriggerOut()
    print("Q7711805Trigger - TriggerOut")
end

return Q7711805Trigger
