require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711405Trigger = class("Q7711405Trigger", GadgetActorProxy)
Q7711405Trigger.defaultAlias = "Q7711405Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711405Trigger:OnPostDataPrepare()
    print("Q7711405Trigger - OnPostDataPrepare")
    this = self
end

function Q7711405Trigger:OnPostComponentPrepare()
    print("Q7711405Trigger - OnPostComponentPrepare")
    this:AddCylinderShapeTrigger(12, 5, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711405Trigger:TriggerIn()
    print("Q7711405Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711405)
    this:DestroySelf()
end

function Q7711405Trigger:PreTriggerIn()
    print("Q7711405Trigger - PreTriggerIn")
end

function Q7711405Trigger:LightUpTriggerIn()
    print("Q7711405Trigger - LightUpTriggerIn")
end

function Q7711405Trigger:TriggerOut()
    print("Q7711405Trigger - TriggerOut")
end

return Q7711405Trigger
