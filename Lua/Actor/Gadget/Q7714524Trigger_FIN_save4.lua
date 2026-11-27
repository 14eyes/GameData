require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714524Trigger_FIN_save4 = class("Q7714524Trigger_FIN_save4", GadgetActorProxy)
Q7714524Trigger_FIN_save4.defaultAlias = "Q7714524Trigger_FIN_save4"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function Q7714524Trigger_FIN_save4:OnPostDataPrepare()
    print("Q7714524Trigger_FIN_save4 - OnPostDataPrepare")
    this = self
end

function Q7714524Trigger_FIN_save4:OnPostComponentPrepare()
    print("Q7714524Trigger_FIN_save4 - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function Q7714524Trigger_FIN_save4:TriggerIn()
    print("Q7714524Trigger_FIN_save4 - TriggerIn")
    actorUtils.FinishQuestID(false, 7714524)
    this:DestroySelf()
end

function Q7714524Trigger_FIN_save4:PreTriggerIn()
    print("Q7714524Trigger_FIN_save4 - PreTriggerIn")
end

function Q7714524Trigger_FIN_save4:LightUpTriggerIn()
    print("Q7714524Trigger_FIN_save4 - LightUpTriggerIn")
end

function Q7714524Trigger_FIN_save4:TriggerOut()
    print("Q7714524Trigger_FIN_save4 - TriggerOut")
end

return Q7714524Trigger_FIN_save4
