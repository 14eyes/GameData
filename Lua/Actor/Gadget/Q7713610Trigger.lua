require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713610Trigger = class("Q7713610Trigger", GadgetActorProxy)
Q7713610Trigger.defaultAlias = "Q7713610Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713610Trigger:OnPostDataPrepare()
    print("Q7713610Trigger - OnPostDataPrepare")
    this = self
end

function Q7713610Trigger:OnPostComponentPrepare()
    print("Q7713610Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713610Trigger:TriggerIn()
    print("Q7713610Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713610)
    actorMgr:GetActor("77136"):CallDelayByQuest("", 1, function(arg1)
        actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713699, function(arg1)
            this:DestroySelf()
        end)
    end)
end

function Q7713610Trigger:PreTriggerIn()
    print("Q7713610Trigger - PreTriggerIn")
end

function Q7713610Trigger:LightUpTriggerIn()
    print("Q7713610Trigger - LightUpTriggerIn")
end

function Q7713610Trigger:TriggerOut()
    print("Q7713610Trigger - TriggerOut")
end

return Q7713610Trigger
