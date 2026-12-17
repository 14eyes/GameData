require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703426Trigger = class("Q703426Trigger", GadgetActorProxy)
Q703426Trigger.defaultAlias = "Q703426Trigger"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703426Trigger:OnPostDataPrepare()
    print("Q703426Trigger - OnPostDataPrepare")
    this = self
end

function Q703426Trigger:OnPostComponentPrepare()
    print("Q703426Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703426Trigger:TriggerIn()
    print("Q703426Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703426})
    this:DestroySelf()
end

function Q703426Trigger:PreTriggerIn()
    print("Q703426Trigger - PreTriggerIn")
end

function Q703426Trigger:LightUpTriggerIn()
    print("Q703426Trigger - LightUpTriggerIn")
end

function Q703426Trigger:TriggerOut()
    print("Q703426Trigger - TriggerOut")
end

return Q703426Trigger
