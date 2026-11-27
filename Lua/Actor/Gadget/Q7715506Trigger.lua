require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7715506Trigger = class("Q7715506Trigger", GadgetActorProxy)
Q7715506Trigger.defaultAlias = "Q7715506Trigger"
local Q77155ClientConfig = require("Quest/Client/Q77155ClientConfig")

local this
local subIDs = Q77155ClientConfig.SubIDs
local datas = Q77155ClientConfig.Datas
local npcs = Q77155ClientConfig.Npcs
local points = Q77155ClientConfig.Points

function Q7715506Trigger:OnPostDataPrepare()
    print("Q7715506Trigger - OnPostDataPrepare")
    this = self
end

function Q7715506Trigger:OnPostComponentPrepare()
    print("Q7715506Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77155)
end

function Q7715506Trigger:TriggerIn()
    print("Q7715506Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7715506})
    this:DestroySelf()
end

function Q7715506Trigger:PreTriggerIn()
    print("Q7715506Trigger - PreTriggerIn")
end

function Q7715506Trigger:LightUpTriggerIn()
    print("Q7715506Trigger - LightUpTriggerIn")
end

function Q7715506Trigger:TriggerOut()
    print("Q7715506Trigger - TriggerOut")
end

return Q7715506Trigger
