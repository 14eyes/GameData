require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711315Trigger = class("Q7711315Trigger", GadgetActorProxy)
Q7711315Trigger.defaultAlias = "Q7711315Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711315Trigger:OnPostDataPrepare()
    print("Q7711315Trigger - OnPostDataPrepare")
    this = self
end

function Q7711315Trigger:OnPostComponentPrepare()
    print("Q7711315Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(6.881331, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711315Trigger:TriggerIn()
    print("Q7711315Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711315)
    this:DestroySelf()
end

function Q7711315Trigger:PreTriggerIn()
    print("Q7711315Trigger - PreTriggerIn")
end

function Q7711315Trigger:LightUpTriggerIn()
    print("Q7711315Trigger - LightUpTriggerIn")
end

function Q7711315Trigger:TriggerOut()
    print("Q7711315Trigger - TriggerOut")
end

return Q7711315Trigger
