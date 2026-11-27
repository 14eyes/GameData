require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711805_1_Trigger = class("Q7711805_1_Trigger", GadgetActorProxy)
Q7711805_1_Trigger.defaultAlias = "Q7711805_1_Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711805_1_Trigger:OnPostDataPrepare()
    print("Q7711805_1_Trigger - OnPostDataPrepare")
    this = self
end

function Q7711805_1_Trigger:OnPostComponentPrepare()
    print("Q7711805_1_Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711805_1_Trigger:TriggerIn()
    print("Q7711805_1_Trigger - TriggerIn")
    actorMgr:GetActor("77118"):QuestNarratorTask(datas.NarratorWithCatching_1, nil)
    actorMgr:CreateActorWithPos("Q7711805_2_Trigger", "Actor/Gadget/Q7711805_2_Trigger", 70900002, 0, points._Q7711805_2_TriggerPoint_.pos, points._Q7711805_2_TriggerPoint_.rot, true, false, 3, nil, 0, 77118)
end

function Q7711805_1_Trigger:PreTriggerIn()
    print("Q7711805_1_Trigger - PreTriggerIn")
end

function Q7711805_1_Trigger:LightUpTriggerIn()
    print("Q7711805_1_Trigger - LightUpTriggerIn")
end

function Q7711805_1_Trigger:TriggerOut()
    print("Q7711805_1_Trigger - TriggerOut")
    this:DestroySelf()
end

return Q7711805_1_Trigger
