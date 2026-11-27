require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711819Trigger = class("Q7711819Trigger", GadgetActorProxy)
Q7711819Trigger.defaultAlias = "Q7711819Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711819Trigger:OnPostDataPrepare()
    print("Q7711819Trigger - OnPostDataPrepare")
    this = self
end

function Q7711819Trigger:OnPostComponentPrepare()
    print("Q7711819Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711819Trigger:TriggerIn()
    print("Q7711819Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7711819})
    this:DestroySelf()
end

function Q7711819Trigger:PreTriggerIn()
    print("Q7711819Trigger - PreTriggerIn")
end

function Q7711819Trigger:LightUpTriggerIn()
    print("Q7711819Trigger - LightUpTriggerIn")
end

function Q7711819Trigger:TriggerOut()
    print("Q7711819Trigger - TriggerOut")
end

return Q7711819Trigger
