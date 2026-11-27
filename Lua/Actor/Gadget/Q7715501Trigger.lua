require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7715501Trigger = class("Q7715501Trigger", GadgetActorProxy)
Q7715501Trigger.defaultAlias = "Q7715501Trigger"
local Q77155ClientConfig = require("Quest/Client/Q77155ClientConfig")

local this
local subIDs = Q77155ClientConfig.SubIDs
local datas = Q77155ClientConfig.Datas
local npcs = Q77155ClientConfig.Npcs
local points = Q77155ClientConfig.Points

function Q7715501Trigger:OnPostDataPrepare()
    print("Q7715501Trigger - OnPostDataPrepare")
    this = self
end

function Q7715501Trigger:OnPostComponentPrepare()
    print("Q7715501Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5.763808, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77155)
end

function Q7715501Trigger:TriggerIn()
    print("Q7715501Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7715501)
    this:DestroySelf()
end

function Q7715501Trigger:PreTriggerIn()
    print("Q7715501Trigger - PreTriggerIn")
end

function Q7715501Trigger:LightUpTriggerIn()
    print("Q7715501Trigger - LightUpTriggerIn")
end

function Q7715501Trigger:TriggerOut()
    print("Q7715501Trigger - TriggerOut")
end

return Q7715501Trigger
