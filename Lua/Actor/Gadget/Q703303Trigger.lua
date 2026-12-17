require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703303Trigger = class("Q703303Trigger", GadgetActorProxy)
Q703303Trigger.defaultAlias = "Q703303Trigger"
local Q7033ClientConfig = require("Quest/Client/Q7033ClientConfig")

local this
local subIDs = Q7033ClientConfig.SubIDs
local datas = Q7033ClientConfig.Datas
local npcs = Q7033ClientConfig.Npcs
local points = Q7033ClientConfig.Points

function Q703303Trigger:OnPostDataPrepare()
    print("Q703303Trigger - OnPostDataPrepare")
    this = self
end

function Q703303Trigger:OnPostComponentPrepare()
    print("Q703303Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(150, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7033)
end

function Q703303Trigger:TriggerIn()
    print("Q703303Trigger - TriggerIn")
    actorMgr:GetActor("7033"):QuestNarratorTask(datas.NarratorWithId_703303, nil)
    this:DestroySelf()
end

function Q703303Trigger:PreTriggerIn()
    print("Q703303Trigger - PreTriggerIn")
end

function Q703303Trigger:LightUpTriggerIn()
    print("Q703303Trigger - LightUpTriggerIn")
end

function Q703303Trigger:TriggerOut()
    print("Q703303Trigger - TriggerOut")
end

return Q703303Trigger
