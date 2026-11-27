require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713608Trigger = class("Q7713608Trigger", GadgetActorProxy)
Q7713608Trigger.defaultAlias = "Q7713608Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713608Trigger:OnPostDataPrepare()
    print("Q7713608Trigger - OnPostDataPrepare")
    this = self
end

function Q7713608Trigger:OnPostComponentPrepare()
    print("Q7713608Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(45, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713608Trigger:TriggerIn()
    print("Q7713608Trigger - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713608, nil)
    actorUtils.FinishQuestWithParam({false}, {7713608})
    this:DestroySelf()
end

function Q7713608Trigger:PreTriggerIn()
    print("Q7713608Trigger - PreTriggerIn")
end

function Q7713608Trigger:LightUpTriggerIn()
    print("Q7713608Trigger - LightUpTriggerIn")
end

function Q7713608Trigger:TriggerOut()
    print("Q7713608Trigger - TriggerOut")
end

return Q7713608Trigger
