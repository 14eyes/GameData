require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711419Trigger = class("Q7711419Trigger", GadgetActorProxy)
Q7711419Trigger.defaultAlias = "Q7711419Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711419Trigger:OnPostDataPrepare()
    print("Q7711419Trigger - OnPostDataPrepare")
    this = self
end

function Q7711419Trigger:OnPostComponentPrepare()
    print("Q7711419Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711419Trigger:TriggerIn()
    print("Q7711419Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711419)
    this:DestroySelf()
end

function Q7711419Trigger:PreTriggerIn()
    print("Q7711419Trigger - PreTriggerIn")
end

function Q7711419Trigger:LightUpTriggerIn()
    print("Q7711419Trigger - LightUpTriggerIn")
end

function Q7711419Trigger:TriggerOut()
    print("Q7711419Trigger - TriggerOut")
end

return Q7711419Trigger
