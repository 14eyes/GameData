require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713635Trigger = class("Q7713635Trigger", GadgetActorProxy)
Q7713635Trigger.defaultAlias = "Q7713635Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713635Trigger:OnPostDataPrepare()
    print("Q7713635Trigger - OnPostDataPrepare")
    this = self
end

function Q7713635Trigger:OnPostComponentPrepare()
    print("Q7713635Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(7, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713635Trigger:TriggerIn()
    print("Q7713635Trigger - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713635, nil)
    actorMgr:GetActor("77136"):CallDelayByQuest("", 3, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7713635})
    end)

    this:DestroySelf()
end

function Q7713635Trigger:PreTriggerIn()
    print("Q7713635Trigger - PreTriggerIn")
end

function Q7713635Trigger:LightUpTriggerIn()
    print("Q7713635Trigger - LightUpTriggerIn")
end

function Q7713635Trigger:TriggerOut()
    print("Q7713635Trigger - TriggerOut")
end

return Q7713635Trigger
