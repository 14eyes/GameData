require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711304Trigger = class("Q7711304Trigger", GadgetActorProxy)
Q7711304Trigger.defaultAlias = "Q7711304Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711304Trigger:OnPostDataPrepare()
    print("Q7711304Trigger - OnPostDataPrepare")
    this = self
end

function Q7711304Trigger:OnPostComponentPrepare()
    print("Q7711304Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711304Trigger:TriggerIn()
    print("Q7711304Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711304)
    this:DestroySelf()
end

function Q7711304Trigger:PreTriggerIn()
    print("Q7711304Trigger - PreTriggerIn")
end

function Q7711304Trigger:LightUpTriggerIn()
    print("Q7711304Trigger - LightUpTriggerIn")
end

function Q7711304Trigger:TriggerOut()
    print("Q7711304Trigger - TriggerOut")
end

return Q7711304Trigger
