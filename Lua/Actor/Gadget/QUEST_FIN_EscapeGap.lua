require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local QUEST_FIN_EscapeGap = class("QUEST_FIN_EscapeGap", GadgetActorProxy)
QUEST_FIN_EscapeGap.defaultAlias = "QUEST_FIN_EscapeGap"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function QUEST_FIN_EscapeGap:OnPostDataPrepare()
    print("QUEST_FIN_EscapeGap - OnPostDataPrepare")
    this = self
end

function QUEST_FIN_EscapeGap:OnPostComponentPrepare()
    print("QUEST_FIN_EscapeGap - OnPostComponentPrepare")
    this:AddComponentTrigger(13, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function QUEST_FIN_EscapeGap:TriggerIn()
    print("QUEST_FIN_EscapeGap - TriggerIn")
    actorMgr:GetActor("77145"):QuestNarratorTask(datas.NarratorWithId_7714504, nil)
    actorUtils.FinishQuestID(false, 7714504)
    this:DestroySelf()
end

function QUEST_FIN_EscapeGap:PreTriggerIn()
    print("QUEST_FIN_EscapeGap - PreTriggerIn")
end

function QUEST_FIN_EscapeGap:LightUpTriggerIn()
    print("QUEST_FIN_EscapeGap - LightUpTriggerIn")
end

function QUEST_FIN_EscapeGap:TriggerOut()
    print("QUEST_FIN_EscapeGap - TriggerOut")
end

return QUEST_FIN_EscapeGap
