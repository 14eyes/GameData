require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713425Trigger = class("Q7713425Trigger", GadgetActorProxy)
Q7713425Trigger.defaultAlias = "Q7713425Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713425Trigger:OnPostDataPrepare()
    print("Q7713425Trigger - OnPostDataPrepare")
    this = self
end

function Q7713425Trigger:OnPostComponentPrepare()
    print("Q7713425Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713425Trigger:TriggerIn()
    print("Q7713425Trigger - TriggerIn")
    actorMgr:GetActor("77134"):QuestNarratorTask(datas.NarratorWithId_7713498, nil)
    this:DestroySelf()
end

function Q7713425Trigger:PreTriggerIn()
    print("Q7713425Trigger - PreTriggerIn")
end

function Q7713425Trigger:LightUpTriggerIn()
    print("Q7713425Trigger - LightUpTriggerIn")
end

function Q7713425Trigger:TriggerOut()
    print("Q7713425Trigger - TriggerOut")
end

return Q7713425Trigger
