require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724103Trigger = class("Q7724103Trigger", GadgetActorProxy)
Q7724103Trigger.defaultAlias = "Q7724103Trigger"
local Q77241ClientConfig = require("Quest/Client/Q77241ClientConfig")

local this
local subIDs = Q77241ClientConfig.SubIDs
local datas = Q77241ClientConfig.Datas
local npcs = Q77241ClientConfig.Npcs
local points = Q77241ClientConfig.Points

function Q7724103Trigger:OnPostDataPrepare()
    print("Q7724103Trigger - OnPostDataPrepare")
    this = self
end

function Q7724103Trigger:OnPostComponentPrepare()
    print("Q7724103Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77241)
end

function Q7724103Trigger:TriggerIn()
    print("Q7724103Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7724103)
    this:DestroySelf()
end

function Q7724103Trigger:PreTriggerIn()
    print("Q7724103Trigger - PreTriggerIn")
end

function Q7724103Trigger:LightUpTriggerIn()
    print("Q7724103Trigger - LightUpTriggerIn")
end

function Q7724103Trigger:TriggerOut()
    print("Q7724103Trigger - TriggerOut")
end

return Q7724103Trigger
