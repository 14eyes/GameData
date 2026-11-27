require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711325Trigger = class("Q7711325Trigger", GadgetActorProxy)
Q7711325Trigger.defaultAlias = "Q7711325Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711325Trigger:OnPostDataPrepare()
    print("Q7711325Trigger - OnPostDataPrepare")
    this = self
end

function Q7711325Trigger:OnPostComponentPrepare()
    print("Q7711325Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711325Trigger:TriggerIn()
    print("Q7711325Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711325)
    this:DestroySelf()
end

function Q7711325Trigger:PreTriggerIn()
    print("Q7711325Trigger - PreTriggerIn")
end

function Q7711325Trigger:LightUpTriggerIn()
    print("Q7711325Trigger - LightUpTriggerIn")
end

function Q7711325Trigger:TriggerOut()
    print("Q7711325Trigger - TriggerOut")
end

return Q7711325Trigger
