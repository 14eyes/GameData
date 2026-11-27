require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711412Trigger = class("Q7711412Trigger", GadgetActorProxy)
Q7711412Trigger.defaultAlias = "Q7711412Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711412Trigger:OnPostDataPrepare()
    print("Q7711412Trigger - OnPostDataPrepare")
    this = self
end

function Q7711412Trigger:OnPostComponentPrepare()
    print("Q7711412Trigger - OnPostComponentPrepare")
    this:AddCylinderShapeTrigger(25, 5, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711412Trigger:TriggerIn()
    print("Q7711412Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711412)
    this:DestroySelf()
end

function Q7711412Trigger:PreTriggerIn()
    print("Q7711412Trigger - PreTriggerIn")
end

function Q7711412Trigger:LightUpTriggerIn()
    print("Q7711412Trigger - LightUpTriggerIn")
end

function Q7711412Trigger:TriggerOut()
    print("Q7711412Trigger - TriggerOut")
end

return Q7711412Trigger
