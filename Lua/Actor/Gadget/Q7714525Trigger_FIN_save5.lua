require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714525Trigger_FIN_save5 = class("Q7714525Trigger_FIN_save5", GadgetActorProxy)
Q7714525Trigger_FIN_save5.defaultAlias = "Q7714525Trigger_FIN_save5"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function Q7714525Trigger_FIN_save5:OnPostDataPrepare()
    print("Q7714525Trigger_FIN_save5 - OnPostDataPrepare")
    this = self
end

function Q7714525Trigger_FIN_save5:OnPostComponentPrepare()
    print("Q7714525Trigger_FIN_save5 - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function Q7714525Trigger_FIN_save5:TriggerIn()
    print("Q7714525Trigger_FIN_save5 - TriggerIn")
    actorUtils.FinishQuestID(false, 7714525)
    this:DestroySelf()
end

function Q7714525Trigger_FIN_save5:PreTriggerIn()
    print("Q7714525Trigger_FIN_save5 - PreTriggerIn")
end

function Q7714525Trigger_FIN_save5:LightUpTriggerIn()
    print("Q7714525Trigger_FIN_save5 - LightUpTriggerIn")
end

function Q7714525Trigger_FIN_save5:TriggerOut()
    print("Q7714525Trigger_FIN_save5 - TriggerOut")
end

return Q7714525Trigger_FIN_save5
