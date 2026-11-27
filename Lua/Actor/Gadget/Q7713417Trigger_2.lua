require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713417Trigger_2 = class("Q7713417Trigger_2", GadgetActorProxy)
Q7713417Trigger_2.defaultAlias = "Q7713417Trigger_2"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713417Trigger_2:OnPostDataPrepare()
    print("Q7713417Trigger_2 - OnPostDataPrepare")
    this = self
end

function Q7713417Trigger_2:OnPostComponentPrepare()
    print("Q7713417Trigger_2 - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713417Trigger_2:TriggerIn()
    print("Q7713417Trigger_2 - TriggerIn")
    actorMgr:GetActor("77134"):QuestNarratorTask(datas.NarratorWithId_7713418, function(arg1)
        actorMgr:GetActor("77134"):CallDelayByQuest("", 3, function(arg1)
            actorUtils.FinishQuestID(false, 7724804)
        end)
    end)

    this:DestroySelf()
end

function Q7713417Trigger_2:PreTriggerIn()
    print("Q7713417Trigger_2 - PreTriggerIn")
end

function Q7713417Trigger_2:LightUpTriggerIn()
    print("Q7713417Trigger_2 - LightUpTriggerIn")
end

function Q7713417Trigger_2:TriggerOut()
    print("Q7713417Trigger_2 - TriggerOut")
end

return Q7713417Trigger_2
