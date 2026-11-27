require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713604Trigger = class("Q7713604Trigger", GadgetActorProxy)
Q7713604Trigger.defaultAlias = "Q7713604Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713604Trigger:OnPostDataPrepare()
    print("Q7713604Trigger - OnPostDataPrepare")
    this = self
end

function Q7713604Trigger:OnPostComponentPrepare()
    print("Q7713604Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713604Trigger:TriggerIn()
    print("Q7713604Trigger - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713603, nil)
    actorUtils.FinishQuestWithParam({false}, {7713604})
    this:DestroySelf()
end

function Q7713604Trigger:PreTriggerIn()
    print("Q7713604Trigger - PreTriggerIn")
end

function Q7713604Trigger:LightUpTriggerIn()
    print("Q7713604Trigger - LightUpTriggerIn")
end

function Q7713604Trigger:TriggerOut()
    print("Q7713604Trigger - TriggerOut")
end

return Q7713604Trigger
