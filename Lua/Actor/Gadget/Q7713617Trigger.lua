require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713617Trigger = class("Q7713617Trigger", GadgetActorProxy)
Q7713617Trigger.defaultAlias = "Q7713617Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713617Trigger:OnPostDataPrepare()
    print("Q7713617Trigger - OnPostDataPrepare")
    this = self
end

function Q7713617Trigger:OnPostComponentPrepare()
    print("Q7713617Trigger - OnPostComponentPrepare")
    this:AddPolygonTrigger(0, "7_2_WQ7713617_Region", self.TriggerIn, self.TriggerOut, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713617Trigger:TriggerIn()
    print("Q7713617Trigger - TriggerIn")
    actorMgr:GetActor("77136"):EnterSceneLookCamera({x = 10654.8, y = -83.729, z = 4259.714}, 0, 3, true, false)
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713617, nil)
    actorUtils.FinishQuestID(false, 7713617)
    this:DestroySelf()
end

function Q7713617Trigger:PreTriggerIn()
    print("Q7713617Trigger - PreTriggerIn")
end

function Q7713617Trigger:LightUpTriggerIn()
    print("Q7713617Trigger - LightUpTriggerIn")
end

function Q7713617Trigger:TriggerOut()
    print("Q7713617Trigger - TriggerOut")
end

return Q7713617Trigger
