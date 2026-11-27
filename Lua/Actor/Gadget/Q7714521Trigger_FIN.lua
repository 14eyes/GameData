require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714521Trigger_FIN = class("Q7714521Trigger_FIN", GadgetActorProxy)
Q7714521Trigger_FIN.defaultAlias = "Q7714521Trigger_FIN"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function Q7714521Trigger_FIN:OnPostDataPrepare()
    print("Q7714521Trigger_FIN - OnPostDataPrepare")
    this = self
end

function Q7714521Trigger_FIN:OnPostComponentPrepare()
    print("Q7714521Trigger_FIN - OnPostComponentPrepare")
    this:AddComponentTrigger(7, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function Q7714521Trigger_FIN:TriggerIn()
    print("Q7714521Trigger_FIN - TriggerIn")
    actorUtils.FinishQuestID(false, 7714521)
    this:DestroySelf()
end

function Q7714521Trigger_FIN:PreTriggerIn()
    print("Q7714521Trigger_FIN - PreTriggerIn")
end

function Q7714521Trigger_FIN:LightUpTriggerIn()
    print("Q7714521Trigger_FIN - LightUpTriggerIn")
end

function Q7714521Trigger_FIN:TriggerOut()
    print("Q7714521Trigger_FIN - TriggerOut")
end

return Q7714521Trigger_FIN
