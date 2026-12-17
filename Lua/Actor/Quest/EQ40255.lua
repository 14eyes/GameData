require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest40255 = class("Quest40255", QuestActorProxy)
Quest40255.defaultAlias = "Quest40255"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest40255:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest40255:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["4025506"] = self.OnSubStart4025506,
        ["4025501"] = self.OnSubStart4025501,
        ["4025502"] = self.OnSubStart4025502,
        ["4025513"] = self.OnSubStart4025513,
        ["4025515"] = self.OnSubStart4025515,
        ["4025503"] = self.OnSubStart4025503,
        ["4025510"] = self.OnSubStart4025510,
        ["4025507"] = self.OnSubStart4025507,
        ["4025508"] = self.OnSubStart4025508,
        ["4025509"] = self.OnSubStart4025509,
        ["4025504"] = self.OnSubStart4025504,
        ["4025505"] = self.OnSubStart4025505,
        ["4025514"] = self.OnSubStart4025514,
        ["4025511"] = self.OnSubStart4025511,
        ["4025512"] = self.OnSubStart4025512
    }
end

function Quest40255:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["4025506"] = self.OnSubFinish4025506,
        ["4025501"] = self.OnSubFinish4025501,
        ["4025502"] = self.OnSubFinish4025502,
        ["4025513"] = self.OnSubFinish4025513,
        ["4025515"] = self.OnSubFinish4025515,
        ["4025503"] = self.OnSubFinish4025503,
        ["4025510"] = self.OnSubFinish4025510,
        ["4025507"] = self.OnSubFinish4025507,
        ["4025508"] = self.OnSubFinish4025508,
        ["4025509"] = self.OnSubFinish4025509,
        ["4025504"] = self.OnSubFinish4025504,
        ["4025505"] = self.OnSubFinish4025505,
        ["4025514"] = self.OnSubFinish4025514,
        ["4025511"] = self.OnSubFinish4025511,
        ["4025512"] = self.OnSubFinish4025512
    }
end

function Quest40255:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["4025514"] = self.OnSubFailed4025514}
end

function Quest40255:Start()
    print("Start")
end

function Quest40255:OnDestroy()
    print("OnDestroy")
end

function Quest40255:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest40255:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest40255:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q4025502N1089Trigger")
    this:DestroyNpcTrigger("Q4025503N1062Trigger")
    this:DestroyNpcTrigger("Q4025505N17456Trigger")
    this:DestroyNpcTrigger("Q4025507N17454Trigger")
    this:DestroyNpcTrigger("Q4025509N17455Trigger")
    this:DestroyNpcTrigger("Q4025513N1062Trigger")
    this:DestroyNpcTrigger("Q4025514N17456Trigger")
    this:DestroyNpcTrigger("Q4025515N1310Trigger")
    this:ClearNarratorTask()
    this:SafeDestroyQuestNpc(npcs.Npc1310.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1322.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1062.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1095.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1096.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1329.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc30991.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc31770.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1326.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1086.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1091.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc17456.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc17454.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1089.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc17455.alias, 3)
    this:CancelStoryByQuest(134025501)
    this:CancelStoryByQuest(134025500)
    this:RecycleAllRes()
end

function Quest40255:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest40255:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest40255:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest40255:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest40255:OnSubStart4025506(arg1)
    print("OnSubStart4025506")
    this:QuestNarratorTask(datas.NarratorWithId_4025501, nil)
    actorUtils.FinishQuestWithParam({false}, {4025506})
end

function Quest40255:OnSubFinish4025506(arg1)
    print("OnSubFinish4025506")
end

function Quest40255:OnSubStart4025501(arg1)
    print("OnSubStart4025501")
end

function Quest40255:OnSubFinish4025501(arg1)
    print("OnSubFinish4025501")
    this:ClearNarratorTask()
end

function Quest40255:OnSubStart4025502(arg1)
    print("OnSubStart4025502")
    this:NpcCreateWithNpcTrigger(npcs.Npc1089.id, 0, 8, 4025502)
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40255):SitOnChair(8061, true)
    this:CreateQuestNpc(arg1, npcs.Npc1310.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1322.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1322.alias, 40255):DoFreeStyle(1220, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1326.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1329.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1329.alias, 40255):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc30991.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc31770.id, 0, false, 0)
end

function Quest40255:OnSubFinish4025502(arg1)
    print("OnSubFinish4025502")
    this:NpcDestroyImmediately(3, npcs.Npc1089.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1310.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1322.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1326.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1329.alias)
    this:NpcDestroyImmediately(3, npcs.Npc30991.alias)
end

function Quest40255:OnSubStart4025513(arg1)
    print("OnSubStart4025513")
    this:NpcCreateWithNpcTrigger(npcs.Npc1062.id, 0, 8, 4025513)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 40255):DoFreeStyle(1130, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1322.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1326.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1329.id, 0, false, 0)
end

function Quest40255:OnSubFinish4025513(arg1)
    print("OnSubFinish4025513")
    this:NpcDestroyImmediately(3, npcs.Npc1062.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1322.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1326.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1329.alias)
end

function Quest40255:OnSubStart4025515(arg1)
    print("OnSubStart4025515")
    this:NpcCreateWithNpcTrigger(npcs.Npc1310.id, 0, 5, 4025515)
    this:CreateQuestNpc(arg1, npcs.Npc1062.id, 0, false, 0)
end

function Quest40255:OnSubFinish4025515(arg1)
    print("OnSubFinish4025515")
    this:NpcDestroyImmediately(3, npcs.Npc1310.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1062.alias)
end

function Quest40255:OnSubStart4025503(arg1)
    print("OnSubStart4025503")
    this:CreateQuestNpc(arg1, npcs.Npc1329.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc1062.id, 0, 6, 4025503)
    this:CreateQuestNpc(arg1, npcs.Npc1326.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1095.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1096.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1322.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1322.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1086.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1091.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1310.id, 0, false, 0)
end

function Quest40255:OnSubFinish4025503(arg1)
    print("OnSubFinish4025503")
    this:NpcDestroyImmediately(3, npcs.Npc1329.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1062.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1326.alias)
    this:QuestNarratorTask(datas.NarratorWithId_4025503, nil)
end

function Quest40255:OnSubStart4025510(arg1)
    print("OnSubStart4025510")
    this:CreateQuestNpc(arg1, npcs.Npc1326.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1329.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1322.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:DeployStoryByQuest(134025500)
end

function Quest40255:OnSubFinish4025510(arg1)
    print("OnSubFinish4025510")
end

function Quest40255:OnSubStart4025507(arg1)
    print("OnSubStart4025507")
    this:GetQuestNpcActor(npcs.Npc1322.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:NpcCreateWithNpcTrigger(npcs.Npc17454.id, 0, 5, 4025507)
end

function Quest40255:OnSubFinish4025507(arg1)
    print("OnSubFinish4025507")
    this:NpcDestroyImmediately(3, npcs.Npc1086.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17454.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1062.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1095.alias)
    this:CancelStoryByQuest(134025500)
end

function Quest40255:OnSubStart4025508(arg1)
    print("OnSubStart4025508")
    this:CreateQuestNpc(arg1, npcs.Npc1086.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1095.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1095.alias, 40255):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1322.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:DeployStoryByQuest(134025501)
end

function Quest40255:OnSubFinish4025508(arg1)
    print("OnSubFinish4025508")
end

function Quest40255:OnSubStart4025509(arg1)
    print("OnSubStart4025509")
    this:GetQuestNpcActor(npcs.Npc1095.alias, 40255):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1310.alias, 40255):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1322.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40255):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:NpcCreateWithNpcTrigger(npcs.Npc17455.id, 0, 5, 4025509)
end

function Quest40255:OnSubFinish4025509(arg1)
    print("OnSubFinish4025509")
    this:NpcDestroyImmediately(3, npcs.Npc1095.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1086.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1310.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1329.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1096.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1322.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1326.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1062.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17455.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1091.alias)
    this:CancelStoryByQuest(134025501)
    this:ClearNarratorTask()
    actorUtils.ShowContext("VennessaEventMainPage", 0, "")
end

function Quest40255:OnSubStart4025504(arg1)
    print("OnSubStart4025504")
end

function Quest40255:OnSubFinish4025504(arg1)
    print("OnSubFinish4025504")
end

function Quest40255:OnSubStart4025505(arg1)
    print("OnSubStart4025505")
    this:CreateQuestNpc(arg1, npcs.Npc1062.id, 0, false, 0)
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025505, 0, 40, 0.5, npcs.Npc17456.id)
end

function Quest40255:OnSubFinish4025505(arg1)
    print("OnSubFinish4025505")
    this:NpcDestroyImmediately(3, npcs.Npc1062.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17456.alias)
    this:NpcDestroyImmediately(3, npcs.Npc31770.alias)
    this:ClearNarratorTask()
end

function Quest40255:OnSubStart4025514(arg1)
    print("OnSubStart4025514")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025514, 0, 40, 0.5, npcs.Npc17456.id)
end

function Quest40255:OnSubFinish4025514(arg1)
    print("OnSubFinish4025514")
    this:NpcDestroyImmediately(3, npcs.Npc17456.alias)
end

function Quest40255:OnSubFailed4025514(arg1)
    print("OnSubFailed4025514")
    this:RecycleAllRes()
end

function Quest40255:OnSubStart4025511(arg1)
    print("OnSubStart4025511")
end

function Quest40255:OnSubFinish4025511(arg1)
    print("OnSubFinish4025511")
end

function Quest40255:OnSubStart4025512(arg1)
    print("OnSubStart4025512")
end

function Quest40255:OnSubFinish4025512(arg1)
    print("OnSubFinish4025512")
end

return Quest40255
