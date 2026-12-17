require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7034 = class("Quest7034", QuestActorProxy)
Quest7034.defaultAlias = "Quest7034"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7034:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7034:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["703401"] = self.OnSubStart703401,
        ["703402"] = self.OnSubStart703402,
        ["703424"] = self.OnSubStart703424,
        ["703404"] = self.OnSubStart703404,
        ["703405"] = self.OnSubStart703405,
        ["703406"] = self.OnSubStart703406,
        ["703407"] = self.OnSubStart703407,
        ["703408"] = self.OnSubStart703408,
        ["703409"] = self.OnSubStart703409,
        ["703421"] = self.OnSubStart703421,
        ["703410"] = self.OnSubStart703410,
        ["703426"] = self.OnSubStart703426,
        ["703411"] = self.OnSubStart703411,
        ["703422"] = self.OnSubStart703422,
        ["703414"] = self.OnSubStart703414,
        ["703415"] = self.OnSubStart703415,
        ["703423"] = self.OnSubStart703423,
        ["703417"] = self.OnSubStart703417,
        ["703420"] = self.OnSubStart703420,
        ["703418"] = self.OnSubStart703418,
        ["703413"] = self.OnSubStart703413,
        ["703403"] = self.OnSubStart703403,
        ["703412"] = self.OnSubStart703412,
        ["703416"] = self.OnSubStart703416,
        ["703419"] = self.OnSubStart703419,
        ["703425"] = self.OnSubStart703425
    }
end

function Quest7034:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["703401"] = self.OnSubFinish703401,
        ["703402"] = self.OnSubFinish703402,
        ["703424"] = self.OnSubFinish703424,
        ["703404"] = self.OnSubFinish703404,
        ["703405"] = self.OnSubFinish703405,
        ["703406"] = self.OnSubFinish703406,
        ["703407"] = self.OnSubFinish703407,
        ["703408"] = self.OnSubFinish703408,
        ["703409"] = self.OnSubFinish703409,
        ["703421"] = self.OnSubFinish703421,
        ["703410"] = self.OnSubFinish703410,
        ["703426"] = self.OnSubFinish703426,
        ["703411"] = self.OnSubFinish703411,
        ["703422"] = self.OnSubFinish703422,
        ["703414"] = self.OnSubFinish703414,
        ["703415"] = self.OnSubFinish703415,
        ["703423"] = self.OnSubFinish703423,
        ["703417"] = self.OnSubFinish703417,
        ["703420"] = self.OnSubFinish703420,
        ["703418"] = self.OnSubFinish703418,
        ["703413"] = self.OnSubFinish703413,
        ["703403"] = self.OnSubFinish703403,
        ["703412"] = self.OnSubFinish703412,
        ["703416"] = self.OnSubFinish703416,
        ["703419"] = self.OnSubFinish703419,
        ["703425"] = self.OnSubFinish703425
    }
end

function Quest7034:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["703404"] = self.OnSubFailed703404,
        ["703410"] = self.OnSubFailed703410,
        ["703411"] = self.OnSubFailed703411,
        ["703414"] = self.OnSubFailed703414,
        ["703415"] = self.OnSubFailed703415,
        ["703417"] = self.OnSubFailed703417,
        ["703420"] = self.OnSubFailed703420,
        ["703418"] = self.OnSubFailed703418
    }
end

function Quest7034:Start()
    print("Start")
end

function Quest7034:OnDestroy()
    print("OnDestroy")
end

function Quest7034:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7034:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7034:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7034:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q703403Trigger", 7034)
    this:ActorDestroy("Q703407Trigger", 7034)
    this:ActorDestroy("Q703414Trigger_1", 7034)
    this:ActorDestroy("Q703415Trigger_1", 7034)
    this:ActorDestroy("Q703417Trigger_1", 7034)
    this:ActorDestroy("Q703420Trigger", 7034)
    this:ActorDestroy("Q703426Trigger", 7034)
    this:ActorDestroy("Q703426Trigger_1", 7034)
    this:BanCrowdNpc(3712, 9, {90068}, false, true)
    local v = this
    local v2 = v
    local banCrowdNpc = v.BanCrowdNpc
    local n = 1157
    local n2 = 1
    local tbl = {}
    local n3 = 10004
    local n4 = 10016
    tbl[1] = 10003
    tbl[2] = n3
    tbl[3] = n4
    banCrowdNpc(v2, n, n2, tbl, false, true)
    local v3 = this
    local v4 = v3
    local func = v3.BanCrowdNpc
    local n5 = 1162
    local n6 = 1
    local tbl2 = {}
    local n7 = 10002
    tbl2[1] = 10001
    tbl2[2] = n7
    func(v4, n5, n6, tbl2, false, true)
end

function Quest7034:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 70341701 then
        this:TransmitPlayerWithQuestIdByData(703417, 1, datas.TransmitData_SnowTransmit, nil, nil, nil)
    elseif arg1 == 70341501 then
        this:PlayerEnterDungeonByData({entrySceneId = 20395, pointId = 1, dungeonId = 1371, questId = 703415, questPointCfgId = 1}, datas.__EmbedClientConfig_2, nil, nil)
        actorUtils.FinishQuestWithParam({false}, {703415})
    elseif arg1 == 70341101 then
        this:PlayerEnterDungeonByData({entrySceneId = 1162, pointId = 10, dungeonId = 1362, questId = 703411, questPointCfgId = 1}, datas.__EmbedClientConfig_3, nil, nil)
        actorUtils.FinishQuestWithParam({false}, {703411})
    elseif arg1 == 70341001 then
        this:TransmitPlayerWithQuestIdByData(703410, 1, datas.TransmitData_SnowTransmit, nil, nil, nil)
        actorUtils.FinishQuestWithParam({false}, {703410})
    end
end

function Quest7034:ActorDestroy(arg1, arg2)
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

function Quest7034:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7034:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7034:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7034:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest7034:OnSubStart703401(arg1)
    print("OnSubStart703401")
    this:CreateQuestNpc(arg1, npcs.Npc17387.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc10200.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
end

function Quest7034:OnSubFinish703401(arg1)
    print("OnSubFinish703401")
    this:NpcDestroyImmediately(1158, npcs.Npc17387.alias)
end

function Quest7034:OnSubStart703402(arg1)
    print("OnSubStart703402")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17388.id, 0, 703402, 15, true)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:BanCrowdNpc(3712, 9, {90068}, true, true)
end

function Quest7034:OnSubFinish703402(arg1)
    print("OnSubFinish703402")
    this:NpcDestroyImmediately(3, npcs.Npc17388.alias)
    this:BanCrowdNpc(3712, 9, {90068}, false, true)
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2306, dungeonId = 1363, questId = 703402, questPointCfgId = 1}, datas.__EmbedClientConfig_7, nil, nil)
end

function Quest7034:OnSubStart703424(arg1)
    print("OnSubStart703424")
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
end

function Quest7034:OnSubFinish703424(arg1)
    print("OnSubFinish703424")
end

function Quest7034:OnSubStart703404(arg1)
    print("OnSubStart703404")
    this:CreateQuestNpc(arg1, npcs.Npc1333.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1333.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1018.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1018.alias, 7034):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1037.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1037.alias, 7034):DoFreeStyle(1240, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1067.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1067.alias, 7034):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1081.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1081.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1083.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1083.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1095.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1095.alias, 7034):DoFreeStyle(1240, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1322.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1345.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc16669.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17844_1.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17844_1.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc5120.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc5120.alias, 7034):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1312.id, 0, false, 0)
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc1313.id, 0, 703404, 15, true)
    this:GetQuestNpcActor(npcs.Npc1313.alias, 7034):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
end

function Quest7034:OnSubFinish703404(arg1)
    print("OnSubFinish703404")
    this:NpcDestroyImmediately(20396, npcs.Npc1333.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc1018.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc1037.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc1067.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc1081.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc1083.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc1095.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc1322.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc1345.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc16669.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc17844_1.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc5120.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc1312.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc1313.alias)
    this:TransmitPlayerWithQuestIdByData(703404, 1, datas.TransmitData_SLTCD, nil, nil, nil)
end

function Quest7034:OnSubFailed703404(arg1)
    print("OnSubFailed703404")
    this:RecycleAllRes()
end

function Quest7034:OnSubStart703405(arg1)
    print("OnSubStart703405")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc1339.id, 0, 703405, 15, true)
    this:GetQuestNpcActor(npcs.Npc1339.alias, 7034):DoFreeStyle(8010, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 7034):DoFreeStyle(1407, true, nil, true, true, false, true)
    local v = this
    local v2 = v
    local banCrowdNpc = v.BanCrowdNpc
    local n = 1162
    local n2 = 1
    local tbl = {}
    local n3 = 10002
    tbl[1] = 10001
    tbl[2] = n3
    banCrowdNpc(v2, n, n2, tbl, true, true)
end

function Quest7034:OnSubFinish703405(arg1)
    print("OnSubFinish703405")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    local v = this
    local v2 = v
    local banCrowdNpc = v.BanCrowdNpc
    local n = 1162
    local n2 = 1
    local tbl = {}
    local n3 = 10002
    tbl[1] = 10001
    tbl[2] = n3
    banCrowdNpc(v2, n, n2, tbl, false, true)
    this:TransmitPlayerWithQuestIdByData(703405, 1, datas.TransmitData_SLTCD, nil, nil, nil)
end

function Quest7034:OnSubStart703406(arg1)
    print("OnSubStart703406")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17389.id, 0, 703406, 15, true)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
end

function Quest7034:OnSubFinish703406(arg1)
    print("OnSubFinish703406")
    this:NpcDestroyImmediately(3, npcs.Npc17389.alias)
    this:NpcDestroyImmediately(3, npcs.Npc10200.alias)
    this:TransmitPlayerWithQuestIdByData(703406, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7034:OnSubStart703407(arg1)
    print("OnSubStart703407")
    this:NpcCreateWithNpcTrigger(npcs.Npc1335.id, 0, 10, 703407)
    this:GetQuestNpcActor(npcs.Npc1335.alias, 7034):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1331.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1331.alias, 7034):DoFreeStyle(1220, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc3497.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3462.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3501.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3508.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q703407Trigger", "Actor/Gadget/Q703407Trigger", 70900002, 0, points._Q703407TriggerPoint_.pos, points._Q703407TriggerPoint_.rot, true, false, 3, nil, 0, 7034)
end

function Quest7034:OnSubFinish703407(arg1)
    print("OnSubFinish703407")
    this:NpcDestroyImmediately(3, npcs.Npc1335.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1331.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3497.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3462.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3501.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3508.alias)
    this:TransmitPlayerWithQuestIdByData(703407, 1, datas.TransmitData_01black, nil, nil, nil)
    this:ClearNarratorTask()
end

function Quest7034:OnSubStart703408(arg1)
    print("OnSubStart703408")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17390.id, 0, 703408, 15, true)
    local v = this
    local v2 = v
    local banCrowdNpc = v.BanCrowdNpc
    local n = 1157
    local n2 = 1
    local tbl = {}
    local n3 = 10004
    local n4 = 10016
    tbl[1] = 10003
    tbl[2] = n3
    tbl[3] = n4
    banCrowdNpc(v2, n, n2, tbl, true, true)
end

function Quest7034:OnSubFinish703408(arg1)
    print("OnSubFinish703408")
    this:NpcDestroyImmediately(1157, npcs.Npc17390.alias)
    local v = this
    local v2 = v
    local banCrowdNpc = v.BanCrowdNpc
    local n = 1157
    local n2 = 1
    local tbl = {}
    local n3 = 10004
    local n4 = 10016
    tbl[1] = 10003
    tbl[2] = n3
    tbl[3] = n4
    banCrowdNpc(v2, n, n2, tbl, false, true)
    this:TransmitPlayerWithQuestIdByData(703408, 1, datas.TransmitData_SLTCD, nil, nil, nil)
end

function Quest7034:OnSubStart703409(arg1)
    print("OnSubStart703409")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17390.id, 0, 703409, 15, true)
end

function Quest7034:OnSubFinish703409(arg1)
    print("OnSubFinish703409")
    this:NpcDestroyImmediately(1162, npcs.Npc17390.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 1162, pointId = 8, dungeonId = 1362, questId = 703409, questPointCfgId = 1}, datas.__EmbedClientConfig_35, nil, nil)
end

function Quest7034:OnSubStart703421(arg1)
    print("OnSubStart703421")
end

function Quest7034:OnSubFinish703421(arg1)
    print("OnSubFinish703421")
end

function Quest7034:OnSubStart703410(arg1)
    print("OnSubStart703410")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1.5, npcs.Npc17391.id, 0, 703410, 15, true)
end

function Quest7034:OnSubFinish703410(arg1)
    print("OnSubFinish703410")
    this:NpcDestroyImmediately(20395, npcs.Npc17391.alias)
end

function Quest7034:OnSubFailed703410(arg1)
    print("OnSubFailed703410")
    this:RecycleAllRes()
end

function Quest7034:OnSubStart703426(arg1)
    print("OnSubStart703426")
    actorMgr:CreateActorWithPos("Q703426Trigger", "Actor/Gadget/Q703426Trigger", 70900002, 0, points._Q703426TriggerPoint_.pos, points._Q703426TriggerPoint_.rot, true, false, 1162, nil, 0, 7034)
    this:AfterInterCall(function(arg1)
        actorMgr:CreateActorWithPos("Q703426Trigger_1", "Actor/Gadget/Q703426Trigger_1", 70900002, 0, points._Q703426Trigger_1Point_.pos, points._Q703426Trigger_1Point_.rot, true, false, 20395, nil, 0, 7034)
    end)
end

function Quest7034:OnSubFinish703426(arg1)
    print("OnSubFinish703426")
end

function Quest7034:OnSubStart703411(arg1)
    print("OnSubStart703411")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703411, 0, 8, 1.5, npcs.Npc17387.id)
    local v = this
    local v2 = v
    local banCrowdNpc = v.BanCrowdNpc
    local n = 1162
    local n2 = 1
    local tbl = {}
    local n3 = 10002
    tbl[1] = 10001
    tbl[2] = n3
    banCrowdNpc(v2, n, n2, tbl, true, true)
    this:DeployStoryByQuest(110703402)
    globalActor:DisablePaimonInProfilePage(1162)
end

function Quest7034:OnSubFinish703411(arg1)
    print("OnSubFinish703411")
    this:NpcDestroyImmediately(1162, npcs.Npc17387.alias)
    local v = this
    local v2 = v
    local banCrowdNpc = v.BanCrowdNpc
    local n = 1162
    local n2 = 1
    local tbl = {}
    local n3 = 10002
    tbl[1] = 10001
    tbl[2] = n3
    banCrowdNpc(v2, n, n2, tbl, false, true)
    this:CancelStoryByQuest(110703402)
    globalActor:ResumePaimonInProfilePage(1162)
end

function Quest7034:OnSubFailed703411(arg1)
    print("OnSubFailed703411")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110703402)
    globalActor:ResumePaimonInProfilePage(1162)
end

function Quest7034:OnSubStart703422(arg1)
    print("OnSubStart703422")
    this:AfterInterCall(nil)
end

function Quest7034:OnSubFinish703422(arg1)
    print("OnSubFinish703422")
end

function Quest7034:OnSubStart703414(arg1)
    print("OnSubStart703414")
    actorMgr:CreateActorWithPos("Q703414Trigger_1", "Actor/Gadget/Q703414Trigger_1", 70900002, 0, points._Q703414Trigger_1Point_.pos, points._Q703414Trigger_1Point_.rot, true, false, 20395, nil, 0, 7034)
    this:DeployStoryByQuest(110703403)
end

function Quest7034:OnSubFinish703414(arg1)
    print("OnSubFinish703414")
end

function Quest7034:OnSubFailed703414(arg1)
    print("OnSubFailed703414")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110703403)
end

function Quest7034:OnSubStart703415(arg1)
    print("OnSubStart703415")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703415, 0, 20, 1.5, npcs.Npc17393.id)
end

function Quest7034:OnSubFinish703415(arg1)
    print("OnSubFinish703415")
    this:NpcDestroyImmediately(20395, npcs.Npc17393.alias)
    this:CancelStoryByQuest(110703403)
end

function Quest7034:OnSubFailed703415(arg1)
    print("OnSubFailed703415")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110703403)
end

function Quest7034:OnSubStart703423(arg1)
    print("OnSubStart703423")
    this:AfterInterCall(function(arg1)
        actorMgr:CreateActorWithPos("Q703415Trigger_1", "Actor/Gadget/Q703415Trigger_1", 70900002, 0, points._Q703415Trigger_1Point_.pos, points._Q703415Trigger_1Point_.rot, true, false, 20395, nil, 0, 7034)
    end)
end

function Quest7034:OnSubFinish703423(arg1)
    print("OnSubFinish703423")
end

function Quest7034:OnSubStart703417(arg1)
    print("OnSubStart703417")
    this:NpcCreateWithNpcTrigger(npcs.Npc17394.id, 0, 10, 703417)
    this:DeployStoryByQuest(110703401)
    actorMgr:CreateActorWithPos("Q703417Trigger_1", "Actor/Gadget/Q703417Trigger_1", 70900002, 0, points._Q703417Trigger_1Point_.pos, points._Q703417Trigger_1Point_.rot, true, false, 20404, nil, 0, 7034)
end

function Quest7034:OnSubFinish703417(arg1)
    print("OnSubFinish703417")
    this:NpcDestroyImmediately(20404, npcs.Npc17394.alias)
    this:CancelStoryByQuest(110703401)
end

function Quest7034:OnSubFailed703417(arg1)
    print("OnSubFailed703417")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110703401)
    this:NpcResetForceAvatarWalk(nil)
end

function Quest7034:OnSubStart703420(arg1)
    print("OnSubStart703420")
    actorMgr:CreateActorWithPos("Q703420Trigger", "Actor/Gadget/Q703420Trigger", 70900002, 0, points._Q703420TriggerPoint_.pos, points._Q703420TriggerPoint_.rot, true, false, 20404, nil, 0, 7034)
    this:DeployStoryByQuest(110703400)
end

function Quest7034:OnSubFinish703420(arg1)
    print("OnSubFinish703420")
end

function Quest7034:OnSubFailed703420(arg1)
    print("OnSubFailed703420")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110703400)
end

function Quest7034:OnSubStart703418(arg1)
    print("OnSubStart703418")
    this:NpcCreateWithNpcTrigger(npcs.Npc17394.id, 0, 50, 703418)
end

function Quest7034:OnSubFinish703418(arg1)
    print("OnSubFinish703418")
    this:NpcDestroyImmediately(20404, npcs.Npc17394.alias)
    this:CancelStoryByQuest(110703400)
end

function Quest7034:OnSubFailed703418(arg1)
    print("OnSubFailed703418")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110703400)
end

function Quest7034:OnSubStart703413(arg1)
    print("OnSubStart703413")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703413, 0, 15, 1.5, npcs.Npc1341.id)
end

function Quest7034:OnSubFinish703413(arg1)
    print("OnSubFinish703413")
    this:NpcDestroyImmediately(1162, npcs.Npc1341.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 1162, pointId = 10, dungeonId = 1362, questId = 703413, questPointCfgId = 1}, datas.__EmbedClientConfig_46, nil, nil)
end

function Quest7034:OnSubStart703403(arg1)
    print("OnSubStart703403")
    actorMgr:CreateActorWithPos("Q703403Trigger", "Actor/Gadget/Q703403Trigger", 70900002, 0, points._Q703403TriggerPoint_.pos, points._Q703403TriggerPoint_.rot, true, false, 3, nil, 0, 7034)
end

function Quest7034:OnSubFinish703403(arg1)
    print("OnSubFinish703403")
    this:PlayerEnterDungeonByData({}, datas.__EmbedClientConfig_48, nil, nil)
end

function Quest7034:OnSubStart703412(arg1)
    print("OnSubStart703412")
end

function Quest7034:OnSubFinish703412(arg1)
    print("OnSubFinish703412")
end

function Quest7034:OnSubStart703416(arg1)
    print("OnSubStart703416")
end

function Quest7034:OnSubFinish703416(arg1)
    print("OnSubFinish703416")
end

function Quest7034:OnSubStart703419(arg1)
    print("OnSubStart703419")
end

function Quest7034:OnSubFinish703419(arg1)
    print("OnSubFinish703419")
    this:TransmitPlayerWithQuestIdByData(703419, 1, datas.TransmitData_01black, nil, nil, nil)
end

function Quest7034:OnSubStart703425(arg1)
    print("OnSubStart703425")
end

function Quest7034:OnSubFinish703425(arg1)
    print("OnSubFinish703425")
end

return Quest7034
