require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7715505Trigger = class("Q7715505Trigger", GadgetActorProxy)
Q7715505Trigger.defaultAlias = "Q7715505Trigger"
local Q77155ClientConfig = require("Quest/Client/Q77155ClientConfig")

local this
local subIDs = Q77155ClientConfig.SubIDs
local datas = Q77155ClientConfig.Datas
local npcs = Q77155ClientConfig.Npcs
local points = Q77155ClientConfig.Points

function Q7715505Trigger:OnPostDataPrepare()
    print("Q7715505Trigger - OnPostDataPrepare")
    this = self
end

function Q7715505Trigger:OnPostComponentPrepare()
    print("Q7715505Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(6, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77155)
end

function Q7715505Trigger:TriggerIn()
    print("Q7715505Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7715505})
    this:DestroySelf()
end

function Q7715505Trigger:PreTriggerIn()
    print("Q7715505Trigger - PreTriggerIn")
end

function Q7715505Trigger:LightUpTriggerIn()
    print("Q7715505Trigger - LightUpTriggerIn")
end

function Q7715505Trigger:TriggerOut()
    print("Q7715505Trigger - TriggerOut")
end

return Q7715505Trigger
