require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711322Trigger = class("Q7711322Trigger", GadgetActorProxy)
Q7711322Trigger.defaultAlias = "Q7711322Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711322Trigger:OnPostDataPrepare()
    print("Q7711322Trigger - OnPostDataPrepare")
    this = self
end

function Q7711322Trigger:OnPostComponentPrepare()
    print("Q7711322Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711322Trigger:TriggerIn()
    print("Q7711322Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711322)
    this:DestroySelf()
end

function Q7711322Trigger:PreTriggerIn()
    print("Q7711322Trigger - PreTriggerIn")
end

function Q7711322Trigger:LightUpTriggerIn()
    print("Q7711322Trigger - LightUpTriggerIn")
end

function Q7711322Trigger:TriggerOut()
    print("Q7711322Trigger - TriggerOut")
end

return Q7711322Trigger
