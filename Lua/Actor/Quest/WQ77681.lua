require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77681 = class("Quest77681", QuestActorProxy)
Quest77681.defaultAlias = "Quest77681"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77681:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77681:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7768101"] = self.OnSubStart7768101,
        ["7768109"] = self.OnSubStart7768109,
        ["7768102"] = self.OnSubStart7768102,
        ["7768110"] = self.OnSubStart7768110,
        ["7768103"] = self.OnSubStart7768103,
        ["7768106"] = self.OnSubStart7768106,
        ["7768104"] = self.OnSubStart7768104,
        ["7768107"] = self.OnSubStart7768107
    }
end

function Quest77681:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7768101"] = self.OnSubFinish7768101,
        ["7768109"] = self.OnSubFinish7768109,
        ["7768102"] = self.OnSubFinish7768102,
        ["7768110"] = self.OnSubFinish7768110,
        ["7768103"] = self.OnSubFinish7768103,
        ["7768106"] = self.OnSubFinish7768106,
        ["7768104"] = self.OnSubFinish7768104,
        ["7768107"] = self.OnSubFinish7768107
    }
end

function Quest77681:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77681:Start()
    print("Start")
end

function Quest77681:OnDestroy()
    print("OnDestroy")
end

function Quest77681:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77681:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77681:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q7768101N1339Trigger")
    this:DestroyNpcTrigger("Q7768102N7412Trigger")
    this:DestroyNpcTrigger("Q7768103N7467Trigger")
    this:DestroyNpcTrigger("Q7768107N1339Trigger")
    this:DestroyNpcTrigger("Q7768104N7808Trigger")
    this:ActorDestroy("Q7768107Trigger", 0)
    this:ClearNarratorTask()
    this:SafeDestroyQuestNpc(npcs.Npc1339.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc7412.alias, 1158)
    this:SafeDestroyQuestNpc(npcs.Npc7808.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc7467.alias, 3)
    this:RecycleAllRes()
end

function Quest77681:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7768107Trigger", 0)
end

function Quest77681:ActorDestroy(arg1, arg2)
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

function Quest77681:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77681:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77681:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77681:OnSubStart7768101(arg1)
    print("OnSubStart7768101")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7768101, 60, true)
    if this:GetQuestVar(7768101, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7768101, function(arg1)
            this:SetQuestVarByMainId(1, 1)
        end)
    end
end

function Quest77681:OnSubFinish7768101(arg1)
    print("OnSubFinish7768101")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77681, true)
end

function Quest77681:OnSubStart7768109(arg1)
    print("OnSubStart7768109")
end

function Quest77681:OnSubFinish7768109(arg1)
    print("OnSubFinish7768109")
end

function Quest77681:OnSubStart7768102(arg1)
    print("OnSubStart7768102")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc7412.id, 0, 7768102, 8, true)
    this:CreateQuestNpc(arg1, npcs.Npc7808.id, 0, false, 0)
end

function Quest77681:OnSubFinish7768102(arg1)
    print("OnSubFinish7768102")
    this:NpcDestroyImmediately(1158, npcs.Npc7412.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
    this:AfterMainPageActiveSafeCall(function(arg1)
        local questVar = this:GetQuestVar(7768102, 2)
        if this:GetQuestVar(7768102, 2) == 0 then
            this:QuestNarratorTask(datas.NarratorWithId_7768103, nil)
        else
            this:QuestNarratorTask(datas.NarratorWithId_7768102, nil)
        end
    end, true)
end

function Quest77681:OnSubStart7768110(arg1)
    print("OnSubStart7768110")
end

function Quest77681:OnSubFinish7768110(arg1)
    print("OnSubFinish7768110")
end

function Quest77681:OnSubStart7768103(arg1)
    print("OnSubStart7768103")
    this:NpcCreateWithNpcTrigger(npcs.Npc7467.id, 0, 8, 7768103)
end

function Quest77681:OnSubFinish7768103(arg1)
    print("OnSubFinish7768103")
    this:NpcDestroyImmediately(3, npcs.Npc7467.alias)
    this:ClearNarratorTask()
    this:AfterMainPageActiveSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_7768104, nil)
    end, true)
end

function Quest77681:OnSubStart7768106(arg1)
    print("OnSubStart7768106")
    this:CreateQuestNpc(arg1, npcs.Npc7808.id, 0, false, 0)
end

function Quest77681:OnSubFinish7768106(arg1)
    print("OnSubFinish7768106")
    this:ClearNarratorTask()
end

function Quest77681:OnSubStart7768104(arg1)
    print("OnSubStart7768104")
    this:NpcCreateWithNpcTrigger(npcs.Npc7808.id, 0, 10, 7768104)
end

function Quest77681:OnSubFinish7768104(arg1)
    print("OnSubFinish7768104")
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
end

function Quest77681:OnSubStart7768107(arg1)
    print("OnSubStart7768107")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7768107, 60, true)
end

function Quest77681:OnSubFinish7768107(arg1)
    print("OnSubFinish7768107")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:ActionSafeCall(function(arg1_2)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "1;1;0;0;2")
        this:CreateQuestOrphanNpc(arg1, npcs.Npc1339.id, 0, false, 0.5, datas.QuestOrphanNpcPlaceList11620001, 0)
        this:CreateQuestOrphanNpc(arg1, npcs.Npc1338.id, 0, false, 0.5, datas.QuestOrphanNpcPlaceList11620001, 0)
        actorMgr:CreateActorWithPos("Q7768107Trigger", "Actor/Gadget/Q7768107Trigger", 70900002, 0, points._Q7768107TriggerPoint_.pos, points._Q7768107TriggerPoint_.rot, true, false, 1162, nil, 0, 0)
    end)
end

return Quest77681
