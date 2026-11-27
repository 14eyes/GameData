require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7720508Trigger = class("Q7720508Trigger", GadgetActorProxy)
Q7720508Trigger.defaultAlias = "Q7720508Trigger"
local Q77205ClientConfig = require("Quest/Client/Q77205ClientConfig")

local this
local subIDs = Q77205ClientConfig.SubIDs
local datas = Q77205ClientConfig.Datas
local npcs = Q77205ClientConfig.Npcs
local points = Q77205ClientConfig.Points

function Q7720508Trigger:OnPostDataPrepare()
    print("Q7720508Trigger - OnPostDataPrepare")
    this = self
end

function Q7720508Trigger:OnPostComponentPrepare()
    print("Q7720508Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(2.2953103, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77205)
end

function Q7720508Trigger:TriggerIn()
    print("Q7720508Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7720508})
    this:DestroySelf()
end

function Q7720508Trigger:PreTriggerIn()
    print("Q7720508Trigger - PreTriggerIn")
end

function Q7720508Trigger:LightUpTriggerIn()
    print("Q7720508Trigger - LightUpTriggerIn")
end

function Q7720508Trigger:TriggerOut()
    print("Q7720508Trigger - TriggerOut")
end

return Q7720508Trigger
