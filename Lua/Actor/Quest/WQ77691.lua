require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77691 = class("Quest77691", QuestActorProxy)
Quest77691.defaultAlias = "Quest77691"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77691:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77691:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7769101"] = self.OnSubStart7769101,
        ["7769102"] = self.OnSubStart7769102,
        ["7769103"] = self.OnSubStart7769103,
        ["7769104"] = self.OnSubStart7769104
    }
end

function Quest77691:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7769101"] = self.OnSubFinish7769101,
        ["7769102"] = self.OnSubFinish7769102,
        ["7769103"] = self.OnSubFinish7769103,
        ["7769104"] = self.OnSubFinish7769104
    }
end

function Quest77691:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77691:Start()
    print("Start")
end

function Quest77691:OnDestroy()
    print("OnDestroy")
end

function Quest77691:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77691:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77691:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77691:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest77691:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77691:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77691:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77691:OnSubStart7769101(arg1)
    print("OnSubStart7769101")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 200, 7769101)
    this:CreateQuestNpc(arg1, npcs.Npc1080.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1336.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1341.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc7808.id, 0, false, 0)
    if this:GetQuestVar(7769101, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7769101, nil)
        this:SetQuestVarByMainId(1, 1)
    end
end

function Quest77691:OnSubFinish7769101(arg1)
    print("OnSubFinish7769101")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77691, true)
end

function Quest77691:OnSubStart7769102(arg1)
    print("OnSubStart7769102")
    this:CreateQuestNpc(arg1, npcs.Npc1080.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1080.alias, 77691):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1336.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1341.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 77691):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:NpcCreateWithNpcTrigger(npcs.Npc1315.id, 0, 20, 7769102)
    this:CreateQuestNpc(arg1, npcs.Npc1318.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc7099.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc7106.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1318.alias, 77691):SitOnChair(8010, true)
end

function Quest77691:OnSubFinish7769102(arg1)
    print("OnSubFinish7769102")
    this:NpcDestroyImmediately(1162, npcs.Npc1080.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1336.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1341.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
    this:NpcDestroyImmediately(3, npcs.Npc7099.alias)
    this:NpcDestroyImmediately(3, npcs.Npc7106.alias)
end

function Quest77691:OnSubStart7769103(arg1)
    print("OnSubStart7769103")
    this:GetQuestNpcActor(npcs.Npc1318.alias, 77691):SitOnChair(8010, true)
    this:GetQuestNpcActor(npcs.Npc1315.alias, 77691):SitOnChair(8010, true)
end

function Quest77691:OnSubFinish7769103(arg1)
    print("OnSubFinish7769103")
    this:NpcDestroyImmediately(3, npcs.Npc1315.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1318.alias)
    this:QuestNarratorTask(datas.NarratorWithId_7769102, nil)
end

function Quest77691:OnSubStart7769104(arg1)
    print("OnSubStart7769104")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7769104, 40, true)
end

function Quest77691:OnSubFinish7769104(arg1)
    print("OnSubFinish7769104")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:DeployStoryByQuest(117769100)
    this:ClearNarratorTask()
    this:ActionSafeCall(function(arg1)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "2;1;0;2;3")
    end)
end

return Quest77691
