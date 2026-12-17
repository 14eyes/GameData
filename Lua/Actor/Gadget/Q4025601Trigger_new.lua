require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q4025601Trigger_new = class("Q4025601Trigger_new", GadgetActorProxy)
Q4025601Trigger_new.defaultAlias = "Q4025601Trigger_new"
local Q40256ClientConfig = require("Quest/Client/Q40256ClientConfig")

local this
local subIDs = Q40256ClientConfig.SubIDs
local datas = Q40256ClientConfig.Datas
local npcs = Q40256ClientConfig.Npcs
local points = Q40256ClientConfig.Points

function Q4025601Trigger_new:OnPostDataPrepare()
    print("Q4025601Trigger_new - OnPostDataPrepare")
    this = self
end

function Q4025601Trigger_new:OnPostComponentPrepare()
    print("Q4025601Trigger_new - OnPostComponentPrepare")
    this:AddComponentTrigger(80, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 40256)
end

function Q4025601Trigger_new:TriggerIn()
    print("Q4025601Trigger_new - TriggerIn")
    actorMgr:GetActor("40256"):QuestNarratorTask(datas.NarratorWithId_4025601, nil)
    actorUtils.FinishQuestWithParam({false}, {4025601})
    this:DestroySelf()
end

function Q4025601Trigger_new:PreTriggerIn()
    print("Q4025601Trigger_new - PreTriggerIn")
end

function Q4025601Trigger_new:LightUpTriggerIn()
    print("Q4025601Trigger_new - LightUpTriggerIn")
end

function Q4025601Trigger_new:TriggerOut()
    print("Q4025601Trigger_new - TriggerOut")
end

return Q4025601Trigger_new
