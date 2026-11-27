require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711341Trigger = class("Q7711341Trigger", GadgetActorProxy)
Q7711341Trigger.defaultAlias = "Q7711341Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711341Trigger:OnPostDataPrepare()
    print("Q7711341Trigger - OnPostDataPrepare")
    this = self
end

function Q7711341Trigger:OnPostComponentPrepare()
    print("Q7711341Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(16.970257, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711341Trigger:TriggerIn()
    print("Q7711341Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7711341})
    this:DestroySelf()
end

function Q7711341Trigger:PreTriggerIn()
    print("Q7711341Trigger - PreTriggerIn")
end

function Q7711341Trigger:LightUpTriggerIn()
    print("Q7711341Trigger - LightUpTriggerIn")
end

function Q7711341Trigger:TriggerOut()
    print("Q7711341Trigger - TriggerOut")
end

return Q7711341Trigger
