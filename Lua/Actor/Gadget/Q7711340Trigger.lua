require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711340Trigger = class("Q7711340Trigger", GadgetActorProxy)
Q7711340Trigger.defaultAlias = "Q7711340Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711340Trigger:OnPostDataPrepare()
    print("Q7711340Trigger - OnPostDataPrepare")
    this = self
end

function Q7711340Trigger:OnPostComponentPrepare()
    print("Q7711340Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711340Trigger:TriggerIn()
    print("Q7711340Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7711340})
    this:DestroySelf()
end

function Q7711340Trigger:PreTriggerIn()
    print("Q7711340Trigger - PreTriggerIn")
end

function Q7711340Trigger:LightUpTriggerIn()
    print("Q7711340Trigger - LightUpTriggerIn")
end

function Q7711340Trigger:TriggerOut()
    print("Q7711340Trigger - TriggerOut")
end

return Q7711340Trigger
