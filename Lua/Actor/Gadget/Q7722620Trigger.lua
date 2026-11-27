require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7722620Trigger = class("Q7722620Trigger", GadgetActorProxy)
Q7722620Trigger.defaultAlias = "Q7722620Trigger"
local Q77226ClientConfig = require("Quest/Client/Q77226ClientConfig")

local this
local subIDs = Q77226ClientConfig.SubIDs
local datas = Q77226ClientConfig.Datas
local npcs = Q77226ClientConfig.Npcs
local points = Q77226ClientConfig.Points

function Q7722620Trigger:OnPostDataPrepare()
    print("Q7722620Trigger - OnPostDataPrepare")
    this = self
end

function Q7722620Trigger:OnPostComponentPrepare()
    print("Q7722620Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(29, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77226)
end

function Q7722620Trigger:TriggerIn()
    print("Q7722620Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7722620})
    this:DestroySelf()
end

function Q7722620Trigger:PreTriggerIn()
    print("Q7722620Trigger - PreTriggerIn")
end

function Q7722620Trigger:LightUpTriggerIn()
    print("Q7722620Trigger - LightUpTriggerIn")
end

function Q7722620Trigger:TriggerOut()
    print("Q7722620Trigger - TriggerOut")
end

return Q7722620Trigger
