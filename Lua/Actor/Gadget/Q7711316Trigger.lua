require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711316Trigger = class("Q7711316Trigger", GadgetActorProxy)
Q7711316Trigger.defaultAlias = "Q7711316Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711316Trigger:OnPostDataPrepare()
    print("Q7711316Trigger - OnPostDataPrepare")
    this = self
end

function Q7711316Trigger:OnPostComponentPrepare()
    print("Q7711316Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711316Trigger:TriggerIn()
    print("Q7711316Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711316)
    this:DestroySelf()
end

function Q7711316Trigger:PreTriggerIn()
    print("Q7711316Trigger - PreTriggerIn")
end

function Q7711316Trigger:LightUpTriggerIn()
    print("Q7711316Trigger - LightUpTriggerIn")
end

function Q7711316Trigger:TriggerOut()
    print("Q7711316Trigger - TriggerOut")
end

return Q7711316Trigger
