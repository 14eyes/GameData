require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714102Trigger = class("Q7714102Trigger", GadgetActorProxy)
Q7714102Trigger.defaultAlias = "Q7714102Trigger"
local Q77141ClientConfig = require("Quest/Client/Q77141ClientConfig")

local this
local subIDs = Q77141ClientConfig.SubIDs
local npcs = Q77141ClientConfig.Npcs
local points = Q77141ClientConfig.Points

function Q7714102Trigger:OnPostDataPrepare()
    print("Q7714102Trigger - OnPostDataPrepare")
    this = self
end

function Q7714102Trigger:OnPostComponentPrepare()
    print("Q7714102Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77141)
end

function Q7714102Trigger:TriggerIn()
    print("Q7714102Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7714102)
    this:DestroySelf()
end

function Q7714102Trigger:PreTriggerIn()
    print("Q7714102Trigger - PreTriggerIn")
end

function Q7714102Trigger:LightUpTriggerIn()
    print("Q7714102Trigger - LightUpTriggerIn")
end

function Q7714102Trigger:TriggerOut()
    print("Q7714102Trigger - TriggerOut")
end

return Q7714102Trigger
