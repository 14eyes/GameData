require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7036 = class("Quest7036", QuestActorProxy)
Quest7036.defaultAlias = "Quest7036"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7036:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7036:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["703601"] = self.OnSubStart703601,
        ["703602"] = self.OnSubStart703602,
        ["703603"] = self.OnSubStart703603,
        ["703641"] = self.OnSubStart703641,
        ["703640"] = self.OnSubStart703640,
        ["703604"] = self.OnSubStart703604,
        ["703642"] = self.OnSubStart703642,
        ["703605"] = self.OnSubStart703605,
        ["703606"] = self.OnSubStart703606,
        ["703607"] = self.OnSubStart703607,
        ["703608"] = self.OnSubStart703608
    }
end

function Quest7036:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["703601"] = self.OnSubFinish703601,
        ["703602"] = self.OnSubFinish703602,
        ["703603"] = self.OnSubFinish703603,
        ["703641"] = self.OnSubFinish703641,
        ["703640"] = self.OnSubFinish703640,
        ["703604"] = self.OnSubFinish703604,
        ["703642"] = self.OnSubFinish703642,
        ["703605"] = self.OnSubFinish703605,
        ["703606"] = self.OnSubFinish703606,
        ["703607"] = self.OnSubFinish703607,
        ["703608"] = self.OnSubFinish703608
    }
end

function Quest7036:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["703604"] = self.OnSubFailed703604}
end

function Quest7036:Start()
    print("Start")
end

function Quest7036:OnDestroy()
    print("OnDestroy")
end

function Quest7036:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7036:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7036:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7036:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q703602Trigger", 7036)
    this:ActorDestroy("Q703607Trigger", 7036)
    this:ActorDestroy("Q703642Trigger", 7036)
end

function Quest7036:ActorDestroy(arg1, arg2)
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

function Quest7036:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7036:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest7036:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7036:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7036:OnSubStart703601(arg1)
    print("OnSubStart703601")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 7036):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:NpcCreateWithNpcTriggerAndBlackscreen(703601, 0, 10, 1, npcs.Npc1330.id)
end

function Quest7036:OnSubFinish703601(arg1)
    print("OnSubFinish703601")
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1330.alias)
end

function Quest7036:OnSubStart703602(arg1)
    print("OnSubStart703602")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1330.id, 0, 703602, 30, true)
    actorMgr:CreateActorWithPos("Q703602Trigger", "Actor/Gadget/Q703602Trigger", 70900002, 0, points._Q703602TriggerPoint_.pos, points._Q703602TriggerPoint_.rot, true, false, 1162, nil, 0, 7036)
end

function Quest7036:OnSubFinish703602(arg1)
    print("OnSubFinish703602")
    this:NpcDestroyImmediately(3, npcs.Npc1330.alias)
    this:ActorDestroy("Q703602Trigger", 7036)
end

function Quest7036:OnSubStart703603(arg1)
    print("OnSubStart703603")
    this:CreateQuestNpc(arg1, npcs.Npc7453.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc10200.id, 0, 5, 703603)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7036):DoFreeStyle(1120, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7036):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17586.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17586.alias, 7036):DoFreeStyle(1130, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17586.alias, 7036):DisableInteeHeadCtrl(true)
end

function Quest7036:OnSubFinish703603(arg1)
    print("OnSubFinish703603")
    this:NpcDestroyImmediately(3, npcs.Npc10200.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17586.alias)
end

function Quest7036:OnSubStart703641(arg1)
    print("OnSubStart703641")
    this:NpcCreateWithNpcTrigger(npcs.Npc1336.id, 0, 10, 703641)
end

function Quest7036:OnSubFinish703641(arg1)
    print("OnSubFinish703641")
    this:NpcDestroyImmediately(3, npcs.Npc1336.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2355, dungeonId = 1365, questId = 703641, questPointCfgId = 1}, datas.__EmbedClientConfig_8, nil, nil)
end

function Quest7036:OnSubStart703640(arg1)
    print("OnSubStart703640")
end

function Quest7036:OnSubFinish703640(arg1)
    print("OnSubFinish703640")
end

function Quest7036:OnSubStart703604(arg1)
    print("OnSubStart703604")
    this:DeployStoryByQuest(110703600)
end

function Quest7036:OnSubFinish703604(arg1)
    print("OnSubFinish703604")
    this:CancelStoryByQuest(110703600)
end

function Quest7036:OnSubFailed703604(arg1)
    print("OnSubFailed703604")
    this:RecycleAllRes()
end

function Quest7036:OnSubStart703642(arg1)
    print("OnSubStart703642")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1336.id, 0, 703642, 20, true)
    this:CallDelayByQuest("703642", 0.5, function(arg1)
        this:AfterMainPageActiveSafeCall(function(arg1)
            actorMgr:CreateActorWithPos("Q703642Trigger", "Actor/Gadget/Q703642Trigger", 70900002, 0, points._Q703642TriggerPoint_.pos, points._Q703642TriggerPoint_.rot, true, false, 20398, nil, 0, 7036)
        end, true)
    end)
end

function Quest7036:OnSubFinish703642(arg1)
    print("OnSubFinish703642")
    this:NpcDestroyImmediately(3, npcs.Npc7453.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1336.alias)
    this:TransmitPlayerWithQuestIdByData(703642, 1, datas.TransmitDataStop, nil, nil, nil)
    this:ActorDestroy("Q703642Trigger", 7036)
end

function Quest7036:OnSubStart703605(arg1)
    print("OnSubStart703605")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1333.id, 0, 703605, 10, true)
end

function Quest7036:OnSubFinish703605(arg1)
    print("OnSubFinish703605")
    this:NpcDestroyImmediately(3, npcs.Npc1333.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2430, dungeonId = 1389, questId = 703605, questPointCfgId = 1}, datas.PlayerEnterDungeonDatablack, nil, nil)
end

function Quest7036:OnSubStart703606(arg1)
    print("OnSubStart703606")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1339.id, 0, 703606, 30, true)
end

function Quest7036:OnSubFinish703606(arg1)
    print("OnSubFinish703606")
    this:NpcDestroyImmediately(20430, npcs.Npc1339.alias)
end

function Quest7036:OnSubStart703607(arg1)
    print("OnSubStart703607")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1339.id, 0, 703607, 30, true)
    actorMgr:CreateActorWithPos("Q703607Trigger", "Actor/Gadget/Q703607Trigger", 70900002, 0, points._Q703607TriggerPoint_.pos, points._Q703607TriggerPoint_.rot, true, false, 20430, nil, 0, 7036)
end

function Quest7036:OnSubFinish703607(arg1)
    print("OnSubFinish703607")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:TransmitPlayerWithQuestIdByData(703607, 1, datas.TransmitDatablack, nil, nil, nil)
    this:ActorDestroy("Q703607Trigger", 7036)
end

function Quest7036:OnSubStart703608(arg1)
    print("OnSubStart703608")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1339.id, 0, 703608, 10, true)
end

function Quest7036:OnSubFinish703608(arg1)
    print("OnSubFinish703608")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
end

return Quest7036
