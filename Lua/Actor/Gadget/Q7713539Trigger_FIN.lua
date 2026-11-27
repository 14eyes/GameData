require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713539Trigger_FIN = class("Q7713539Trigger_FIN", GadgetActorProxy)
Q7713539Trigger_FIN.defaultAlias = "Q7713539Trigger_FIN"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713539Trigger_FIN:OnPostDataPrepare()
    print("Q7713539Trigger_FIN - OnPostDataPrepare")
    this = self
end

function Q7713539Trigger_FIN:OnPostComponentPrepare()
    print("Q7713539Trigger_FIN - OnPostComponentPrepare")
    this:AddComponentTrigger(12, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713539Trigger_FIN:TriggerIn()
    print("Q7713539Trigger_FIN - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7713539})
    this:DestroySelf()
end

function Q7713539Trigger_FIN:PreTriggerIn()
    print("Q7713539Trigger_FIN - PreTriggerIn")
end

function Q7713539Trigger_FIN:LightUpTriggerIn()
    print("Q7713539Trigger_FIN - LightUpTriggerIn")
end

function Q7713539Trigger_FIN:TriggerOut()
    print("Q7713539Trigger_FIN - TriggerOut")
end

return Q7713539Trigger_FIN
