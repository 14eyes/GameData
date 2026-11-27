require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724809Trigger = class("Q7724809Trigger", GadgetActorProxy)
Q7724809Trigger.defaultAlias = "Q7724809Trigger"
local Q77248ClientConfig = require("Quest/Client/Q77248ClientConfig")

local this
local subIDs = Q77248ClientConfig.SubIDs
local datas = Q77248ClientConfig.Datas
local npcs = Q77248ClientConfig.Npcs
local points = Q77248ClientConfig.Points

function Q7724809Trigger:OnPostDataPrepare()
    print("Q7724809Trigger - OnPostDataPrepare")
    this = self
end

function Q7724809Trigger:OnPostComponentPrepare()
    print("Q7724809Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77248)
end

function Q7724809Trigger:TriggerIn()
    print("Q7724809Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7724809})
    this:DestroySelf()
end

function Q7724809Trigger:PreTriggerIn()
    print("Q7724809Trigger - PreTriggerIn")
end

function Q7724809Trigger:LightUpTriggerIn()
    print("Q7724809Trigger - LightUpTriggerIn")
end

function Q7724809Trigger:TriggerOut()
    print("Q7724809Trigger - TriggerOut")
end

return Q7724809Trigger
