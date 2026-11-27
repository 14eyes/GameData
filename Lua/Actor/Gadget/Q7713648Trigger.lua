require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713648Trigger = class("Q7713648Trigger", GadgetActorProxy)
Q7713648Trigger.defaultAlias = "Q7713648Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713648Trigger:OnPostDataPrepare()
    print("Q7713648Trigger - OnPostDataPrepare")
    this = self
end

function Q7713648Trigger:OnPostComponentPrepare()
    print("Q7713648Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713648Trigger:TriggerIn()
    print("Q7713648Trigger - TriggerIn")
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713648, nil)
    actorUtils.FinishQuestID(false, 7713648)
    this:DestroySelf()
end

function Q7713648Trigger:PreTriggerIn()
    print("Q7713648Trigger - PreTriggerIn")
end

function Q7713648Trigger:LightUpTriggerIn()
    print("Q7713648Trigger - LightUpTriggerIn")
end

function Q7713648Trigger:TriggerOut()
    print("Q7713648Trigger - TriggerOut")
end

return Q7713648Trigger
