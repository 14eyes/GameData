require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713634Trigger = class("Q7713634Trigger", GadgetActorProxy)
Q7713634Trigger.defaultAlias = "Q7713634Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713634Trigger:OnPostDataPrepare()
    print("Q7713634Trigger - OnPostDataPrepare")
    this = self
end

function Q7713634Trigger:OnPostComponentPrepare()
    print("Q7713634Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713634Trigger:TriggerIn()
    print("Q7713634Trigger - TriggerIn")
    actorMgr:GetActor("77136"):EnterSceneLookCamera({x = 10878.08, y = -55.146, z = 4275.713}, 0, 3, true, false)
    actorMgr:GetActor("77136"):QuestNarratorTask(datas.NarratorWithId_7713634, nil)
    actorUtils.FinishQuestWithParam({false}, {7713634})
    this:DestroySelf()
end

function Q7713634Trigger:PreTriggerIn()
    print("Q7713634Trigger - PreTriggerIn")
end

function Q7713634Trigger:LightUpTriggerIn()
    print("Q7713634Trigger - LightUpTriggerIn")
end

function Q7713634Trigger:TriggerOut()
    print("Q7713634Trigger - TriggerOut")
end

return Q7713634Trigger
