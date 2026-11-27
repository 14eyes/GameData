require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714522Trigger_FIN_save2 = class("Q7714522Trigger_FIN_save2", GadgetActorProxy)
Q7714522Trigger_FIN_save2.defaultAlias = "Q7714522Trigger_FIN_save2"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function Q7714522Trigger_FIN_save2:OnPostDataPrepare()
    print("Q7714522Trigger_FIN_save2 - OnPostDataPrepare")
    this = self
end

function Q7714522Trigger_FIN_save2:OnPostComponentPrepare()
    print("Q7714522Trigger_FIN_save2 - OnPostComponentPrepare")
    this:AddComponentTrigger(35, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function Q7714522Trigger_FIN_save2:TriggerIn()
    print("Q7714522Trigger_FIN_save2 - TriggerIn")
    actorUtils.FinishQuestID(false, 7714522)
    this:DestroySelf()
end

function Q7714522Trigger_FIN_save2:PreTriggerIn()
    print("Q7714522Trigger_FIN_save2 - PreTriggerIn")
end

function Q7714522Trigger_FIN_save2:LightUpTriggerIn()
    print("Q7714522Trigger_FIN_save2 - LightUpTriggerIn")
end

function Q7714522Trigger_FIN_save2:TriggerOut()
    print("Q7714522Trigger_FIN_save2 - TriggerOut")
end

return Q7714522Trigger_FIN_save2
