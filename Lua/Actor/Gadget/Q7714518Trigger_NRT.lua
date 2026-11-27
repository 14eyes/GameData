require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714518Trigger_NRT = class("Q7714518Trigger_NRT", GadgetActorProxy)
Q7714518Trigger_NRT.defaultAlias = "Q7714518Trigger_NRT"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function Q7714518Trigger_NRT:OnPostDataPrepare()
    print("Q7714518Trigger_NRT - OnPostDataPrepare")
    this = self
end

function Q7714518Trigger_NRT:OnPostComponentPrepare()
    print("Q7714518Trigger_NRT - OnPostComponentPrepare")
    this:AddComponentTrigger(1, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function Q7714518Trigger_NRT:TriggerIn()
    print("Q7714518Trigger_NRT - TriggerIn")
    actorMgr:GetActor("77145"):QuestNarratorTask(nil, nil)
    this:DestroySelf()
end

function Q7714518Trigger_NRT:PreTriggerIn()
    print("Q7714518Trigger_NRT - PreTriggerIn")
end

function Q7714518Trigger_NRT:LightUpTriggerIn()
    print("Q7714518Trigger_NRT - LightUpTriggerIn")
end

function Q7714518Trigger_NRT:TriggerOut()
    print("Q7714518Trigger_NRT - TriggerOut")
end

return Q7714518Trigger_NRT
