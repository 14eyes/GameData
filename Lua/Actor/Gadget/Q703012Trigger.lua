require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703012Trigger = class("Q703012Trigger", GadgetActorProxy)
Q703012Trigger.defaultAlias = "Q703012Trigger"
local Q7030ClientConfig = require("Quest/Client/Q7030ClientConfig")

local this
local subIDs = Q7030ClientConfig.SubIDs
local datas = Q7030ClientConfig.Datas
local npcs = Q7030ClientConfig.Npcs
local points = Q7030ClientConfig.Points

function Q703012Trigger:OnPostDataPrepare()
    print("Q703012Trigger - OnPostDataPrepare")
    this = self
end

function Q703012Trigger:OnPostComponentPrepare()
    print("Q703012Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7030)
end

function Q703012Trigger:TriggerIn()
    print("Q703012Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703012})
    this:DestroySelf()
    actorMgr:GetActor("7030"):QuestNarratorTask(datas.NarratorWithId_703005, nil)
    actorMgr:GetActor("7030"):GetQuestNpcActor(npcs.Npc17351.alias, 7030):DoFreeStyle(1171, true, nil, true, true, false, false)
end

function Q703012Trigger:PreTriggerIn()
    print("Q703012Trigger - PreTriggerIn")
end

function Q703012Trigger:LightUpTriggerIn()
    print("Q703012Trigger - LightUpTriggerIn")
end

function Q703012Trigger:TriggerOut()
    print("Q703012Trigger - TriggerOut")
end

return Q703012Trigger
