require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7715502Trigger = class("Q7715502Trigger", GadgetActorProxy)
Q7715502Trigger.defaultAlias = "Q7715502Trigger"
local Q77155ClientConfig = require("Quest/Client/Q77155ClientConfig")

local this
local subIDs = Q77155ClientConfig.SubIDs
local datas = Q77155ClientConfig.Datas
local npcs = Q77155ClientConfig.Npcs
local points = Q77155ClientConfig.Points

function Q7715502Trigger:OnPostDataPrepare()
    print("Q7715502Trigger - OnPostDataPrepare")
    this = self
end

function Q7715502Trigger:OnPostComponentPrepare()
    print("Q7715502Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(7, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77155)
end

function Q7715502Trigger:TriggerIn()
    print("Q7715502Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7715502)
    this:DestroySelf()
end

function Q7715502Trigger:PreTriggerIn()
    print("Q7715502Trigger - PreTriggerIn")
end

function Q7715502Trigger:LightUpTriggerIn()
    print("Q7715502Trigger - LightUpTriggerIn")
end

function Q7715502Trigger:TriggerOut()
    print("Q7715502Trigger - TriggerOut")
end

return Q7715502Trigger
