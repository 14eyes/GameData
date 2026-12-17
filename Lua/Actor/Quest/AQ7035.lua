require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7035 = class("Quest7035", QuestActorProxy)
Quest7035.defaultAlias = "Quest7035"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7035:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7035:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["703520"] = self.OnSubStart703520,
        ["703501"] = self.OnSubStart703501,
        ["703514"] = self.OnSubStart703514,
        ["703511"] = self.OnSubStart703511,
        ["703502"] = self.OnSubStart703502,
        ["703503"] = self.OnSubStart703503,
        ["703512"] = self.OnSubStart703512,
        ["703504"] = self.OnSubStart703504,
        ["703513"] = self.OnSubStart703513,
        ["703505"] = self.OnSubStart703505,
        ["703506"] = self.OnSubStart703506,
        ["703507"] = self.OnSubStart703507,
        ["703508"] = self.OnSubStart703508,
        ["703509"] = self.OnSubStart703509,
        ["703510"] = self.OnSubStart703510
    }
end

function Quest7035:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["703520"] = self.OnSubFinish703520,
        ["703501"] = self.OnSubFinish703501,
        ["703514"] = self.OnSubFinish703514,
        ["703511"] = self.OnSubFinish703511,
        ["703502"] = self.OnSubFinish703502,
        ["703503"] = self.OnSubFinish703503,
        ["703512"] = self.OnSubFinish703512,
        ["703504"] = self.OnSubFinish703504,
        ["703513"] = self.OnSubFinish703513,
        ["703505"] = self.OnSubFinish703505,
        ["703506"] = self.OnSubFinish703506,
        ["703507"] = self.OnSubFinish703507,
        ["703508"] = self.OnSubFinish703508,
        ["703509"] = self.OnSubFinish703509,
        ["703510"] = self.OnSubFinish703510
    }
end

function Quest7035:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["703501"] = self.OnSubFailed703501, ["703511"] = self.OnSubFailed703511}
end

function Quest7035:Start()
    print("Start")
end

function Quest7035:OnDestroy()
    print("OnDestroy")
end

function Quest7035:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7035:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7035:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7035:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q703502Trigger", 7035)
    this:ActorDestroy("Q703511Trigger", 7035)
    this:ActorDestroy("Q703520Trigger", 7035)
end

function Quest7035:ActorDestroy(arg1, arg2)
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

function Quest7035:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7035:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7035:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest7035:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7035:OnSubStart703520(arg1)
    print("OnSubStart703520")
    actorMgr:CreateActorWithPos("Q703520Trigger", "Actor/Gadget/Q703520Trigger", 70900002, 0, points._Q703520TriggerPoint_.pos, points._Q703520TriggerPoint_.rot, true, false, 20404, nil, 0, 7035)
end

function Quest7035:OnSubFinish703520(arg1)
    print("OnSubFinish703520")
    this:ActorDestroy("Q703520Trigger", 7035)
end

function Quest7035:OnSubStart703501(arg1)
    print("OnSubStart703501")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1333.id, 0, 703501, 30, true)
end

function Quest7035:OnSubFinish703501(arg1)
    print("OnSubFinish703501")
    this:NpcDestroyImmediately(20396, npcs.Npc1333.alias)
end

function Quest7035:OnSubFailed703501(arg1)
    print("OnSubFailed703501")
    this:RecycleAllRes()
end

function Quest7035:OnSubStart703514(arg1)
    print("OnSubStart703514")
end

function Quest7035:OnSubFinish703514(arg1)
    print("OnSubFinish703514")
end

function Quest7035:OnSubStart703511(arg1)
    print("OnSubStart703511")
    this:NpcCreateWithNpcTrigger(npcs.Npc1330.id, 0, 7, 703511)
    this:GetQuestNpcActor(npcs.Npc1330.alias, 7035):DoFreeStyle(1120, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc1330.alias, 7035):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17586.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17586.alias, 7035):DoFreeStyle(1170, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17586.alias, 7035):DisableInteeHeadCtrl(true)
    actorMgr:CreateActorWithPos("Q703511Trigger", "Actor/Gadget/Q703511Trigger", 70900002, 0, points._Q703511TriggerPoint_.pos, points._Q703511TriggerPoint_.rot, true, false, 20396, nil, 0, 7035)
end

function Quest7035:OnSubFinish703511(arg1)
    print("OnSubFinish703511")
    this:NpcDestroyImmediately(20396, npcs.Npc1330.alias)
    this:NpcDestroyImmediately(20396, npcs.Npc17586.alias)
    this:ActorDestroy("Q703511Trigger", 7035)
end

function Quest7035:OnSubFailed703511(arg1)
    print("OnSubFailed703511")
    this:RecycleAllRes()
end

function Quest7035:OnSubStart703502(arg1)
    print("OnSubStart703502")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Paimon.id, 0, 703502, 10, true)
    actorMgr:CreateActorWithPos("Q703502Trigger", "Actor/Gadget/Q703502Trigger", 70900002, 0, points._Q703502TriggerPoint_.pos, points._Q703502TriggerPoint_.rot, true, false, 20396, nil, 0, 7035)
end

function Quest7035:OnSubFinish703502(arg1)
    print("OnSubFinish703502")
    this:NpcDestroyImmediately(3, npcs.Paimon.alias)
    this:TransmitPlayerWithQuestIdByData(703502, 1, datas.TransmitDatablack, nil, nil, nil)
    this:ActorDestroy("Q703502Trigger", 7035)
end

function Quest7035:OnSubStart703503(arg1)
    print("OnSubStart703503")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc7420.id, 0, 703503, 30, true)
    this:CreateQuestNpc(arg1, npcs.Npc7422.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7422.alias, 7035):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc7422.alias, 7035):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc7431.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7431.alias, 7035):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc7431.alias, 7035):DisableInteeHeadCtrl(true)
    this:NotifyTo(npcs.Npc7412.alias, 1, true)
end

function Quest7035:OnSubFinish703503(arg1)
    print("OnSubFinish703503")
    this:NpcDestroyImmediately(1158, npcs.Npc7420.alias)
end

function Quest7035:OnSubStart703512(arg1)
    print("OnSubStart703512")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703512, 0, 5, 1, npcs.Paimon.id)
    this:CreateQuestNpc(arg1, npcs.Npc7420.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7422.alias, 7035):DoFreeStyle(1170, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc7422.alias, 7035):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc7431.alias, 7035):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc7431.alias, 7035):DisableInteeHeadCtrl(true)
    this:NotifyTo(npcs.Npc7412.alias, 1, true)
end

function Quest7035:OnSubFinish703512(arg1)
    print("OnSubFinish703512")
    this:NpcDestroyImmediately(1158, npcs.Paimon.alias)
    this:NpcDestroyImmediately(1158, npcs.Npc7420.alias)
    this:NpcDestroyImmediately(1158, npcs.Npc7422.alias)
    this:NpcDestroyImmediately(1158, npcs.Npc7431.alias)
    this:LightNotifyTo(npcs.Npc7412.alias, 0, true)
    this:TransmitPlayerWithQuestIdByData(703512, 1, datas.TransmitDataStop, nil, nil, nil)
end

function Quest7035:OnSubStart703504(arg1)
    print("OnSubStart703504")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc7453.id, 0, 703504, 10, true)
end

function Quest7035:OnSubFinish703504(arg1)
    print("OnSubFinish703504")
end

function Quest7035:OnSubStart703513(arg1)
    print("OnSubStart703513")
end

function Quest7035:OnSubFinish703513(arg1)
    print("OnSubFinish703513")
    this:QuestNarratorTask(datas.NarratorWithId_703501, nil)
end

function Quest7035:OnSubStart703505(arg1)
    print("OnSubStart703505")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703505, 0, 15, 1, npcs.Npc1338.id)
    this:CreateQuestNpc(arg1, npcs.Npc7453.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7453.alias, 7035):DoFreeStyle(1130, true, nil, true, true, false, true)
end

function Quest7035:OnSubFinish703505(arg1)
    print("OnSubFinish703505")
    this:NpcDestroyImmediately(3, npcs.Npc7453.alias)
    this:ClearNarratorTask()
end

function Quest7035:OnSubStart703506(arg1)
    print("OnSubStart703506")
    this:NpcCreateWithNpcTrigger(npcs.Npc1330.id, 0, 10, 703506)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 7035):DoFreeStyle(1407, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 7035):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17393.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17393.alias, 7035):DoFreeStyle(1130, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17393.alias, 7035):DisableInteeHeadCtrl(true)
end

function Quest7035:OnSubFinish703506(arg1)
    print("OnSubFinish703506")
    this:NpcDestroyImmediately(1162, npcs.Npc1330.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc17393.alias)
    this:TransmitPlayerWithQuestIdByData(703506, 1, datas.TransmitDatablack, nil, nil, nil)
end

function Quest7035:OnSubStart703507(arg1)
    print("OnSubStart703507")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1330.id, 0, 703507, 30, true)
end

function Quest7035:OnSubFinish703507(arg1)
    print("OnSubFinish703507")
    this:NpcDestroyImmediately(3, npcs.Npc1330.alias)
end

function Quest7035:OnSubStart703508(arg1)
    print("OnSubStart703508")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703508, 0, 30, 1, npcs.Npc1330.id)
end

function Quest7035:OnSubFinish703508(arg1)
    print("OnSubFinish703508")
end

function Quest7035:OnSubStart703509(arg1)
    print("OnSubStart703509")
    this:NpcCreateWithNpcTrigger(npcs.Npc1330.id, 0, 30, 703509)
end

function Quest7035:OnSubFinish703509(arg1)
    print("OnSubFinish703509")
end

function Quest7035:OnSubStart703510(arg1)
    print("OnSubStart703510")
    this:NpcCreateWithNpcTrigger(npcs.Npc1330.id, 0, 30, 703510)
end

function Quest7035:OnSubFinish703510(arg1)
    print("OnSubFinish703510")
    this:NpcDestroyImmediately(3, npcs.Npc1330.alias)
end

return Quest7035
