require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703407Trigger = class("Q703407Trigger", GadgetActorProxy)
Q703407Trigger.defaultAlias = "Q703407Trigger"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703407Trigger:OnPostDataPrepare()
    print("Q703407Trigger - OnPostDataPrepare")
    this = self
end

function Q703407Trigger:OnPostComponentPrepare()
    print("Q703407Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703407Trigger:TriggerIn()
    print("Q703407Trigger - TriggerIn")
    actorMgr:GetActor("7034"):EnterSceneLookCamera({x = 9692.186, y = 397.353, z = 6674.187}, 0, 2, true, false)
    actorMgr:GetActor("7034"):QuestNarratorTask(datas.NarratorWithId_70340799, nil)
    this:DestroySelf()
end

function Q703407Trigger:PreTriggerIn()
    print("Q703407Trigger - PreTriggerIn")
end

function Q703407Trigger:LightUpTriggerIn()
    print("Q703407Trigger - LightUpTriggerIn")
end

function Q703407Trigger:TriggerOut()
    print("Q703407Trigger - TriggerOut")
end

return Q703407Trigger
