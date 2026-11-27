require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713629Trigger = class("Q7713629Trigger", GadgetActorProxy)
Q7713629Trigger.defaultAlias = "Q7713629Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713629Trigger:OnPostDataPrepare()
    print("Q7713629Trigger - OnPostDataPrepare")
    this = self
end

function Q7713629Trigger:OnPostComponentPrepare()
    print("Q7713629Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(6, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713629Trigger:TriggerIn()
    print("Q7713629Trigger - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713629, nil)
    actorUtils.FinishQuestWithParam({false}, {7713629})
    this:DestroySelf()
end

function Q7713629Trigger:PreTriggerIn()
    print("Q7713629Trigger - PreTriggerIn")
end

function Q7713629Trigger:LightUpTriggerIn()
    print("Q7713629Trigger - LightUpTriggerIn")
end

function Q7713629Trigger:TriggerOut()
    print("Q7713629Trigger - TriggerOut")
end

return Q7713629Trigger
