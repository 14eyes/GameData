require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest40257 = class("Quest40257", QuestActorProxy)
Quest40257.defaultAlias = "Quest40257"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest40257:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest40257:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["4025701"] = self.OnSubStart4025701,
        ["4025702"] = self.OnSubStart4025702,
        ["4025704"] = self.OnSubStart4025704,
        ["4025705"] = self.OnSubStart4025705,
        ["4025706"] = self.OnSubStart4025706,
        ["4025707"] = self.OnSubStart4025707,
        ["4025708"] = self.OnSubStart4025708,
        ["4025709"] = self.OnSubStart4025709,
        ["4025710"] = self.OnSubStart4025710,
        ["4025711"] = self.OnSubStart4025711,
        ["4025712"] = self.OnSubStart4025712,
        ["4025721"] = self.OnSubStart4025721,
        ["4025722"] = self.OnSubStart4025722,
        ["4025723"] = self.OnSubStart4025723,
        ["4025713"] = self.OnSubStart4025713,
        ["4025729"] = self.OnSubStart4025729,
        ["4025714"] = self.OnSubStart4025714,
        ["4025715"] = self.OnSubStart4025715,
        ["4025732"] = self.OnSubStart4025732,
        ["4025716"] = self.OnSubStart4025716,
        ["4025717"] = self.OnSubStart4025717,
        ["4025718"] = self.OnSubStart4025718,
        ["4025719"] = self.OnSubStart4025719,
        ["4025720"] = self.OnSubStart4025720,
        ["4025725"] = self.OnSubStart4025725,
        ["4025724"] = self.OnSubStart4025724,
        ["4025726"] = self.OnSubStart4025726,
        ["4025728"] = self.OnSubStart4025728,
        ["4025727"] = self.OnSubStart4025727,
        ["4025703"] = self.OnSubStart4025703,
        ["4025731"] = self.OnSubStart4025731,
        ["4025730"] = self.OnSubStart4025730
    }
end

function Quest40257:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["4025701"] = self.OnSubFinish4025701,
        ["4025702"] = self.OnSubFinish4025702,
        ["4025704"] = self.OnSubFinish4025704,
        ["4025705"] = self.OnSubFinish4025705,
        ["4025706"] = self.OnSubFinish4025706,
        ["4025707"] = self.OnSubFinish4025707,
        ["4025708"] = self.OnSubFinish4025708,
        ["4025709"] = self.OnSubFinish4025709,
        ["4025710"] = self.OnSubFinish4025710,
        ["4025711"] = self.OnSubFinish4025711,
        ["4025712"] = self.OnSubFinish4025712,
        ["4025721"] = self.OnSubFinish4025721,
        ["4025722"] = self.OnSubFinish4025722,
        ["4025723"] = self.OnSubFinish4025723,
        ["4025713"] = self.OnSubFinish4025713,
        ["4025729"] = self.OnSubFinish4025729,
        ["4025714"] = self.OnSubFinish4025714,
        ["4025715"] = self.OnSubFinish4025715,
        ["4025732"] = self.OnSubFinish4025732,
        ["4025716"] = self.OnSubFinish4025716,
        ["4025717"] = self.OnSubFinish4025717,
        ["4025718"] = self.OnSubFinish4025718,
        ["4025719"] = self.OnSubFinish4025719,
        ["4025720"] = self.OnSubFinish4025720,
        ["4025725"] = self.OnSubFinish4025725,
        ["4025724"] = self.OnSubFinish4025724,
        ["4025726"] = self.OnSubFinish4025726,
        ["4025728"] = self.OnSubFinish4025728,
        ["4025727"] = self.OnSubFinish4025727,
        ["4025703"] = self.OnSubFinish4025703,
        ["4025731"] = self.OnSubFinish4025731,
        ["4025730"] = self.OnSubFinish4025730
    }
end

function Quest40257:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["4025704"] = self.OnSubFailed4025704,
        ["4025707"] = self.OnSubFailed4025707,
        ["4025708"] = self.OnSubFailed4025708,
        ["4025709"] = self.OnSubFailed4025709,
        ["4025710"] = self.OnSubFailed4025710,
        ["4025711"] = self.OnSubFailed4025711,
        ["4025712"] = self.OnSubFailed4025712,
        ["4025721"] = self.OnSubFailed4025721,
        ["4025722"] = self.OnSubFailed4025722,
        ["4025723"] = self.OnSubFailed4025723,
        ["4025714"] = self.OnSubFailed4025714,
        ["4025732"] = self.OnSubFailed4025732
    }
end

function Quest40257:Start()
    print("Start")
end

function Quest40257:OnDestroy()
    print("OnDestroy")
end

function Quest40257:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest40257:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest40257:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q4025702N17456Trigger")
    this:DestroyNpcTrigger("Q4025704N17455Trigger")
    this:DestroyNpcTrigger("Q4025705N17454Trigger")
    this:DestroyNpcTrigger("Q4025706N17526Trigger")
    this:DestroyNpcTrigger("Q4025708N17454Trigger")
    this:DestroyNpcTrigger("Q4025709N17613Trigger")
    this:DestroyNpcTrigger("Q4025710N17455Trigger")
    this:DestroyNpcTrigger("Q4025711N17456Trigger")
    this:DestroyNpcTrigger("Q4025712N1002Trigger")
    this:DestroyNpcTrigger("Q4025713N17454Trigger")
    this:DestroyNpcTrigger("Q4025715N17454Trigger")
    this:DestroyNpcTrigger("Q4025721N17456Trigger")
    this:DestroyNpcTrigger("Q4025722N17454Trigger")
    this:DestroyNpcTrigger("Q4025723N17455Trigger")
    this:DestroyNpcTrigger("Q4025732N17455Trigger")
    this:ActorDestroy("Q4025701Trigger", 40257)
    this:ActorDestroy("Q4025713Trigger", 40257)
    this:ActorDestroy("Q4025729Trigger", 40257)
    this:ClearNarratorTask()
    this:SafeDestroyQuestNpc(npcs.Npc1062.alias, 20387)
    this:SafeDestroyQuestNpc(npcs.Npc17455.alias, 20387)
    this:SafeDestroyQuestNpc(npcs.Npc17456.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Ambor.alias, 1165)
    this:SafeDestroyQuestNpc(npcs.Npc17525.alias, 20387)
    this:SafeDestroyQuestNpc(npcs.Npc17456.alias, 20387)
    this:SafeDestroyQuestNpc(npcs.Npc17526.alias, 20387)
    this:SafeDestroyQuestNpc(npcs.Npc17613_1.alias, 20387)
    this:SafeDestroyQuestNpc(npcs.Npc17454.alias, 20387)
    this:SafeDestroyQuestNpc(npcs.Npc17454.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc17456.alias, 1165)
    this:SafeDestroyQuestNpc(npcs.Npc17454.alias, 1165)
    this:SafeDestroyQuestNpc(npcs.Npc17455.alias, 1165)
    this:SafeDestroyQuestNpc(npcs.Npc17455.alias, 3)
    this:CancelStoryByQuest(134025700)
    this:CancelStoryByQuest(134025706)
    this:CancelStoryByQuest(134025701)
    this:CancelStoryByQuest(134025705)
    this:CancelStoryByQuest(134025702)
    this:RecycleAllRes()
end

function Quest40257:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q4025701Trigger", 40257)
    this:ActorDestroy("Q4025713Trigger", 40257)
    this:ActorDestroy("Q4025729Trigger", 40257)
end

function Quest40257:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 402575101 then
        this:ActionSafeCall(function(arg1)
            this:SetQuestVarByMainId(3, 1)
        end)
    end

    if arg1 == 402575201 then
        this:ActionSafeCall(function(arg1)
            this:ActionSafeCall(function(arg1)
                this:SetQuestVarByMainId(3, 2)
            end)
        end)
    end

    if arg1 == 4025701 then
        this:SetQuestVarByMainId(4, 1)
    end

    if arg1 == 4025702 then
        this:SetQuestVarByMainId(4, 2)
    end

    if arg1 == 4025703 then
        this:SetQuestVarByMainId(4, 3)
    end

    if arg1 == 402571201 then
        this:ActionSafeCall(function(arg1)
            this:SetQuestVarByMainId(5, 1)
        end)
    end

    if arg1 == 402571401 then
        this:ActionSafeCall(function(arg1)
            this:SetQuestVarByMainId(5, 2)
        end)
    end

    if arg1 == 402571501 then
        this:ActionSafeCall(function(arg1)
            this:SetQuestVarByMainId(5, 3)
        end)
    end

    if arg1 == 402571601 then
        this:ActionSafeCall(function(arg1)
            this:SetQuestVarByMainId(5, 4)
        end)
    end

    if arg1 == 402575701 then
        this:ActionSafeCall(function(arg1)
            this:SetQuestVarByMainId(5, 5)
        end)
    end

    if arg1 == 402570201 then
        this:SetQuestVarByMainId(6, 1)
    end

    if arg1 == 402570301 then
        this:SetQuestVarByMainId(7, 1)
    end

    if arg1 == 402570701 then
        this:SetQuestVarByMainId(8, 1)
    end

    if arg1 == 402570901 then
        this:SetQuestVarByMainId(9, 1)
    end

    if arg1 == 402571101 then
        this:SetQuestVarByMainId(10, 1)
    end
end

function Quest40257:ActorDestroy(arg1, arg2)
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

function Quest40257:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest40257:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest40257:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest40257:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest40257:OnSubStart4025701(arg1)
    print("OnSubStart4025701")
    actorMgr:CreateActorWithPos("Q4025701Trigger", "Actor/Gadget/Q4025701Trigger", 70900002, 0, points.Q4025701Trigger.pos, points.Q4025701Trigger.rot, true, false, 3, nil, 0, 40257)
end

function Quest40257:OnSubFinish4025701(arg1)
    print("OnSubFinish4025701")
end

function Quest40257:OnSubStart4025702(arg1)
    print("OnSubStart4025702")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc17456.id, 0, 4025702, 20, true)
end

function Quest40257:OnSubFinish4025702(arg1)
    print("OnSubFinish4025702")
    this:NpcDestroyImmediately(3, npcs.Npc17456.alias)
    this:ClearNarratorTask()
end

function Quest40257:OnSubStart4025704(arg1)
    print("OnSubStart4025704")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17455.id, 0, 4025704, 40, true)
end

function Quest40257:OnSubFinish4025704(arg1)
    print("OnSubFinish4025704")
    this:NpcDestroyImmediately(20387, npcs.Npc17455.alias)
end

function Quest40257:OnSubFailed4025704(arg1)
    print("OnSubFailed4025704")
    this:RecycleAllRes()
end

function Quest40257:OnSubStart4025705(arg1)
    print("OnSubStart4025705")
    this:CreateQuestNpc(arg1, npcs.Npc1062.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17525.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc17454.id, 0, 10, 4025705)
end

function Quest40257:OnSubFinish4025705(arg1)
    print("OnSubFinish4025705")
    this:NpcDestroyImmediately(20387, npcs.Npc1062.alias)
    this:NpcDestroyImmediately(20387, npcs.Npc17525.alias)
    this:NpcDestroyImmediately(20387, npcs.Npc17454.alias)
end

function Quest40257:OnSubStart4025706(arg1)
    print("OnSubStart4025706")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025706, 0, 5, 0.5, npcs.Npc17526.id)
    this:CreateQuestNpc(arg1, npcs.Npc17525.id, 0, false, 0)
end

function Quest40257:OnSubFinish4025706(arg1)
    print("OnSubFinish4025706")
    this:NpcDestroyImmediately(20387, npcs.Npc17526.alias)
end

function Quest40257:OnSubStart4025707(arg1)
    print("OnSubStart4025707")
    this:DeployStoryByQuest(134025700)
end

function Quest40257:OnSubFinish4025707(arg1)
    print("OnSubFinish4025707")
end

function Quest40257:OnSubFailed4025707(arg1)
    print("OnSubFailed4025707")
    this:RecycleAllRes()
    this:CancelStoryByQuest(134025700)
end

function Quest40257:OnSubStart4025708(arg1)
    print("OnSubStart4025708")
    this:NpcCreateWithNpcTrigger(npcs.Npc17454.id, 0, 5, 4025708)
end

function Quest40257:OnSubFinish4025708(arg1)
    print("OnSubFinish4025708")
    this:NpcDestroyImmediately(20387, npcs.Npc17454.alias)
    this:NpcDestroyImmediately(20387, npcs.Npc1062.alias)
    this:CancelStoryByQuest(134025700)
    this:TransmitPlayerByData(arg1, 10, datas.TransmitDataToKnight, nil, nil, nil)
end

function Quest40257:OnSubFailed4025708(arg1)
    print("OnSubFailed4025708")
    this:RecycleAllRes()
end

function Quest40257:OnSubStart4025709(arg1)
    print("OnSubStart4025709")
    this:NpcCreateWithNpcTrigger(npcs.Npc17613_1.id, 0, 6, 4025709)
end

function Quest40257:OnSubFinish4025709(arg1)
    print("OnSubFinish4025709")
    this:NpcDestroyImmediately(20387, npcs.Npc17613_1.alias)
    this:QuestNarratorTask(datas.NarratorWithId_4025703, nil)
end

function Quest40257:OnSubFailed4025709(arg1)
    print("OnSubFailed4025709")
    this:RecycleAllRes()
end

function Quest40257:OnSubStart4025710(arg1)
    print("OnSubStart4025710")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025710, 0, 5, 0.5, npcs.Npc17455.id)
    this:CreateQuestNpc(arg1, npcs.Npc17613_1.id, 0, false, 0)
end

function Quest40257:OnSubFinish4025710(arg1)
    print("OnSubFinish4025710")
    this:NpcDestroyImmediately(20387, npcs.Npc17455.alias)
    this:ClearNarratorTask()
end

function Quest40257:OnSubFailed4025710(arg1)
    print("OnSubFailed4025710")
    this:RecycleAllRes()
    this:ClearNarratorTask()
end

function Quest40257:OnSubStart4025711(arg1)
    print("OnSubStart4025711")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025711, 0, 30, 0.5, npcs.Npc17456.id)
end

function Quest40257:OnSubFinish4025711(arg1)
    print("OnSubFinish4025711")
    this:NpcDestroyImmediately(20387, npcs.Npc17456.alias)
    this:NpcDestroyImmediately(20387, npcs.Npc17613_1.alias)
    this:NpcDestroyImmediately(20387, npcs.Npc17525.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2295, dungeonId = 1378, questId = 4025711, questPointCfgId = 3}, datas.__EmbedClientConfig_12, nil, nil)
end

function Quest40257:OnSubFailed4025711(arg1)
    print("OnSubFailed4025711")
    this:RecycleAllRes()
end

function Quest40257:OnSubStart4025712(arg1)
    print("OnSubStart4025712")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025712, 0, 30, 0.5, npcs.Ambor.id)
end

function Quest40257:OnSubFinish4025712(arg1)
    print("OnSubFinish4025712")
    this:NpcDestroyImmediately(1165, npcs.Ambor.alias)
end

function Quest40257:OnSubFailed4025712(arg1)
    print("OnSubFailed4025712")
    this:RecycleAllRes()
end

function Quest40257:OnSubStart4025721(arg1)
    print("OnSubStart4025721")
    this:NpcCreateWithNpcTrigger(npcs.Npc17456.id, 0, 5, 4025721)
    this:DeployStoryByQuest(134025701)
end

function Quest40257:OnSubFinish4025721(arg1)
    print("OnSubFinish4025721")
    this:NpcDestroyImmediately(1165, npcs.Npc17456.alias)
    this:CancelStoryByQuest(134025701)
end

function Quest40257:OnSubFailed4025721(arg1)
    print("OnSubFailed4025721")
    this:RecycleAllRes()
    this:CancelStoryByQuest(134025701)
end

function Quest40257:OnSubStart4025722(arg1)
    print("OnSubStart4025722")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025722, 0, 40, 0.5, npcs.Npc17454.id)
end

function Quest40257:OnSubFinish4025722(arg1)
    print("OnSubFinish4025722")
    this:NpcDestroyImmediately(1165, npcs.Npc17454.alias)
end

function Quest40257:OnSubFailed4025722(arg1)
    print("OnSubFailed4025722")
    this:RecycleAllRes()
end

function Quest40257:OnSubStart4025723(arg1)
    print("OnSubStart4025723")
    this:NpcCreateWithNpcTrigger(npcs.Npc17455.id, 0, 50, 4025723)
end

function Quest40257:OnSubFinish4025723(arg1)
    print("OnSubFinish4025723")
    this:NpcDestroyImmediately(1165, npcs.Npc17455.alias)
    this:TransmitPlayerByData(arg1, 8, datas.TransmitData8, nil, nil, nil)
end

function Quest40257:OnSubFailed4025723(arg1)
    print("OnSubFailed4025723")
    this:RecycleAllRes()
end

function Quest40257:OnSubStart4025713(arg1)
    print("OnSubStart4025713")
    actorMgr:CreateActorWithPos("Q4025713Trigger", "Actor/Gadget/Q4025713Trigger", 70900002, 0, points.Q4025713Trigger.pos, points.Q4025713Trigger.rot, true, false, 3, nil, 0, 40257)
    this:NpcCreateWithNpcTrigger(npcs.Npc17454.id, 0, 40, 4025713)
    this:DeployStoryByQuest(134025702)
end

function Quest40257:OnSubFinish4025713(arg1)
    print("OnSubFinish4025713")
    this:NpcDestroyImmediately(3, npcs.Npc17454.alias)
    this:TransmitPlayerByData(arg1, 7, datas.transmitpoint7, nil, nil, nil)
    this:CancelStoryByQuest(134025702)
end

function Quest40257:OnSubStart4025729(arg1)
    print("OnSubStart4025729")
    actorMgr:CreateActorWithPos("Q4025729Trigger", "Actor/Gadget/Q4025729Trigger", 70900002, 0, points.Q4025729Trigger.pos, points.Q4025729Trigger.rot, true, false, 3, nil, 0, 40257)
end

function Quest40257:OnSubFinish4025729(arg1)
    print("OnSubFinish4025729")
end

function Quest40257:OnSubStart4025714(arg1)
    print("OnSubStart4025714")
    this:QuestNarratorTask(datas.NarratorWithId_4025704, nil)
    this:DeployStoryByQuest(134025706)
end

function Quest40257:OnSubFinish4025714(arg1)
    print("OnSubFinish4025714")
    globalActor:ChangeDay24Time(20, false)
    this:CancelStoryByQuest(134025706)
end

function Quest40257:OnSubFailed4025714(arg1)
    print("OnSubFailed4025714")
    this:RecycleAllRes()
end

function Quest40257:OnSubStart4025715(arg1)
    print("OnSubStart4025715")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025715, 0, 55, 0.5, npcs.Npc17454.id)
end

function Quest40257:OnSubFinish4025715(arg1)
    print("OnSubFinish4025715")
    this:NpcDestroyImmediately(3, npcs.Npc17454.alias)
    this:TransmitPlayerByData(arg1, 11, datas.TransmitData11, nil, nil, nil)
end

function Quest40257:OnSubStart4025732(arg1)
    print("OnSubStart4025732")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17455.id, 0, 4025732, 30, true)
end

function Quest40257:OnSubFinish4025732(arg1)
    print("OnSubFinish4025732")
    this:NpcDestroyImmediately(3, npcs.Npc17455.alias)
end

function Quest40257:OnSubFailed4025732(arg1)
    print("OnSubFailed4025732")
    this:RecycleAllRes()
end

function Quest40257:OnSubStart4025716(arg1)
    print("OnSubStart4025716")
end

function Quest40257:OnSubFinish4025716(arg1)
    print("OnSubFinish4025716")
end

function Quest40257:OnSubStart4025717(arg1)
    print("OnSubStart4025717")
end

function Quest40257:OnSubFinish4025717(arg1)
    print("OnSubFinish4025717")
end

function Quest40257:OnSubStart4025718(arg1)
    print("OnSubStart4025718")
end

function Quest40257:OnSubFinish4025718(arg1)
    print("OnSubFinish4025718")
end

function Quest40257:OnSubStart4025719(arg1)
    print("OnSubStart4025719")
    this:DeployStoryByQuest(134025706)
end

function Quest40257:OnSubFinish4025719(arg1)
    print("OnSubFinish4025719")
end

function Quest40257:OnSubStart4025720(arg1)
    print("OnSubStart4025720")
end

function Quest40257:OnSubFinish4025720(arg1)
    print("OnSubFinish4025720")
end

function Quest40257:OnSubStart4025725(arg1)
    print("OnSubStart4025725")
end

function Quest40257:OnSubFinish4025725(arg1)
    print("OnSubFinish4025725")
end

function Quest40257:OnSubStart4025724(arg1)
    print("OnSubStart4025724")
end

function Quest40257:OnSubFinish4025724(arg1)
    print("OnSubFinish4025724")
end

function Quest40257:OnSubStart4025726(arg1)
    print("OnSubStart4025726")
end

function Quest40257:OnSubFinish4025726(arg1)
    print("OnSubFinish4025726")
end

function Quest40257:OnSubStart4025728(arg1)
    print("OnSubStart4025728")
end

function Quest40257:OnSubFinish4025728(arg1)
    print("OnSubFinish4025728")
end

function Quest40257:OnSubStart4025727(arg1)
    print("OnSubStart4025727")
    this:DeployStoryByQuest(134025705)
end

function Quest40257:OnSubFinish4025727(arg1)
    print("OnSubFinish4025727")
    this:CancelStoryByQuest(134025705)
end

function Quest40257:OnSubStart4025703(arg1)
    print("OnSubStart4025703")
end

function Quest40257:OnSubFinish4025703(arg1)
    print("OnSubFinish4025703")
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2256, dungeonId = 1353, questId = 4025703, questPointCfgId = 2}, datas.__EmbedClientConfig_19, nil, nil)
end

function Quest40257:OnSubStart4025731(arg1)
    print("OnSubStart4025731")
end

function Quest40257:OnSubFinish4025731(arg1)
    print("OnSubFinish4025731")
    this:QuestNarratorTask(datas.NarratorWithId_4025701, nil)
    actorUtils.FinishQuestWithParam({false}, {4025701})
    this:ActorDestroy("Q4025701Trigger", 40257)
end

function Quest40257:OnSubStart4025730(arg1)
    print("OnSubStart4025730")
    this:DeployStoryByQuest(134025702)
end

function Quest40257:OnSubFinish4025730(arg1)
    print("OnSubFinish4025730")
    this:CancelStoryByQuest(134025702)
end

return Quest40257
