require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7037 = class("Quest7037", QuestActorProxy)
Quest7037.defaultAlias = "Quest7037"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7037:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7037:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["703701"] = self.OnSubStart703701,
        ["703702"] = self.OnSubStart703702,
        ["703712"] = self.OnSubStart703712,
        ["703703"] = self.OnSubStart703703,
        ["703730"] = self.OnSubStart703730,
        ["703740"] = self.OnSubStart703740,
        ["703704"] = self.OnSubStart703704,
        ["703705"] = self.OnSubStart703705,
        ["703706"] = self.OnSubStart703706,
        ["703780"] = self.OnSubStart703780,
        ["703707"] = self.OnSubStart703707,
        ["703713"] = self.OnSubStart703713,
        ["703719"] = self.OnSubStart703719,
        ["703708"] = self.OnSubStart703708,
        ["703718"] = self.OnSubStart703718,
        ["703709"] = self.OnSubStart703709,
        ["703717"] = self.OnSubStart703717,
        ["703710"] = self.OnSubStart703710,
        ["703716"] = self.OnSubStart703716,
        ["703711"] = self.OnSubStart703711,
        ["703720"] = self.OnSubStart703720,
        ["703721"] = self.OnSubStart703721,
        ["703722"] = self.OnSubStart703722,
        ["703723"] = self.OnSubStart703723
    }
end

function Quest7037:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["703701"] = self.OnSubFinish703701,
        ["703702"] = self.OnSubFinish703702,
        ["703712"] = self.OnSubFinish703712,
        ["703703"] = self.OnSubFinish703703,
        ["703730"] = self.OnSubFinish703730,
        ["703740"] = self.OnSubFinish703740,
        ["703704"] = self.OnSubFinish703704,
        ["703705"] = self.OnSubFinish703705,
        ["703706"] = self.OnSubFinish703706,
        ["703780"] = self.OnSubFinish703780,
        ["703707"] = self.OnSubFinish703707,
        ["703713"] = self.OnSubFinish703713,
        ["703719"] = self.OnSubFinish703719,
        ["703708"] = self.OnSubFinish703708,
        ["703718"] = self.OnSubFinish703718,
        ["703709"] = self.OnSubFinish703709,
        ["703717"] = self.OnSubFinish703717,
        ["703710"] = self.OnSubFinish703710,
        ["703716"] = self.OnSubFinish703716,
        ["703711"] = self.OnSubFinish703711,
        ["703720"] = self.OnSubFinish703720,
        ["703721"] = self.OnSubFinish703721,
        ["703722"] = self.OnSubFinish703722,
        ["703723"] = self.OnSubFinish703723
    }
end

function Quest7037:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["703703"] = self.OnSubFailed703703,
        ["703704"] = self.OnSubFailed703704,
        ["703705"] = self.OnSubFailed703705,
        ["703706"] = self.OnSubFailed703706,
        ["703780"] = self.OnSubFailed703780,
        ["703707"] = self.OnSubFailed703707,
        ["703713"] = self.OnSubFailed703713,
        ["703708"] = self.OnSubFailed703708,
        ["703709"] = self.OnSubFailed703709,
        ["703710"] = self.OnSubFailed703710,
        ["703711"] = self.OnSubFailed703711
    }
end

function Quest7037:Start()
    print("Start")
end

function Quest7037:OnDestroy()
    print("OnDestroy")
end

function Quest7037:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7037:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7037:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7037:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q703707Trigger", 7037)
    this:ActorDestroy("Q703720Trigger", 7037)
    this:ActorDestroy("Q703740Trigger", 7037)
    this:ActorDestroy("Q703719Trigger", 7037)
    this:ActorDestroy("Q703719Trigger_1", 7037)
    this:ActorDestroy("Q703717Trigger", 7037)
    this:ActorDestroy("Q703717Trigger_1", 7037)
    this:ActorDestroy("Q703712Trigger", 7037)
    this:ActorDestroy("Q703712Trigger_1", 7037)
    this:ActorDestroy("Q703713Trigger", 7037)
    this:ActorDestroy("Q703723Trigger", 7037)
end

function Quest7037:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 100 then
        local actor = actorMgr:GetActor("7037")
        local questGlobalVar = self:GetQuestGlobalVar(703703)
        if questGlobalVar == 0 then
            actor:PlayerEnterDungeonByData({entrySceneId = 1162, pointId = 12, dungeonId = 177, questId = 703730, questPointCfgId = 1}, datas.PlayerEnterDungeonDatablack, nil, nil)
        elseif questGlobalVar == 2 then
            actor:PlayerEnterDungeonByData({entrySceneId = 1162, pointId = 12, dungeonId = 177, questId = 703730, questPointCfgId = 3}, datas.PlayerEnterDungeonDatablack, nil, nil)
        elseif questGlobalVar == 3 then
            actor:PlayerEnterDungeonByData({entrySceneId = 1162, pointId = 12, dungeonId = 177, questId = 703730, questPointCfgId = 2}, datas.PlayerEnterDungeonDatablack, nil, nil)
        end
    end
end

function Quest7037:ActorDestroy(arg1, arg2)
    if arg2 == nil or arg2 == 0 then
        local actor = actorMgr:GetActor(arg1)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    else
        local str = arg1 .. tostring(arg2)
        local actor = actorMgr:GetActor(str)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    end
end

function Quest7037:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7037:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
    local n = 0.5
    if not arg6 then
        if not needLightUp then
            goto lbl_8
        end
    end

    n = 0
    ::lbl_8::
    this:CreateQuestNpcWithTriggerBlackEx("Q" .. arg4 .. "N" .. arg2 .. "Trigger", arg4, arg2, arg3, arg5, n, arg1, 0.5, 2)
end

function Quest7037:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7037:OnSubStart703701(arg1)
    print("OnSubStart703701")
    actorUtils.FinishQuestID(false, 703701)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703701(arg1)
    print("OnSubFinish703701")
    this:ActionSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_703702, nil)
        actorUtils.ShowContext("SLTCountDownDialog", 0, "1;2(3);2;6;1;7;52;46;UI_Quest_SCRQbattle_03")
    end)
end

function Quest7037:OnSubStart703702(arg1)
    print("OnSubStart703702")
    this:CreateQuestNpc(arg1, npcs.Npc17740.id, 0, false, 0)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703702(arg1)
    print("OnSubFinish703702")
    this:NpcDestroyImmediately(1162, npcs.Npc17740.alias)
    this:ClearNarratorTask()
end

function Quest7037:OnSubStart703712(arg1)
    print("OnSubStart703712")
    actorMgr:CreateActorWithPos("Q703712Trigger", "Actor/Gadget/Q703712Trigger", 70900002, 0, points._Q703712TriggerPoint_.pos, points._Q703712TriggerPoint_.rot, true, false, 1162, nil, 0, 7037)
    actorMgr:CreateActorWithPos("Q703712Trigger_1", "Actor/Gadget/Q703712Trigger_1", 70900002, 0, points._Q703712Trigger_1Point_.pos, points._Q703712Trigger_1Point_.rot, true, false, 3, nil, 0, 7037)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703712(arg1)
    print("OnSubFinish703712")
    this:ActorDestroy("Q703712Trigger", 7037)
    this:ActorDestroy("Q703712Trigger_1", 7037)
end

function Quest7037:OnSubStart703703(arg1)
    print("OnSubStart703703")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1339.id, 0, 703703, 30, true)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703703(arg1)
    print("OnSubFinish703703")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 1162, pointId = 12, dungeonId = 177, questId = 703703, questPointCfgId = 1}, datas.__EmbedClientConfig_6, nil, nil)
end

function Quest7037:OnSubFailed703703(arg1)
    print("OnSubFailed703703")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703730(arg1)
    print("OnSubStart703730")
    this:CreateQuestNpc(arg1, npcs.Npc17740.id, 0, false, 0)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703730(arg1)
    print("OnSubFinish703730")
    this:NpcDestroyImmediately(1162, npcs.Npc17740.alias)
end

function Quest7037:OnSubStart703740(arg1)
    print("OnSubStart703740")
    actorMgr:CreateActorWithPos("Q703740Trigger", "Actor/Gadget/Q703740Trigger", 70900002, 0, points._Q703740TriggerPoint_.pos, points._Q703740TriggerPoint_.rot, true, false, 1162, nil, 0, 7037)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703740(arg1)
    print("OnSubFinish703740")
    this:ActorDestroy("Q703740Trigger", 7037)
end

function Quest7037:OnSubStart703704(arg1)
    print("OnSubStart703704")
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703704(arg1)
    print("OnSubFinish703704")
end

function Quest7037:OnSubFailed703704(arg1)
    print("OnSubFailed703704")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703705(arg1)
    print("OnSubStart703705")
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703705(arg1)
    print("OnSubFinish703705")
end

function Quest7037:OnSubFailed703705(arg1)
    print("OnSubFailed703705")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703706(arg1)
    print("OnSubStart703706")
    this:DeployStoryByQuest(110703700)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703706(arg1)
    print("OnSubFinish703706")
    this:CancelStoryByQuest(110703700)
end

function Quest7037:OnSubFailed703706(arg1)
    print("OnSubFailed703706")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703780(arg1)
    print("OnSubStart703780")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc17740.id, 0, 703780, 70, true)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703780(arg1)
    print("OnSubFinish703780")
    this:NpcDestroyImmediately(20384, npcs.Npc17740.alias)
end

function Quest7037:OnSubFailed703780(arg1)
    print("OnSubFailed703780")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703707(arg1)
    print("OnSubStart703707")
    this:DeployStoryByQuest(110703701)
    actorMgr:CreateActorWithPos("Q703707Trigger", "Actor/Gadget/Q703707Trigger", 70900002, 0, points._Q703707TriggerPoint_.pos, points._Q703707TriggerPoint_.rot, true, false, 20384, nil, 0, 7037)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703707(arg1)
    print("OnSubFinish703707")
    this:CancelStoryByQuest(110703701)
    this:ActorDestroy("Q703707Trigger", 7037)
end

function Quest7037:OnSubFailed703707(arg1)
    print("OnSubFailed703707")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703713(arg1)
    print("OnSubStart703713")
    actorMgr:CreateActorWithPos("Q703713Trigger", "Actor/Gadget/Q703713Trigger", 70900002, 0, points._Q703713TriggerPoint_.pos, points._Q703713TriggerPoint_.rot, true, false, 20384, nil, 0, 7037)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703713(arg1)
    print("OnSubFinish703713")
    this:ActorDestroy("Q703713Trigger", 7037)
end

function Quest7037:OnSubFailed703713(arg1)
    print("OnSubFailed703713")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703719(arg1)
    print("OnSubStart703719")
    this:CreateQuestNpc(arg1, npcs.Npc17740.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q703719Trigger", "Actor/Gadget/Q703719Trigger", 70900002, 0, points._Q703719TriggerPoint_.pos, points._Q703719TriggerPoint_.rot, true, false, 3, nil, 0, 7037)
    actorMgr:CreateActorWithPos("Q703719Trigger_1", "Actor/Gadget/Q703719Trigger_1", 70900002, 0, points._Q703719Trigger_1Point_.pos, points._Q703719Trigger_1Point_.rot, true, false, 20384, nil, 0, 7037)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703719(arg1)
    print("OnSubFinish703719")
    this:NpcDestroyImmediately(1162, npcs.Npc17740.alias)
    this:ActorDestroy("Q703719Trigger", 7037)
    this:ActorDestroy("Q703719Trigger_1", 7037)
end

function Quest7037:OnSubStart703708(arg1)
    print("OnSubStart703708")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1339.id, 0, 703708, 30, true)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703708(arg1)
    print("OnSubFinish703708")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2357, dungeonId = 1357, questId = 703708, questPointCfgId = 1}, datas.PlayerenterdungeonDataAQ, nil, nil)
end

function Quest7037:OnSubFailed703708(arg1)
    print("OnSubFailed703708")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703718(arg1)
    print("OnSubStart703718")
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703718(arg1)
    print("OnSubFinish703718")
end

function Quest7037:OnSubStart703709(arg1)
    print("OnSubStart703709")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1339.id, 0, 703709, 70, true)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703709(arg1)
    print("OnSubFinish703709")
    this:NpcDestroyImmediately(20390, npcs.Npc1339.alias)
end

function Quest7037:OnSubFailed703709(arg1)
    print("OnSubFailed703709")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703717(arg1)
    print("OnSubStart703717")
    this:CreateQuestNpc(arg1, npcs.Npc17740.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q703717Trigger", "Actor/Gadget/Q703717Trigger", 70900002, 0, points._Q703717TriggerPoint_.pos, points._Q703717TriggerPoint_.rot, true, false, 3, nil, 0, 7037)
    actorMgr:CreateActorWithPos("Q703717Trigger_1", "Actor/Gadget/Q703717Trigger_1", 70900002, 0, points._Q703717Trigger_1Point_.pos, points._Q703717Trigger_1Point_.rot, true, false, 20390, nil, 0, 7037)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703717(arg1)
    print("OnSubFinish703717")
    this:NpcDestroyImmediately(1162, npcs.Npc17740.alias)
    this:ActorDestroy("Q703717Trigger", 7037)
    this:ActorDestroy("Q703717Trigger_1", 7037)
end

function Quest7037:OnSubStart703710(arg1)
    print("OnSubStart703710")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 30, 703710)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703710(arg1)
    print("OnSubFinish703710")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2369, dungeonId = 1364, questId = 703710, questPointCfgId = 1}, datas.__EmbedClientConfig_15, nil, nil)
end

function Quest7037:OnSubFailed703710(arg1)
    print("OnSubFailed703710")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703716(arg1)
    print("OnSubStart703716")
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703716(arg1)
    print("OnSubFinish703716")
end

function Quest7037:OnSubStart703711(arg1)
    print("OnSubStart703711")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc17767.id, 0, 703711, 40, true)
    this:DeployStoryByQuest(110703710)
end

function Quest7037:OnSubFinish703711(arg1)
    print("OnSubFinish703711")
    this:NpcDestroyImmediately(20397, npcs.Npc17767.alias)
    this:CancelStoryByQuest(110703710)
end

function Quest7037:OnSubFailed703711(arg1)
    print("OnSubFailed703711")
    this:RecycleAllRes()
end

function Quest7037:OnSubStart703720(arg1)
    print("OnSubStart703720")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Paimon.id, 0, 703720, 30, true)
    actorMgr:CreateActorWithPos("Q703720Trigger", "Actor/Gadget/Q703720Trigger", 70900002, 0, points._Q703720TriggerPoint_.pos, points._Q703720TriggerPoint_.rot, true, false, 20397, nil, 0, 7037)
end

function Quest7037:OnSubFinish703720(arg1)
    print("OnSubFinish703720")
    this:NpcDestroyImmediately(1158, npcs.Paimon.alias)
    this:ActorDestroy("Q703720Trigger", 7037)
end

function Quest7037:OnSubStart703721(arg1)
    print("OnSubStart703721")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 70, 703721)
end

function Quest7037:OnSubFinish703721(arg1)
    print("OnSubFinish703721")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 1162, pointId = 16, dungeonId = 1390, questId = 703721, questPointCfgId = 1}, datas.PlayerEnterDungeonDatablack, nil, nil)
end

function Quest7037:OnSubStart703722(arg1)
    print("OnSubStart703722")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Paimon.id, 0, 703722, 30, true)
end

function Quest7037:OnSubFinish703722(arg1)
    print("OnSubFinish703722")
    this:NpcDestroyImmediately(20431, npcs.Paimon.alias)
end

function Quest7037:OnSubStart703723(arg1)
    print("OnSubStart703723")
    actorMgr:CreateActorWithPos("Q703723Trigger", "Actor/Gadget/Q703723Trigger", 70900002, 0, points._Q703723TriggerPoint_.pos, points._Q703723TriggerPoint_.rot, true, false, 20431, nil, 0, 7037)
end

function Quest7037:OnSubFinish703723(arg1)
    print("OnSubFinish703723")
    this:ActorDestroy("Q703723Trigger", 7037)
end

return Quest7037
