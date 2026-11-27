require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713616Trigger = class("Q7713616Trigger", GadgetActorProxy)
Q7713616Trigger.defaultAlias = "Q7713616Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713616Trigger:OnPostDataPrepare()
    print("Q7713616Trigger - OnPostDataPrepare")
    this = self
end

function Q7713616Trigger:OnPostComponentPrepare()
    print("Q7713616Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713616Trigger:TriggerIn()
    print("Q7713616Trigger - TriggerIn")
    actorMgr:GetActor("77136"):CallDelayByQuest("", 1, function(arg1)
        actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713616, function(arg1)
            actorUtils.FinishQuestID(false, 7713616)
            this:DestroySelf()
        end)
    end)
end

function Q7713616Trigger:PreTriggerIn()
    print("Q7713616Trigger - PreTriggerIn")
end

function Q7713616Trigger:LightUpTriggerIn()
    print("Q7713616Trigger - LightUpTriggerIn")
end

function Q7713616Trigger:TriggerOut()
    print("Q7713616Trigger - TriggerOut")
end

return Q7713616Trigger
