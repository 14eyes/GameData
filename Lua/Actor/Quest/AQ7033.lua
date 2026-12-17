require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7033 = class("Quest7033", QuestActorProxy)
Quest7033.defaultAlias = "Quest7033"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7033:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7033:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["703314"] = self.OnSubStart703314,
        ["703301"] = self.OnSubStart703301,
        ["703302"] = self.OnSubStart703302,
        ["703303"] = self.OnSubStart703303,
        ["703306"] = self.OnSubStart703306,
        ["703308"] = self.OnSubStart703308,
        ["703357"] = self.OnSubStart703357,
        ["703358"] = self.OnSubStart703358,
        ["703359"] = self.OnSubStart703359,
        ["703360"] = self.OnSubStart703360,
        ["703309"] = self.OnSubStart703309,
        ["703361"] = self.OnSubStart703361,
        ["703335"] = self.OnSubStart703335,
        ["703310"] = self.OnSubStart703310,
        ["703337"] = self.OnSubStart703337,
        ["703311"] = self.OnSubStart703311,
        ["703339"] = self.OnSubStart703339,
        ["703312"] = self.OnSubStart703312,
        ["703342"] = self.OnSubStart703342,
        ["703315"] = self.OnSubStart703315,
        ["703316"] = self.OnSubStart703316,
        ["703317"] = self.OnSubStart703317,
        ["703344"] = self.OnSubStart703344,
        ["703318"] = self.OnSubStart703318,
        ["703319"] = self.OnSubStart703319,
        ["703320"] = self.OnSubStart703320,
        ["703345"] = self.OnSubStart703345,
        ["703321"] = self.OnSubStart703321,
        ["703347"] = self.OnSubStart703347,
        ["703322"] = self.OnSubStart703322,
        ["703352"] = self.OnSubStart703352,
        ["703324"] = self.OnSubStart703324,
        ["703325"] = self.OnSubStart703325,
        ["703326"] = self.OnSubStart703326,
        ["703354"] = self.OnSubStart703354,
        ["703327"] = self.OnSubStart703327,
        ["703328"] = self.OnSubStart703328,
        ["703329"] = self.OnSubStart703329,
        ["703330"] = self.OnSubStart703330,
        ["703331"] = self.OnSubStart703331,
        ["703332"] = self.OnSubStart703332,
        ["703333"] = self.OnSubStart703333,
        ["703355"] = self.OnSubStart703355,
        ["703334"] = self.OnSubStart703334,
        ["703313"] = self.OnSubStart703313,
        ["703353"] = self.OnSubStart703353,
        ["703351"] = self.OnSubStart703351,
        ["703348"] = self.OnSubStart703348,
        ["703346"] = self.OnSubStart703346,
        ["703343"] = self.OnSubStart703343,
        ["703341"] = self.OnSubStart703341,
        ["703340"] = self.OnSubStart703340,
        ["703336"] = self.OnSubStart703336,
        ["703338"] = self.OnSubStart703338,
        ["703356"] = self.OnSubStart703356,
        ["703350"] = self.OnSubStart703350,
        ["703323"] = self.OnSubStart703323,
        ["703349"] = self.OnSubStart703349,
        ["703304"] = self.OnSubStart703304,
        ["703305"] = self.OnSubStart703305,
        ["703307"] = self.OnSubStart703307
    }
end

function Quest7033:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["703314"] = self.OnSubFinish703314,
        ["703301"] = self.OnSubFinish703301,
        ["703302"] = self.OnSubFinish703302,
        ["703303"] = self.OnSubFinish703303,
        ["703306"] = self.OnSubFinish703306,
        ["703308"] = self.OnSubFinish703308,
        ["703357"] = self.OnSubFinish703357,
        ["703358"] = self.OnSubFinish703358,
        ["703359"] = self.OnSubFinish703359,
        ["703360"] = self.OnSubFinish703360,
        ["703309"] = self.OnSubFinish703309,
        ["703361"] = self.OnSubFinish703361,
        ["703335"] = self.OnSubFinish703335,
        ["703310"] = self.OnSubFinish703310,
        ["703337"] = self.OnSubFinish703337,
        ["703311"] = self.OnSubFinish703311,
        ["703339"] = self.OnSubFinish703339,
        ["703312"] = self.OnSubFinish703312,
        ["703342"] = self.OnSubFinish703342,
        ["703315"] = self.OnSubFinish703315,
        ["703316"] = self.OnSubFinish703316,
        ["703317"] = self.OnSubFinish703317,
        ["703344"] = self.OnSubFinish703344,
        ["703318"] = self.OnSubFinish703318,
        ["703319"] = self.OnSubFinish703319,
        ["703320"] = self.OnSubFinish703320,
        ["703345"] = self.OnSubFinish703345,
        ["703321"] = self.OnSubFinish703321,
        ["703347"] = self.OnSubFinish703347,
        ["703322"] = self.OnSubFinish703322,
        ["703352"] = self.OnSubFinish703352,
        ["703324"] = self.OnSubFinish703324,
        ["703325"] = self.OnSubFinish703325,
        ["703326"] = self.OnSubFinish703326,
        ["703354"] = self.OnSubFinish703354,
        ["703327"] = self.OnSubFinish703327,
        ["703328"] = self.OnSubFinish703328,
        ["703329"] = self.OnSubFinish703329,
        ["703330"] = self.OnSubFinish703330,
        ["703331"] = self.OnSubFinish703331,
        ["703332"] = self.OnSubFinish703332,
        ["703333"] = self.OnSubFinish703333,
        ["703355"] = self.OnSubFinish703355,
        ["703334"] = self.OnSubFinish703334,
        ["703313"] = self.OnSubFinish703313,
        ["703353"] = self.OnSubFinish703353,
        ["703351"] = self.OnSubFinish703351,
        ["703348"] = self.OnSubFinish703348,
        ["703346"] = self.OnSubFinish703346,
        ["703343"] = self.OnSubFinish703343,
        ["703341"] = self.OnSubFinish703341,
        ["703340"] = self.OnSubFinish703340,
        ["703336"] = self.OnSubFinish703336,
        ["703338"] = self.OnSubFinish703338,
        ["703356"] = self.OnSubFinish703356,
        ["703350"] = self.OnSubFinish703350,
        ["703323"] = self.OnSubFinish703323,
        ["703349"] = self.OnSubFinish703349,
        ["703304"] = self.OnSubFinish703304,
        ["703305"] = self.OnSubFinish703305,
        ["703307"] = self.OnSubFinish703307
    }
end

function Quest7033:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["703310"] = self.OnSubFailed703310,
        ["703311"] = self.OnSubFailed703311,
        ["703312"] = self.OnSubFailed703312,
        ["703315"] = self.OnSubFailed703315,
        ["703316"] = self.OnSubFailed703316,
        ["703317"] = self.OnSubFailed703317,
        ["703318"] = self.OnSubFailed703318,
        ["703319"] = self.OnSubFailed703319,
        ["703320"] = self.OnSubFailed703320,
        ["703321"] = self.OnSubFailed703321,
        ["703322"] = self.OnSubFailed703322,
        ["703324"] = self.OnSubFailed703324,
        ["703325"] = self.OnSubFailed703325,
        ["703326"] = self.OnSubFailed703326,
        ["703327"] = self.OnSubFailed703327,
        ["703328"] = self.OnSubFailed703328,
        ["703329"] = self.OnSubFailed703329,
        ["703330"] = self.OnSubFailed703330,
        ["703331"] = self.OnSubFailed703331,
        ["703332"] = self.OnSubFailed703332,
        ["703333"] = self.OnSubFailed703333,
        ["703334"] = self.OnSubFailed703334,
        ["703323"] = self.OnSubFailed703323
    }
end

function Quest7033:Start()
    print("Start")
end

function Quest7033:OnDestroy()
    print("OnDestroy")
end

function Quest7033:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7033:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7033:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7033:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q703301Trigger", 7033)
    this:ActorDestroy("Q703303Trigger", 7033)
    this:ActorDestroy("Q703325Trigger_1", 7033)
end

function Quest7033:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 70333201 then
        this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2282, dungeonId = 1367, questId = 703335, questPointCfgId = 1}, datas.__EmbedClientConfig_1, nil, nil)
    elseif arg1 == 70335901 then
        this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2282, dungeonId = 1367, questId = 703337, questPointCfgId = 1}, datas.__EmbedClientConfig_2, nil, nil)
    elseif arg1 == 70336001 then
        this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2282, dungeonId = 1367, questId = 703339, questPointCfgId = 1}, datas.__EmbedClientConfig_3, nil, nil)
    elseif arg1 == 70336201 then
        this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2283, dungeonId = 1366, questId = 703342, questPointCfgId = 1}, datas.__EmbedClientConfig_4, nil, nil)
    elseif arg1 == 70336401 then
        this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2284, dungeonId = 1361, questId = 703344, questPointCfgId = 1}, datas.__EmbedClientConfig_5, nil, nil)
    elseif arg1 == 70336601 then
        this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2284, dungeonId = 1361, questId = 703345, questPointCfgId = 1}, datas.__EmbedClientConfig_6, nil, nil)
    elseif arg1 == 70336801 then
        this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2284, dungeonId = 1361, questId = 703347, questPointCfgId = 1}, datas.__EmbedClientConfig_7, nil, nil)
    elseif arg1 == 70337001 then
        this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2285, dungeonId = 1368, questId = 703352, questPointCfgId = 1}, datas.__EmbedClientConfig_8, nil, nil)
    elseif arg1 == 70337201 then
        this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2286, dungeonId = 1369, questId = 703354, questPointCfgId = 1}, datas.__EmbedClientConfig_9, nil, nil)
    elseif arg1 == 70337401 then
        this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2286, dungeonId = 1369, questId = 703355, questPointCfgId = 1}, datas.__EmbedClientConfig_10, nil, nil)
    end
end

function Quest7033:ActorDestroy(arg1, arg2)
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

function Quest7033:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7033:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest7033:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7033:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7033:OnSubStart703314(arg1)
    print("OnSubStart703314")
    actorUtils.FinishQuestWithParam({false}, {703314})
end

function Quest7033:OnSubFinish703314(arg1)
    print("OnSubFinish703314")
    this:ActionSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_703399, nil)
    end)
end

function Quest7033:OnSubStart703301(arg1)
    print("OnSubStart703301")
    this:NotifyTo(npcs.Npc7545.alias, 1, true)
    actorMgr:CreateActorWithPos("Q703301Trigger", "Actor/Gadget/Q703301Trigger", 70900002, 0, points._Q703301TriggerPoint_.pos, points._Q703301TriggerPoint_.rot, true, false, 3, nil, 0, 7033)
end

function Quest7033:OnSubFinish703301(arg1)
    print("OnSubFinish703301")
    this:LightNotifyTo(npcs.Npc7545.alias, 0, true)
    this:ClearNarratorTask()
end

function Quest7033:OnSubStart703302(arg1)
    print("OnSubStart703302")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703302, 0, 15, 0, npcs.Npc1338.id)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 7033):DoFreeStyle(1407, true, nil, true, true, false, true)
    this:NotifyTo(npcs.Npc7545.alias, 1, true)
end

function Quest7033:OnSubFinish703302(arg1)
    print("OnSubFinish703302")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
    this:LightNotifyTo(npcs.Npc7545.alias, 0, true)
end

function Quest7033:OnSubStart703303(arg1)
    print("OnSubStart703303")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 10, 703303)
    this:GetQuestNpcActor(npcs.Npc1339.alias, 7033):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:NotifyTo(npcs.Npc3565.alias, 1, true)
    this:NotifyTo(npcs.Npc7545.alias, 1, true)
    actorMgr:CreateActorWithPos("Q703303Trigger", "Actor/Gadget/Q703303Trigger", 70900002, 0, points._Q703303TriggerPoint_.pos, points._Q703303TriggerPoint_.rot, true, false, 1162, nil, 0, 7033)
end

function Quest7033:OnSubFinish703303(arg1)
    print("OnSubFinish703303")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:LightNotifyTo(npcs.Npc3565.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7545.alias, 0, true)
    this:TransmitPlayerWithQuestIdByData(703303, 1, datas.TransmitData_01black, nil, nil, nil)
    this:ClearNarratorTask()
end

function Quest7033:OnSubStart703306(arg1)
    print("OnSubStart703306")
    this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 7033):DoFreeStyle(1407, true, nil, true, true, false, true)
    this:NpcCreateWithNpcTrigger(npcs.Npc1330.id, 0, 30, 703306)
end

function Quest7033:OnSubFinish703306(arg1)
    print("OnSubFinish703306")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1330.alias)
    this:TransmitPlayerWithQuestIdByData(703306, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7033:OnSubStart703308(arg1)
    print("OnSubStart703308")
    this:CreateQuestNpc(arg1, npcs.Npc1080.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1080.alias, 7033):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc16569.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc16569.alias, 7033):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1341.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 7033):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1071.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1071.alias, 7033):DoFreeStyle(1130, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1072.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1072.alias, 7033):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1074.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1074.alias, 7033):DoFreeStyle(1090, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1336.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1336.alias, 7033):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:NpcCreateWithNpcTrigger(npcs.Npc10200.id, 0, 15, 703308)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7033):DoFreeStyle(1190, true, nil, true, true, false, true)
end

function Quest7033:OnSubFinish703308(arg1)
    print("OnSubFinish703308")
    this:NpcDestroyImmediately(3, npcs.Npc1336.alias)
    this:TransmitPlayerWithQuestIdByData(703308, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7033:OnSubStart703357(arg1)
    print("OnSubStart703357")
end

function Quest7033:OnSubFinish703357(arg1)
    print("OnSubFinish703357")
end

function Quest7033:OnSubStart703358(arg1)
    print("OnSubStart703358")
end

function Quest7033:OnSubFinish703358(arg1)
    print("OnSubFinish703358")
end

function Quest7033:OnSubStart703359(arg1)
    print("OnSubStart703359")
end

function Quest7033:OnSubFinish703359(arg1)
    print("OnSubFinish703359")
end

function Quest7033:OnSubStart703360(arg1)
    print("OnSubStart703360")
end

function Quest7033:OnSubFinish703360(arg1)
    print("OnSubFinish703360")
end

function Quest7033:OnSubStart703309(arg1)
    print("OnSubStart703309")
    this:CreateQuestNpc(arg1, npcs.Npc10200.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7033):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1330.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1080.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1080.alias, 7033):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc16569.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc16569.alias, 7033):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1341.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 7033):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1071.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1071.alias, 7033):DoFreeStyle(1130, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1072.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1072.alias, 7033):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1074.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1074.alias, 7033):DoFreeStyle(1090, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1336.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1336.alias, 7033):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc17866.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1336.alias, 7033):DisableInteeHeadCtrl(true)
end

function Quest7033:OnSubFinish703309(arg1)
    print("OnSubFinish703309")
    this:NpcDestroyImmediately(3, npcs.Npc17866.alias)
    this:GetQuestNpcActor(npcs.Npc1336.alias, 7033):DisableInteeHeadCtrl(false)
end

function Quest7033:OnSubStart703361(arg1)
    print("OnSubStart703361")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc10200.id, 0, 703361, 20, true)
end

function Quest7033:OnSubFinish703361(arg1)
    print("OnSubFinish703361")
    this:NpcDestroyImmediately(3, npcs.Npc1071.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1072.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1074.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1080.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1330.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1336.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1341.alias)
    this:NpcDestroyImmediately(3, npcs.Npc10200.alias)
    this:NpcDestroyImmediately(3, npcs.Npc16569.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2282, dungeonId = 1367, questId = 703361, questPointCfgId = 1}, datas.__EmbedClientConfig_29, nil, nil)
end

function Quest7033:OnSubStart703335(arg1)
    print("OnSubStart703335")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
end

function Quest7033:OnSubFinish703335(arg1)
    print("OnSubFinish703335")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
end

function Quest7033:OnSubStart703310(arg1)
    print("OnSubStart703310")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17386.id, 0, 703310, 50, true)
end

function Quest7033:OnSubFinish703310(arg1)
    print("OnSubFinish703310")
    this:NpcDestroyImmediately(20400, npcs.Npc17386.alias)
end

function Quest7033:OnSubFailed703310(arg1)
    print("OnSubFailed703310")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703337(arg1)
    print("OnSubStart703337")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
end

function Quest7033:OnSubFinish703337(arg1)
    print("OnSubFinish703337")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
end

function Quest7033:OnSubStart703311(arg1)
    print("OnSubStart703311")
end

function Quest7033:OnSubFinish703311(arg1)
    print("OnSubFinish703311")
end

function Quest7033:OnSubFailed703311(arg1)
    print("OnSubFailed703311")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703339(arg1)
    print("OnSubStart703339")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
end

function Quest7033:OnSubFinish703339(arg1)
    print("OnSubFinish703339")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
end

function Quest7033:OnSubStart703312(arg1)
    print("OnSubStart703312")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17386.id, 0, 703312, 50, true)
end

function Quest7033:OnSubFinish703312(arg1)
    print("OnSubFinish703312")
    this:NpcDestroyImmediately(20400, npcs.Npc17386.alias)
end

function Quest7033:OnSubFailed703312(arg1)
    print("OnSubFailed703312")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703342(arg1)
    print("OnSubStart703342")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
    if sceneData.currSceneID == 20400 then
        this:LevelLoadFinishSafeCall(function(arg1)
            this:PlayerEnterDungeonByData({entrySceneId = 20400, pointId = 2, dungeonId = 1366, questId = 703342, questPointCfgId = 2}, datas.__EmbedClientConfig_31, nil, nil)
        end)
    end
end

function Quest7033:OnSubFinish703342(arg1)
    print("OnSubFinish703342")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
end

function Quest7033:OnSubStart703315(arg1)
    print("OnSubStart703315")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17386.id, 0, 703315, 15, true)
end

function Quest7033:OnSubFinish703315(arg1)
    print("OnSubFinish703315")
    this:NpcDestroyImmediately(20399, npcs.Npc17386.alias)
    this:TransmitPlayerWithQuestIdByData(703315, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7033:OnSubFailed703315(arg1)
    print("OnSubFailed703315")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703316(arg1)
    print("OnSubStart703316")
end

function Quest7033:OnSubFinish703316(arg1)
    print("OnSubFinish703316")
end

function Quest7033:OnSubFailed703316(arg1)
    print("OnSubFailed703316")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703317(arg1)
    print("OnSubStart703317")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17386.id, 0, 703317, 50, true)
end

function Quest7033:OnSubFinish703317(arg1)
    print("OnSubFinish703317")
    this:NpcDestroyImmediately(20399, npcs.Npc17386.alias)
end

function Quest7033:OnSubFailed703317(arg1)
    print("OnSubFailed703317")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703344(arg1)
    print("OnSubStart703344")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
    if sceneData.currSceneID == 20399 then
        this:LevelLoadFinishSafeCall(function(arg1)
            this:PlayerEnterDungeonByData({entrySceneId = 20399, pointId = 1, dungeonId = 1361, questId = 703344, questPointCfgId = 2}, datas.__EmbedClientConfig_32, nil, nil)
        end)
    end
end

function Quest7033:OnSubFinish703344(arg1)
    print("OnSubFinish703344")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
end

function Quest7033:OnSubStart703318(arg1)
    print("OnSubStart703318")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17386.id, 0, 703318, 50, true)
end

function Quest7033:OnSubFinish703318(arg1)
    print("OnSubFinish703318")
    this:NpcDestroyImmediately(20394, npcs.Npc17386.alias)
end

function Quest7033:OnSubFailed703318(arg1)
    print("OnSubFailed703318")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703319(arg1)
    print("OnSubStart703319")
end

function Quest7033:OnSubFinish703319(arg1)
    print("OnSubFinish703319")
    this:TransmitPlayerWithQuestIdByData(703319, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7033:OnSubFailed703319(arg1)
    print("OnSubFailed703319")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703320(arg1)
    print("OnSubStart703320")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17386.id, 0, 703320, 30, true)
end

function Quest7033:OnSubFinish703320(arg1)
    print("OnSubFinish703320")
    this:NpcDestroyImmediately(20394, npcs.Npc17386.alias)
    actorUtils.ShowContext("General", 0, "ART/UI/Menus/Page/InLevel/SCRQBattle/SCRQBattleMaskLoading")
end

function Quest7033:OnSubFailed703320(arg1)
    print("OnSubFailed703320")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703345(arg1)
    print("OnSubStart703345")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
end

function Quest7033:OnSubFinish703345(arg1)
    print("OnSubFinish703345")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
end

function Quest7033:OnSubStart703321(arg1)
    print("OnSubStart703321")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17386.id, 0, 703321, 15, true)
end

function Quest7033:OnSubFinish703321(arg1)
    print("OnSubFinish703321")
    this:NpcDestroyImmediately(20394, npcs.Npc17386.alias)
end

function Quest7033:OnSubFailed703321(arg1)
    print("OnSubFailed703321")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703347(arg1)
    print("OnSubStart703347")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
end

function Quest7033:OnSubFinish703347(arg1)
    print("OnSubFinish703347")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
end

function Quest7033:OnSubStart703322(arg1)
    print("OnSubStart703322")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17386.id, 0, 703322, 15, true)
end

function Quest7033:OnSubFinish703322(arg1)
    print("OnSubFinish703322")
    this:NpcDestroyImmediately(20394, npcs.Npc17386.alias)
end

function Quest7033:OnSubFailed703322(arg1)
    print("OnSubFailed703322")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703352(arg1)
    print("OnSubStart703352")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
    if sceneData.currSceneID == 20394 then
        this:LevelLoadFinishSafeCall(function(arg1)
            this:PlayerEnterDungeonByData({entrySceneId = 20394, pointId = 1, dungeonId = 1368, questId = 703352, questPointCfgId = 2}, datas.__EmbedClientConfig_33, nil, nil)
        end)
    end
end

function Quest7033:OnSubFinish703352(arg1)
    print("OnSubFinish703352")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
end

function Quest7033:OnSubStart703324(arg1)
    print("OnSubStart703324")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc10200.id, 0, 703324, 20, true)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7033):DoFreeStyle(1230, true, nil, true, true, false, true)
end

function Quest7033:OnSubFinish703324(arg1)
    print("OnSubFinish703324")
    this:NpcDestroyImmediately(20401, npcs.Npc10200.alias)
end

function Quest7033:OnSubFailed703324(arg1)
    print("OnSubFailed703324")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703325(arg1)
    print("OnSubStart703325")
    actorMgr:CreateActorWithPos("Q703325Trigger_1", "Actor/Gadget/Q703325Trigger_1", 70900002, 0, points._Q703325Trigger_1Point_.pos, points._Q703325Trigger_1Point_.rot, true, false, 20401, nil, 0, 7033)
end

function Quest7033:OnSubFinish703325(arg1)
    print("OnSubFinish703325")
end

function Quest7033:OnSubFailed703325(arg1)
    print("OnSubFailed703325")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703326(arg1)
    print("OnSubStart703326")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc10200.id, 0, 703326, 30, true)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7033):DoFreeStyle(1230, true, nil, true, true, false, true)
end

function Quest7033:OnSubFinish703326(arg1)
    print("OnSubFinish703326")
    this:NpcDestroyImmediately(20401, npcs.Npc10200.alias)
end

function Quest7033:OnSubFailed703326(arg1)
    print("OnSubFailed703326")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703354(arg1)
    print("OnSubStart703354")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
    if sceneData.currSceneID == 20401 then
        this:LevelLoadFinishSafeCall(function(arg1)
            this:PlayerEnterDungeonByData({entrySceneId = 20401, pointId = 1, dungeonId = 1369, questId = 703354, questPointCfgId = 2}, datas.__EmbedClientConfig_35, nil, nil)
        end)
    end
end

function Quest7033:OnSubFinish703354(arg1)
    print("OnSubFinish703354")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
end

function Quest7033:OnSubStart703327(arg1)
    print("OnSubStart703327")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc1341.id, 0, 703327, 15, true)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 7033):DoFreeStyle(1190, true, nil, true, true, false, true)
end

function Quest7033:OnSubFinish703327(arg1)
    print("OnSubFinish703327")
    this:NpcDestroyImmediately(20402, npcs.Npc1341.alias)
    this:TransmitPlayerWithQuestIdByData(703327, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7033:OnSubFailed703327(arg1)
    print("OnSubFailed703327")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703328(arg1)
    print("OnSubStart703328")
    this:DeployStoryByQuest(110703310)
end

function Quest7033:OnSubFinish703328(arg1)
    print("OnSubFinish703328")
    this:CancelStoryByQuest(110703310)
end

function Quest7033:OnSubFailed703328(arg1)
    print("OnSubFailed703328")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110703310)
end

function Quest7033:OnSubStart703329(arg1)
    print("OnSubStart703329")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703329, 0, 50, 1.5, npcs.Npc17386.id)
end

function Quest7033:OnSubFinish703329(arg1)
    print("OnSubFinish703329")
    this:NpcDestroyImmediately(20402, npcs.Npc17386.alias)
    this:TransmitPlayerWithQuestIdByData(703329, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7033:OnSubFailed703329(arg1)
    print("OnSubFailed703329")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703330(arg1)
    print("OnSubStart703330")
    this:DeployStoryByQuest(110703311)
end

function Quest7033:OnSubFinish703330(arg1)
    print("OnSubFinish703330")
    this:CancelStoryByQuest(110703311)
end

function Quest7033:OnSubFailed703330(arg1)
    print("OnSubFailed703330")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110703311)
end

function Quest7033:OnSubStart703331(arg1)
    print("OnSubStart703331")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703331, 0, 50, 1.5, npcs.Npc17386.id)
end

function Quest7033:OnSubFinish703331(arg1)
    print("OnSubFinish703331")
    this:NpcDestroyImmediately(20402, npcs.Npc17386.alias)
    this:TransmitPlayerWithQuestIdByData(703331, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7033:OnSubFailed703331(arg1)
    print("OnSubFailed703331")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703332(arg1)
    print("OnSubStart703332")
    this:DeployStoryByQuest(110703305)
end

function Quest7033:OnSubFinish703332(arg1)
    print("OnSubFinish703332")
end

function Quest7033:OnSubFailed703332(arg1)
    print("OnSubFailed703332")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110703305)
end

function Quest7033:OnSubStart703333(arg1)
    print("OnSubStart703333")
    this:NpcCreateWithNpcTrigger(npcs.Npc17386.id, 0, 50, 703333)
end

function Quest7033:OnSubFinish703333(arg1)
    print("OnSubFinish703333")
    this:NpcDestroyImmediately(20402, npcs.Npc17386.alias)
    this:CancelStoryByQuest(110703305)
end

function Quest7033:OnSubFailed703333(arg1)
    print("OnSubFailed703333")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110703305)
end

function Quest7033:OnSubStart703355(arg1)
    print("OnSubStart703355")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
end

function Quest7033:OnSubFinish703355(arg1)
    print("OnSubFinish703355")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
end

function Quest7033:OnSubStart703334(arg1)
    print("OnSubStart703334")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17386.id, 0, 703334, 50, true)
end

function Quest7033:OnSubFinish703334(arg1)
    print("OnSubFinish703334")
    this:NpcDestroyImmediately(20402, npcs.Npc17386.alias)
end

function Quest7033:OnSubFailed703334(arg1)
    print("OnSubFailed703334")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703313(arg1)
    print("OnSubStart703313")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc10200.id, 0, 703313, 15, true)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7033):DoFreeStyle(1130, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 7033):DoFreeStyle(1407, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1341.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 7033):DoFreeStyle(1230, true, nil, true, true, false, true)
    if sceneData.currSceneID == 20402 then
        this:LevelLoadFinishSafeCall(function(arg1)
            this:TransmitPlayerWithQuestIdByData(703313, 1, datas.TransmitDZT, nil, nil, nil)
        end)
    end
end

function Quest7033:OnSubFinish703313(arg1)
    print("OnSubFinish703313")
    this:NpcDestroyImmediately(3, npcs.Npc10200.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1341.alias)
end

function Quest7033:OnSubStart703353(arg1)
    print("OnSubStart703353")
end

function Quest7033:OnSubFinish703353(arg1)
    print("OnSubFinish703353")
end

function Quest7033:OnSubStart703351(arg1)
    print("OnSubStart703351")
end

function Quest7033:OnSubFinish703351(arg1)
    print("OnSubFinish703351")
end

function Quest7033:OnSubStart703348(arg1)
    print("OnSubStart703348")
end

function Quest7033:OnSubFinish703348(arg1)
    print("OnSubFinish703348")
end

function Quest7033:OnSubStart703346(arg1)
    print("OnSubStart703346")
end

function Quest7033:OnSubFinish703346(arg1)
    print("OnSubFinish703346")
end

function Quest7033:OnSubStart703343(arg1)
    print("OnSubStart703343")
end

function Quest7033:OnSubFinish703343(arg1)
    print("OnSubFinish703343")
end

function Quest7033:OnSubStart703341(arg1)
    print("OnSubStart703341")
end

function Quest7033:OnSubFinish703341(arg1)
    print("OnSubFinish703341")
end

function Quest7033:OnSubStart703340(arg1)
    print("OnSubStart703340")
end

function Quest7033:OnSubFinish703340(arg1)
    print("OnSubFinish703340")
end

function Quest7033:OnSubStart703336(arg1)
    print("OnSubStart703336")
end

function Quest7033:OnSubFinish703336(arg1)
    print("OnSubFinish703336")
end

function Quest7033:OnSubStart703338(arg1)
    print("OnSubStart703338")
end

function Quest7033:OnSubFinish703338(arg1)
    print("OnSubFinish703338")
end

function Quest7033:OnSubStart703356(arg1)
    print("OnSubStart703356")
end

function Quest7033:OnSubFinish703356(arg1)
    print("OnSubFinish703356")
end

function Quest7033:OnSubStart703350(arg1)
    print("OnSubStart703350")
end

function Quest7033:OnSubFinish703350(arg1)
    print("OnSubFinish703350")
end

function Quest7033:OnSubStart703323(arg1)
    print("OnSubStart703323")
    this:NpcCreateWithNpcTrigger(npcs.Npc17386.id, 0, 15, 703323)
end

function Quest7033:OnSubFinish703323(arg1)
    print("OnSubFinish703323")
    this:NpcDestroyImmediately(20394, npcs.Npc17386.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 20394, pointId = 1, dungeonId = 1368, questId = 703323, questPointCfgId = 1}, datas.__EmbedClientConfig_37, nil, nil)
end

function Quest7033:OnSubFailed703323(arg1)
    print("OnSubFailed703323")
    this:RecycleAllRes()
end

function Quest7033:OnSubStart703349(arg1)
    print("OnSubStart703349")
    this:CreateQuestNpc(arg1, npcs.Npc17386.id, 0, false, 0)
end

function Quest7033:OnSubFinish703349(arg1)
    print("OnSubFinish703349")
    this:NpcDestroyImmediately(3, npcs.Npc17386.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2284, dungeonId = 1361, questId = 703349, questPointCfgId = 1}, datas.__EmbedClientConfig_38, nil, nil)
end

function Quest7033:OnSubStart703304(arg1)
    print("OnSubStart703304")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703304, 0, 15, 1, npcs.Npc1340.id)
end

function Quest7033:OnSubFinish703304(arg1)
    print("OnSubFinish703304")
    this:NpcDestroyImmediately(3, npcs.Npc1340.alias)
    this:TransmitPlayerWithQuestIdByData(703304, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7033:OnSubStart703305(arg1)
    print("OnSubStart703305")
    this:NpcCreateWithNpcTrigger(npcs.Npc1340.id, 0, 15, 703305)
    this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
end

function Quest7033:OnSubFinish703305(arg1)
    print("OnSubFinish703305")
    this:NpcDestroyImmediately(1162, npcs.Npc1340.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:TransmitPlayerWithQuestIdByData(703305, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7033:OnSubStart703307(arg1)
    print("OnSubStart703307")
end

function Quest7033:OnSubFinish703307(arg1)
    print("OnSubFinish703307")
end

return Quest7033
