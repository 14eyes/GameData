require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711401Trigger = class("Q7711401Trigger", GadgetActorProxy)
Q7711401Trigger.defaultAlias = "Q7711401Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711401Trigger:OnPostDataPrepare()
    print("Q7711401Trigger - OnPostDataPrepare")
    this = self
end

function Q7711401Trigger:OnPostComponentPrepare()
    print("Q7711401Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711401Trigger:TriggerIn()
    print("Q7711401Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711401)
    this:DestroySelf()
end

function Q7711401Trigger:PreTriggerIn()
    print("Q7711401Trigger - PreTriggerIn")
end

function Q7711401Trigger:LightUpTriggerIn()
    print("Q7711401Trigger - LightUpTriggerIn")
end

function Q7711401Trigger:TriggerOut()
    print("Q7711401Trigger - TriggerOut")
end

return Q7711401Trigger
