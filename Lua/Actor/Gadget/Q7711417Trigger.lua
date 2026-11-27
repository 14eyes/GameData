require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711417Trigger = class("Q7711417Trigger", GadgetActorProxy)
Q7711417Trigger.defaultAlias = "Q7711417Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711417Trigger:OnPostDataPrepare()
    print("Q7711417Trigger - OnPostDataPrepare")
    this = self
end

function Q7711417Trigger:OnPostComponentPrepare()
    print("Q7711417Trigger - OnPostComponentPrepare")
    this:AddCylinderShapeTrigger(10, 8, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711417Trigger:TriggerIn()
    print("Q7711417Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711417)
    this:DestroySelf()
end

function Q7711417Trigger:PreTriggerIn()
    print("Q7711417Trigger - PreTriggerIn")
end

function Q7711417Trigger:LightUpTriggerIn()
    print("Q7711417Trigger - LightUpTriggerIn")
end

function Q7711417Trigger:TriggerOut()
    print("Q7711417Trigger - TriggerOut")
end

return Q7711417Trigger
