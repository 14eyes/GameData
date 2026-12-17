require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77693 = class("Quest77693", QuestActorProxy)
Quest77693.defaultAlias = "Quest77693"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77693:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77693:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7769301"] = self.OnSubStart7769301,
        ["7769302"] = self.OnSubStart7769302,
        ["7769303"] = self.OnSubStart7769303,
        ["7769305"] = self.OnSubStart7769305,
        ["7769306"] = self.OnSubStart7769306,
        ["7769307"] = self.OnSubStart7769307,
        ["7769304"] = self.OnSubStart7769304
    }
end

function Quest77693:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7769301"] = self.OnSubFinish7769301,
        ["7769302"] = self.OnSubFinish7769302,
        ["7769303"] = self.OnSubFinish7769303,
        ["7769305"] = self.OnSubFinish7769305,
        ["7769306"] = self.OnSubFinish7769306,
        ["7769307"] = self.OnSubFinish7769307,
        ["7769304"] = self.OnSubFinish7769304
    }
end

function Quest77693:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77693:Start()
    print("Start")
end

function Quest77693:OnDestroy()
    print("OnDestroy")
end

function Quest77693:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77693:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77693:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77693:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest77693:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 101 then
        this:ActionSafeCall(function(arg1)
            actorUtils.FinishQuestWithParam({false}, {7769306})
        end)
    end
end

function Quest77693:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77693:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77693:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77693:OnSubStart7769301(arg1)
    print("OnSubStart7769301")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 200, 7769301)
    if this:GetQuestVar(7769301, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7769301, nil)
        this:SetQuestVarByMainId(1, 1)
    end
end

function Quest77693:OnSubFinish7769301(arg1)
    print("OnSubFinish7769301")
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77693, true)
end

function Quest77693:OnSubStart7769302(arg1)
    print("OnSubStart7769302")
    this:NpcCreateWithNpcTrigger(npcs.Npc1333.id, 0, 30, 7769302)
    this:CreateQuestNpc(arg1, npcs.Npc1334.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1335.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1332.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1331.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1341.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1339.alias, 77693):SitOnChair(8010, true)
end

function Quest77693:OnSubFinish7769302(arg1)
    print("OnSubFinish7769302")
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1341.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
end

function Quest77693:OnSubStart7769303(arg1)
    print("OnSubStart7769303")
    this:CreateQuestNpc(arg1, npcs.Npc7808.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1333.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1334.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1335.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1332.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1331.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1334.alias, 77693):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1333.alias, 77693):DisableInteeHeadCtrl(true)
end

function Quest77693:OnSubFinish7769303(arg1)
    print("OnSubFinish7769303")
    this:TransmitPlayerWithDialogTextByQuestId(7769303, 1, datas.DialogIdsData, 2, nil, nil, nil)
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1333.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1334.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1335.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1332.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1331.alias)
end

function Quest77693:OnSubStart7769305(arg1)
    print("OnSubStart7769305")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1331.id, 0, 7769305, 70, true)
    this:CreateQuestNpc(arg1, npcs.Npc1080.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1080.alias, 77693):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1330.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1333.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1345.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc7558.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc7559.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc10200.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc16639.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1334.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1336.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1336.alias, 77693):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc16949.id, 0, false, 0)
end

function Quest77693:OnSubFinish7769305(arg1)
    print("OnSubFinish7769305")
end

function Quest77693:OnSubStart7769306(arg1)
    print("OnSubStart7769306")
    this:CreateQuestNpc(arg1, npcs.Npc1335.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1080.alias, 77693):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1345.alias, 77693):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1336.alias, 77693):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1332.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc10200.alias, 77693):SitOnChair(8010, false)
    this:GetQuestNpcActor(npcs.Npc7559.alias, 77693):SitOnChair(8010, false)
end

function Quest77693:OnSubFinish7769306(arg1)
    print("OnSubFinish7769306")
    this:NpcDestroyImmediately(1159, npcs.Npc1080.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1330.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1333.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1345.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc7558.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc7559.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc10200.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc16639.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1334.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1336.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1331.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc16949.alias)
end

function Quest77693:OnSubStart7769307(arg1)
    print("OnSubStart7769307")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1335.id, 0, 7769307, 50, true)
end

function Quest77693:OnSubFinish7769307(arg1)
    print("OnSubFinish7769307")
    this:NpcDestroyImmediately(1159, npcs.Npc1335.alias)
    this:NpcDestroyImmediately(1159, npcs.Npc1332.alias)
    this:ActionSafeCall(function(arg1)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "2;1;0;4;3")
    end)
end

function Quest77693:OnSubStart7769304(arg1)
    print("OnSubStart7769304")
end

function Quest77693:OnSubFinish7769304(arg1)
    print("OnSubFinish7769304")
end

return Quest77693
