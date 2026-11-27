require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7025 = class("Quest7025", QuestActorProxy)
Quest7025.defaultAlias = "Quest7025"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7025:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7025:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["702516"] = self.OnSubStart702516,
        ["702506"] = self.OnSubStart702506,
        ["702501"] = self.OnSubStart702501,
        ["702502"] = self.OnSubStart702502,
        ["702503"] = self.OnSubStart702503,
        ["702504"] = self.OnSubStart702504,
        ["702505"] = self.OnSubStart702505,
        ["702507"] = self.OnSubStart702507,
        ["702508"] = self.OnSubStart702508,
        ["702509"] = self.OnSubStart702509,
        ["702512"] = self.OnSubStart702512,
        ["702518"] = self.OnSubStart702518,
        ["702520"] = self.OnSubStart702520,
        ["702513"] = self.OnSubStart702513,
        ["702510"] = self.OnSubStart702510,
        ["702511"] = self.OnSubStart702511,
        ["702514"] = self.OnSubStart702514,
        ["702515"] = self.OnSubStart702515,
        ["702517"] = self.OnSubStart702517,
        ["702519"] = self.OnSubStart702519
    }
end

function Quest7025:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["702516"] = self.OnSubFinish702516,
        ["702506"] = self.OnSubFinish702506,
        ["702501"] = self.OnSubFinish702501,
        ["702502"] = self.OnSubFinish702502,
        ["702503"] = self.OnSubFinish702503,
        ["702504"] = self.OnSubFinish702504,
        ["702505"] = self.OnSubFinish702505,
        ["702507"] = self.OnSubFinish702507,
        ["702508"] = self.OnSubFinish702508,
        ["702509"] = self.OnSubFinish702509,
        ["702512"] = self.OnSubFinish702512,
        ["702518"] = self.OnSubFinish702518,
        ["702520"] = self.OnSubFinish702520,
        ["702513"] = self.OnSubFinish702513,
        ["702510"] = self.OnSubFinish702510,
        ["702511"] = self.OnSubFinish702511,
        ["702514"] = self.OnSubFinish702514,
        ["702515"] = self.OnSubFinish702515,
        ["702517"] = self.OnSubFinish702517,
        ["702519"] = self.OnSubFinish702519
    }
end

function Quest7025:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["702508"] = self.OnSubFailed702508,
        ["702510"] = self.OnSubFailed702510,
        ["702511"] = self.OnSubFailed702511
    }
end

function Quest7025:Start()
    print("Start")
end

function Quest7025:OnDestroy()
    print("OnDestroy")
end

function Quest7025:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7025:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7025:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7025:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q702512_TriggerInReturn", 7025)
    this:ActorDestroy("Q702515_TriggerIn", 7025)
    this:ActorDestroy("Q702514_TriggerIn", 7025)
    this:ActorDestroy("Q702512_TriggerInReturn", 7025)
    this:ActorDestroy("Q702512_TriggerInReturn", 7025)
end

function Quest7025:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 702522 then
        this:TransmitPlayerWithQuestIdByData(702502, 1, datas.TransmitData_Up, nil, nil, nil)
    end
end

function Quest7025:ActorDestroy(arg1, arg2)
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

function Quest7025:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7025:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7025:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7025:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest7025:OnSubStart702516(arg1)
    print("OnSubStart702516")
end

function Quest7025:OnSubFinish702516(arg1)
    print("OnSubFinish702516")
end

function Quest7025:OnSubStart702506(arg1)
    print("OnSubStart702506")
    this:CreateQuestNpc(arg1, npcs.Npc1013.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc1033.id, 0, 8, 702506)
end

function Quest7025:OnSubFinish702506(arg1)
    print("OnSubFinish702506")
    this:NpcDestroyImmediately(20374, npcs.Npc1013.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1033.alias)
end

function Quest7025:OnSubStart702501(arg1)
    print("OnSubStart702501")
    this:NpcCreateWithNpcTrigger(npcs.Npc17826.id, 0, 20, 702501)
end

function Quest7025:OnSubFinish702501(arg1)
    print("OnSubFinish702501")
    this:NpcDestroyImmediately(20374, npcs.Npc17826.alias)
end

function Quest7025:OnSubStart702502(arg1)
    print("OnSubStart702502")
    this:NpcCreateWithNpcTrigger(npcs.Npc12076.id, 0, 15, 702502)
    this:CreateQuestNpc(arg1, npcs.Npc1047.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1034.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17824.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17825.id, 0, false, 0)
end

function Quest7025:OnSubFinish702502(arg1)
    print("OnSubFinish702502")
    this:NpcDestroyImmediately(20374, npcs.Npc12076.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1034.alias)
end

function Quest7025:OnSubStart702503(arg1)
    print("OnSubStart702503")
    this:CreateQuestNpc(arg1, npcs.Npc1095.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc1076.id, 0, 10, 702503)
    this:CreateQuestNpc(arg1, npcs.Npc1047.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17824.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17825.id, 0, false, 0)
end

function Quest7025:OnSubFinish702503(arg1)
    print("OnSubFinish702503")
    this:NpcDestroyImmediately(20374, npcs.Npc1047.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17824.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17825.alias)
    this:ActionSafeCall(function(arg1)
        this:AfterMainPageActiveSafeCall(function(arg1)
            this:QuestNarratorTask(datas.NarratorWithId_Q702503, nil)
        end, true)
    end)
end

function Quest7025:OnSubStart702504(arg1)
    print("OnSubStart702504")
    this:CreateQuestNpc(arg1, npcs.Npc12076.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1076.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1095.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc17202.id, 0, 10, 702504)
end

function Quest7025:OnSubFinish702504(arg1)
    print("OnSubFinish702504")
    this:NpcDestroyImmediately(20374, npcs.Npc17202.alias)
    this:ActionSafeCall(function(arg1)
        this:AfterMainPageActiveSafeCall(function(arg1)
            this:QuestNarratorTask(datas.NarratorWithId_Q702504, nil)
        end, true)
    end)
end

function Quest7025:OnSubStart702505(arg1)
    print("OnSubStart702505")
    this:NpcCreateWithNpcTrigger(npcs.Npc12076.id, 0, 15, 702505)
    this:CreateQuestNpc(arg1, npcs.Npc1076.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1095.id, 0, false, 0)
end

function Quest7025:OnSubFinish702505(arg1)
    print("OnSubFinish702505")
    this:NpcDestroyImmediately(20374, npcs.Npc12076.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1076.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1095.alias)
end

function Quest7025:OnSubStart702507(arg1)
    print("OnSubStart702507")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc1038.id, 0, 702507, 15, true)
    this:DeployStoryByQuest(110702507)
end

function Quest7025:OnSubFinish702507(arg1)
    print("OnSubFinish702507")
    this:NpcDestroyImmediately(20374, npcs.Npc1038.alias)
end

function Quest7025:OnSubStart702508(arg1)
    print("OnSubStart702508")
    this:ActionSafeCall(function(arg1)
        this:AfterMainPageActiveSafeCall(function(arg1)
            this:QuestNarratorTask(datas.NarratorWithId_Q702508, nil)
        end, true)
    end)

    this:DeployStoryByQuest(110702507)
end

function Quest7025:OnSubFinish702508(arg1)
    print("OnSubFinish702508")
end

function Quest7025:OnSubFailed702508(arg1)
    print("OnSubFailed702508")
    this:RecycleAllRes()
end

function Quest7025:OnSubStart702509(arg1)
    print("OnSubStart702509")
    this:NpcCreateWithNpcTriggerAndBlackscreen(702509, 0, 60, 0.5, npcs.Npc12076.id)
    this:DeployStoryByQuest(110702507)
end

function Quest7025:OnSubFinish702509(arg1)
    print("OnSubFinish702509")
    this:NpcDestroyImmediately(20374, npcs.Npc12076.alias)
end

function Quest7025:OnSubStart702512(arg1)
    print("OnSubStart702512")
    this:DeployStoryByQuest(110702507)
    actorMgr:CreateActorWithPos("Q702512_TriggerInReturn", "Actor/Gadget/Q702512_TriggerInReturn", 70900002, 0, points._Q702512_TriggerInReturnPoint_.pos, points._Q702512_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7025)
end

function Quest7025:OnSubFinish702512(arg1)
    print("OnSubFinish702512")
end

function Quest7025:OnSubStart702518(arg1)
    print("OnSubStart702518")
    this:DeployStoryByQuest(110702507)
    actorMgr:CreateActorWithPos("Q702512_TriggerInReturn", "Actor/Gadget/Q702512_TriggerInReturn", 70900002, 0, points._Q702512_TriggerInReturnPoint_.pos, points._Q702512_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7025)
end

function Quest7025:OnSubFinish702518(arg1)
    print("OnSubFinish702518")
end

function Quest7025:OnSubStart702520(arg1)
    print("OnSubStart702520")
    this:DeployStoryByQuest(110702507)
    actorMgr:CreateActorWithPos("Q702512_TriggerInReturn", "Actor/Gadget/Q702512_TriggerInReturn", 70900002, 0, points._Q702512_TriggerInReturnPoint_.pos, points._Q702512_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7025)
end

function Quest7025:OnSubFinish702520(arg1)
    print("OnSubFinish702520")
    this:CancelStoryByQuest(110702507)
    this:ActorDestroy("Q702512_TriggerInReturn", 7025)
end

function Quest7025:OnSubStart702513(arg1)
    print("OnSubStart702513")
    this:NpcCreateWithNpcTriggerAndBlackscreen(702513, 0, 35, 0.5, npcs.Npc17202.id)
    this:CancelStoryByQuest(110702510)
end

function Quest7025:OnSubFinish702513(arg1)
    print("OnSubFinish702513")
    this:NpcDestroyImmediately(20374, npcs.Npc17202.alias)
end

function Quest7025:OnSubStart702510(arg1)
    print("OnSubStart702510")
    this:DeployStoryByQuest(110702510)
end

function Quest7025:OnSubFinish702510(arg1)
    print("OnSubFinish702510")
    this:CancelStoryByQuest(110702510)
    this:ShowBlackScreenWithDialogText(0, 1, 0.5, nil, nil, nil, 0, false, true)
end

function Quest7025:OnSubFailed702510(arg1)
    print("OnSubFailed702510")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110702510)
end

function Quest7025:OnSubStart702511(arg1)
    print("OnSubStart702511")
    this:NpcCreateWithNpcTriggerAndBlackscreen(702511, 0, 60, 0.5, npcs.Npc12076.id)
end

function Quest7025:OnSubFinish702511(arg1)
    print("OnSubFinish702511")
    this:NpcDestroyImmediately(20374, npcs.Npc12076.alias)
end

function Quest7025:OnSubFailed702511(arg1)
    print("OnSubFailed702511")
    this:RecycleAllRes()
end

function Quest7025:OnSubStart702514(arg1)
    print("OnSubStart702514")
    actorMgr:CreateActorWithPos("Q702514_TriggerIn", "Actor/Gadget/Q702514_TriggerIn", 70900002, 0, points._Q702514_TriggerInPoint_.pos, points._Q702514_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7025)
end

function Quest7025:OnSubFinish702514(arg1)
    print("OnSubFinish702514")
    this:ActorDestroy("Q702514_TriggerIn", 7025)
end

function Quest7025:OnSubStart702515(arg1)
    print("OnSubStart702515")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc12076.id, 0, 702515, 30, true)
    actorMgr:CreateActorWithPos("Q702515_TriggerIn", "Actor/Gadget/Q702515_TriggerIn", 70900002, 0, points._Q702515_TriggerInPoint_.pos, points._Q702515_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7025)
end

function Quest7025:OnSubFinish702515(arg1)
    print("OnSubFinish702515")
    this:NpcDestroyImmediately(20374, npcs.Npc12076.alias)
    this:ActorDestroy("Q702515_TriggerIn", 7025)
end

function Quest7025:OnSubStart702517(arg1)
    print("OnSubStart702517")
    actorUtils.FinishQuestWithParam({false}, {702517})
end

function Quest7025:OnSubFinish702517(arg1)
    print("OnSubFinish702517")
end

function Quest7025:OnSubStart702519(arg1)
    print("OnSubStart702519")
end

function Quest7025:OnSubFinish702519(arg1)
    print("OnSubFinish702519")
end

return Quest7025
