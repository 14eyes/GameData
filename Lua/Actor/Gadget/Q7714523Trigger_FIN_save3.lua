require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714523Trigger_FIN_save3 = class("Q7714523Trigger_FIN_save3", GadgetActorProxy)
Q7714523Trigger_FIN_save3.defaultAlias = "Q7714523Trigger_FIN_save3"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function Q7714523Trigger_FIN_save3:OnPostDataPrepare()
    print("Q7714523Trigger_FIN_save3 - OnPostDataPrepare")
    this = self
end

function Q7714523Trigger_FIN_save3:OnPostComponentPrepare()
    print("Q7714523Trigger_FIN_save3 - OnPostComponentPrepare")
    this:AddCylinderShapeTrigger(40, 30, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function Q7714523Trigger_FIN_save3:TriggerIn()
    print("Q7714523Trigger_FIN_save3 - TriggerIn")
    actorUtils.FinishQuestID(false, 7714523)
    this:DestroySelf()
end

function Q7714523Trigger_FIN_save3:PreTriggerIn()
    print("Q7714523Trigger_FIN_save3 - PreTriggerIn")
end

function Q7714523Trigger_FIN_save3:LightUpTriggerIn()
    print("Q7714523Trigger_FIN_save3 - LightUpTriggerIn")
end

function Q7714523Trigger_FIN_save3:TriggerOut()
    print("Q7714523Trigger_FIN_save3 - TriggerOut")
end

return Q7714523Trigger_FIN_save3
