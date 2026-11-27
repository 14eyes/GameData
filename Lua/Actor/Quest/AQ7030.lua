require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7030 = class("Quest7030", QuestActorProxy)
Quest7030.defaultAlias = "Quest7030"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7030:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7030:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["703001"] = self.OnSubStart703001,
        ["703016"] = self.OnSubStart703016,
        ["703002"] = self.OnSubStart703002,
        ["703003"] = self.OnSubStart703003,
        ["703017"] = self.OnSubStart703017,
        ["703011"] = self.OnSubStart703011,
        ["703014"] = self.OnSubStart703014,
        ["703004"] = self.OnSubStart703004,
        ["703015"] = self.OnSubStart703015,
        ["703006"] = self.OnSubStart703006,
        ["703005"] = self.OnSubStart703005,
        ["703007"] = self.OnSubStart703007,
        ["703008"] = self.OnSubStart703008,
        ["703010"] = self.OnSubStart703010,
        ["703012"] = self.OnSubStart703012,
        ["703009"] = self.OnSubStart703009,
        ["703013"] = self.OnSubStart703013
    }
end

function Quest7030:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["703001"] = self.OnSubFinish703001,
        ["703016"] = self.OnSubFinish703016,
        ["703002"] = self.OnSubFinish703002,
        ["703003"] = self.OnSubFinish703003,
        ["703017"] = self.OnSubFinish703017,
        ["703011"] = self.OnSubFinish703011,
        ["703014"] = self.OnSubFinish703014,
        ["703004"] = self.OnSubFinish703004,
        ["703015"] = self.OnSubFinish703015,
        ["703006"] = self.OnSubFinish703006,
        ["703005"] = self.OnSubFinish703005,
        ["703007"] = self.OnSubFinish703007,
        ["703008"] = self.OnSubFinish703008,
        ["703010"] = self.OnSubFinish703010,
        ["703012"] = self.OnSubFinish703012,
        ["703009"] = self.OnSubFinish703009,
        ["703013"] = self.OnSubFinish703013
    }
end

function Quest7030:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest7030:Start()
    print("Start")
end

function Quest7030:OnDestroy()
    print("OnDestroy")
end

function Quest7030:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7030:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7030:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7030:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q703005Trigger", 7030)
    this:ActorDestroy("Q703007Trigger", 7030)
    this:ActorDestroy("Q703012Trigger", 7030)
    this:BanCrowdNpc(3712, 9, nil, false, true)
    this:BanCrowdNpc(3712, 30, nil, false, true)
    this:BanCrowdNpc(3712, 29, nil, false, true)
end

function Quest7030:ActorDestroy(arg1, arg2)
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

function Quest7030:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7030:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7030:CallDelayNpcCreateWithNpcTriggerAndBlack(arg1, arg2, arg3, arg4, arg5)
    this:CallDelayByQuest("Q" .. arg1 .. "N" .. arg5 .. "CallDelay", 2, function(arg1_2)
        this:CreateQuestNpcWithTriggerBlackEx("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, 0.5, arg4, 0.5, 2)
    end)
end

function Quest7030:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7030:LoadResource()
    this:QuestNarratorTask(datas.NarratorWithId_703001, nil)
    this:QuestNarratorTask(datas.NarratorWithId_703002, nil)
    this:QuestNarratorTask(datas.NarratorWithId_703006, nil)
    this:TransmitPlayerByData(quest, 1, datas.TransmitCommonBlack, nil, nil, nil)
end

function Quest7030:OnSubStart703001(arg1)
    print("OnSubStart703001")
    if this:GetQuestGlobalVar(7750201) == 6 then
        this:QuestNarratorTask(datas.NarratorWithId_703001, nil)
    else
        this:QuestNarratorTask(datas.NarratorWithId_703002, nil)
    end

    actorUtils.FinishQuestWithParam({false}, {703001})
end

function Quest7030:OnSubFinish703001(arg1)
    print("OnSubFinish703001")
end

function Quest7030:OnSubStart703016(arg1)
    print("OnSubStart703016")
end

function Quest7030:OnSubFinish703016(arg1)
    print("OnSubFinish703016")
end

function Quest7030:OnSubStart703002(arg1)
    print("OnSubStart703002")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 20, 703002)
    this:CreateQuestNpc(arg1, npcs.Npc1336_1.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1330.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc16569.id, 0, false, 0)
    this:NotifyTo(npcs.Npc3425.alias, 1, true)
    this:NotifyTo(npcs.Npc7526.alias, 1, true)
    this:NotifyTo(npcs.Npc3424.alias, 1, true)
    this:BanCrowdNpc(3712, 9, nil, true, true)
    this:BanCrowdNpc(3712, 30, nil, true, true)
    this:BanCrowdNpc(3712, 29, nil, true, true)
end

function Quest7030:OnSubFinish703002(arg1)
    print("OnSubFinish703002")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1336_1.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1330.alias)
    this:NpcDestroyImmediately(3, npcs.Npc16569.alias)
    this:LightNotifyTo(npcs.Npc3425.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7526.alias, 0, true)
    this:LightNotifyTo(npcs.Npc3424.alias, 0, true)
    if this:GetQuestGlobalVar(703001) ~= 9 then
        this:SetQuestVarByMainId(0, 1)
    end

    this:BanCrowdNpc(3712, 9, nil, false, true)
    this:BanCrowdNpc(3712, 30, nil, false, true)
    this:BanCrowdNpc(3712, 29, nil, false, true)
    this:ClearNarratorTask()
end

function Quest7030:OnSubStart703003(arg1)
    print("OnSubStart703003")
    this:SetQuestVarByMainId(0, 1)
end

function Quest7030:OnSubFinish703003(arg1)
    print("OnSubFinish703003")
end

function Quest7030:OnSubStart703017(arg1)
    print("OnSubStart703017")
end

function Quest7030:OnSubFinish703017(arg1)
    print("OnSubFinish703017")
end

function Quest7030:OnSubStart703011(arg1)
    print("OnSubStart703011")
    this:SetQuestVarByMainId(0, 1)
end

function Quest7030:OnSubFinish703011(arg1)
    print("OnSubFinish703011")
end

function Quest7030:OnSubStart703014(arg1)
    print("OnSubStart703014")
end

function Quest7030:OnSubFinish703014(arg1)
    print("OnSubFinish703014")
end

function Quest7030:OnSubStart703004(arg1)
    print("OnSubStart703004")
end

function Quest7030:OnSubFinish703004(arg1)
    print("OnSubFinish703004")
    if this:GetQuestVar(703004, 0) == 1 then
        this:QuestNarratorTask(datas.NarratorWithId_703006, nil)
        this:SetNavigationByMainId(7030, true)
        this:TransmitPlayerByData(arg1, 1, datas.TransmitCommonBlack, nil, nil, nil)
    end
end

function Quest7030:OnSubStart703015(arg1)
    print("OnSubStart703015")
    this:CreateQuestNpc(arg1, npcs.Npc17820.id, 0, false, 0)
end

function Quest7030:OnSubFinish703015(arg1)
    print("OnSubFinish703015")
    this:NpcDestroyImmediately(3, npcs.Npc17820.alias)
end

function Quest7030:OnSubStart703006(arg1)
    print("OnSubStart703006")
    this:NpcCreateWithNpcTrigger(npcs.Npc17344.id, 0, 10, 703006)
    this:BanCrowdNpc(3719, 2, datas.InstanceIDList_1, true, true)
    this:BanCrowdNpc(3719, 1, datas.InstanceIDList_2, true, true)
end

function Quest7030:OnSubFinish703006(arg1)
    print("OnSubFinish703006")
    this:BanCrowdNpc(3719, 2, datas.InstanceIDList_1, false, true)
    this:BanCrowdNpc(3719, 1, datas.InstanceIDList_2, false, true)
end

function Quest7030:OnSubStart703005(arg1)
    print("OnSubStart703005")
    this:NpcCreateWithNpcTrigger(npcs.Npc1341.id, 0, 15, 703005)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 7030):DoFreeStyle(4503, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17346.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17346.alias, 7030):DoFreeStyle(1080, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17346.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17620.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17620.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17621.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17621.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17622.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17622.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17681.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17682.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17683.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17827.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17828.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17829.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17802.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17802.alias, 7030):DoFreeStyle(1080, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17802.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17803.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17803.alias, 7030):DoFreeStyle(1080, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17803.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17804.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17804.alias, 7030):DoFreeStyle(1080, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17804.alias, 7030):DisableInteeHeadCtrl(true)
    actorMgr:CreateActorWithPos("Q703005Trigger", "Actor/Gadget/Q703005Trigger", 70900002, 0, points._Q703005TriggerPoint_.pos, points._Q703005TriggerPoint_.rot, true, false, 3, nil, 0, 7030)
end

function Quest7030:OnSubFinish703005(arg1)
    print("OnSubFinish703005")
    this:NpcDestroyImmediately(3, npcs.Npc1341.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17346.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17620.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17621.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17622.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17681.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17682.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17683.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17827.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17828.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17829.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17802.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17803.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17804.alias)
    this:ActorDestroy("Q703005Trigger", 7030)
    this:QuestNarratorTask(datas.NarratorWithId_703004, function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_703003, nil)
    end)
end

function Quest7030:OnSubStart703007(arg1)
    print("OnSubStart703007")
    actorMgr:CreateActorWithPos("Q703007Trigger", "Actor/Gadget/Q703007Trigger", 70900002, 0, points._Q703007TriggerPoint_.pos, points._Q703007TriggerPoint_.rot, true, false, 3, nil, 0, 7030)
end

function Quest7030:OnSubFinish703007(arg1)
    print("OnSubFinish703007")
    this:ActorDestroy("Q703007Trigger", 7030)
    this:ClearNarratorTask()
end

function Quest7030:OnSubStart703008(arg1)
    print("OnSubStart703008")
    this:CallDelayNpcCreateWithNpcTriggerAndBlack(703008, 0, 30, 0.5, npcs.Npc1341.id)
end

function Quest7030:OnSubFinish703008(arg1)
    print("OnSubFinish703008")
end

function Quest7030:OnSubStart703010(arg1)
    print("OnSubStart703010")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 30, 703010)
    this:GetQuestNpcActor(npcs.Npc1339.alias, 7030):DoFreeStyle(8010, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc17346.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17346.alias, 7030):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17346.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17802.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17802.alias, 7030):DoFreeStyle(1050, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17802.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17803.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17803.alias, 7030):DoFreeStyle(1060, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17803.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17804.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17804.alias, 7030):DoFreeStyle(1230, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17804.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1080.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1080.alias, 7030):DoFreeStyle(1120, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 7030):DoFreeStyle(1407, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc1333.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc16569.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc16569.alias, 7030):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc1336_1.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1336_1.alias, 7030):DoFreeStyle(1220, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc1330.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17830.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17830.alias, 7030):DoFreeStyle(1180, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17830.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17831.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17831.alias, 7030):DoFreeStyle(1170, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17831.alias, 7030):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17832.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17832.alias, 7030):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17832.alias, 7030):DisableInteeHeadCtrl(true)
end

function Quest7030:OnSubFinish703010(arg1)
    print("OnSubFinish703010")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1341.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17346.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17802.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17803.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17804.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1080.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1333.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc16569.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1336_1.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1330.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17830.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17831.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17832.alias)
    this:TransmitPlayerByData(arg1, 1, datas.TransmitData703010, nil, nil, nil)
end

function Quest7030:OnSubStart703012(arg1)
    print("OnSubStart703012")
    this:CreateQuestNpc(arg1, npcs.Npc17351.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q703012Trigger", "Actor/Gadget/Q703012Trigger", 70900002, 0, points._Q703012TriggerPoint_.pos, points._Q703012TriggerPoint_.rot, true, false, 1162, nil, 0, 7030)
end

function Quest7030:OnSubFinish703012(arg1)
    print("OnSubFinish703012")
end

function Quest7030:OnSubStart703009(arg1)
    print("OnSubStart703009")
    this:NpcCreateWithNpcTrigger(npcs.Npc1322.id, 0, 15, 703009)
    this:CreateQuestNpc(arg1, npcs.Npc1321.id, 0, false, 0)
    this:BanCrowdNpc(1162, 1, datas.InstanceIDList, true, true)
    this:GetQuestNpcActor(npcs.Npc1322.alias, 7030):SitOnChair(0, true)
    this:GetQuestNpcActor(npcs.Npc1321.alias, 7030):SitOnChair(0, true)
end

function Quest7030:OnSubFinish703009(arg1)
    print("OnSubFinish703009")
    this:NpcDestroyImmediately(1162, npcs.Npc1322.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1321.alias)
    this:BanCrowdNpc(1162, 1, datas.InstanceIDList, false, true)
    this:PlayerEnterDungeonByData({entrySceneId = 1162, pointId = 15, dungeonId = 1376, questId = 703009, questPointCfgId = 1}, datas.__EmbedClientConfig_46, nil, nil)
end

function Quest7030:OnSubStart703013(arg1)
    print("OnSubStart703013")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc17523.id, 0, 703013, 40, true)
end

function Quest7030:OnSubFinish703013(arg1)
    print("OnSubFinish703013")
    this:NpcDestroyImmediately(20410, npcs.Npc17523.alias)
    globalActor:PlayerEnterDungeon(2, 1344, true, nil, 0)
end

return Quest7030
