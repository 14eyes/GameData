require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703007Trigger = class("Q703007Trigger", GadgetActorProxy)
Q703007Trigger.defaultAlias = "Q703007Trigger"
local Q7030ClientConfig = require("Quest/Client/Q7030ClientConfig")

local this
local subIDs = Q7030ClientConfig.SubIDs
local datas = Q7030ClientConfig.Datas
local npcs = Q7030ClientConfig.Npcs
local points = Q7030ClientConfig.Points

function Q703007Trigger:OnPostDataPrepare()
    print("Q703007Trigger - OnPostDataPrepare")
    this = self
end

function Q703007Trigger:OnPostComponentPrepare()
    print("Q703007Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7030)
end

function Q703007Trigger:TriggerIn()
    print("Q703007Trigger - TriggerIn")
    actorMgr:GetActor("7030"):QuestNarratorTask(datas.NarratorWithId_703007, nil)
    this:DestroySelf()
end

function Q703007Trigger:PreTriggerIn()
    print("Q703007Trigger - PreTriggerIn")
end

function Q703007Trigger:LightUpTriggerIn()
    print("Q703007Trigger - LightUpTriggerIn")
end

function Q703007Trigger:TriggerOut()
    print("Q703007Trigger - TriggerOut")
end

return Q703007Trigger
