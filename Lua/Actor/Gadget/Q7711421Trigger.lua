require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711421Trigger = class("Q7711421Trigger", GadgetActorProxy)
Q7711421Trigger.defaultAlias = "Q7711421Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711421Trigger:OnPostDataPrepare()
    print("Q7711421Trigger - OnPostDataPrepare")
    this = self
end

function Q7711421Trigger:OnPostComponentPrepare()
    print("Q7711421Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711421Trigger:TriggerIn()
    print("Q7711421Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711421)
    this:DestroySelf()
end

function Q7711421Trigger:PreTriggerIn()
    print("Q7711421Trigger - PreTriggerIn")
end

function Q7711421Trigger:LightUpTriggerIn()
    print("Q7711421Trigger - LightUpTriggerIn")
end

function Q7711421Trigger:TriggerOut()
    print("Q7711421Trigger - TriggerOut")
end

return Q7711421Trigger
