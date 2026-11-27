require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7715504Trigger = class("Q7715504Trigger", GadgetActorProxy)
Q7715504Trigger.defaultAlias = "Q7715504Trigger"
local Q77155ClientConfig = require("Quest/Client/Q77155ClientConfig")

local this
local subIDs = Q77155ClientConfig.SubIDs
local datas = Q77155ClientConfig.Datas
local npcs = Q77155ClientConfig.Npcs
local points = Q77155ClientConfig.Points

function Q7715504Trigger:OnPostDataPrepare()
    print("Q7715504Trigger - OnPostDataPrepare")
    this = self
end

function Q7715504Trigger:OnPostComponentPrepare()
    print("Q7715504Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77155)
end

function Q7715504Trigger:TriggerIn()
    print("Q7715504Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7715504})
    this:DestroySelf()
end

function Q7715504Trigger:PreTriggerIn()
    print("Q7715504Trigger - PreTriggerIn")
end

function Q7715504Trigger:LightUpTriggerIn()
    print("Q7715504Trigger - LightUpTriggerIn")
end

function Q7715504Trigger:TriggerOut()
    print("Q7715504Trigger - TriggerOut")
end

return Q7715504Trigger
