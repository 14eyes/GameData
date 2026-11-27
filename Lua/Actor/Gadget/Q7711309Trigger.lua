require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711309Trigger = class("Q7711309Trigger", GadgetActorProxy)
Q7711309Trigger.defaultAlias = "Q7711309Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711309Trigger:OnPostDataPrepare()
    print("Q7711309Trigger - OnPostDataPrepare")
    this = self
end

function Q7711309Trigger:OnPostComponentPrepare()
    print("Q7711309Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711309Trigger:TriggerIn()
    print("Q7711309Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711309)
    this:DestroySelf()
end

function Q7711309Trigger:PreTriggerIn()
    print("Q7711309Trigger - PreTriggerIn")
end

function Q7711309Trigger:LightUpTriggerIn()
    print("Q7711309Trigger - LightUpTriggerIn")
end

function Q7711309Trigger:TriggerOut()
    print("Q7711309Trigger - TriggerOut")
end

return Q7711309Trigger
