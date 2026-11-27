require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7715507Trigger = class("Q7715507Trigger", GadgetActorProxy)
Q7715507Trigger.defaultAlias = "Q7715507Trigger"
local Q77155ClientConfig = require("Quest/Client/Q77155ClientConfig")

local this
local subIDs = Q77155ClientConfig.SubIDs
local datas = Q77155ClientConfig.Datas
local npcs = Q77155ClientConfig.Npcs
local points = Q77155ClientConfig.Points

function Q7715507Trigger:OnPostDataPrepare()
    print("Q7715507Trigger - OnPostDataPrepare")
    this = self
end

function Q7715507Trigger:OnPostComponentPrepare()
    print("Q7715507Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77155)
end

function Q7715507Trigger:TriggerIn()
    print("Q7715507Trigger - TriggerIn")
    actorMgr:GetActor("77155"):PlayCutsceneIndex(7715506, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7715507})
        this:DestroySelf()
    end, nil, nil, false)
end

function Q7715507Trigger:PreTriggerIn()
    print("Q7715507Trigger - PreTriggerIn")
end

function Q7715507Trigger:LightUpTriggerIn()
    print("Q7715507Trigger - LightUpTriggerIn")
end

function Q7715507Trigger:TriggerOut()
    print("Q7715507Trigger - TriggerOut")
end

return Q7715507Trigger
