require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77683 = class("Quest77683", QuestActorProxy)
Quest77683.defaultAlias = "Quest77683"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77683:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77683:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7768301"] = self.OnSubStart7768301,
        ["7768302"] = self.OnSubStart7768302,
        ["7768307"] = self.OnSubStart7768307,
        ["7768303"] = self.OnSubStart7768303,
        ["7768304"] = self.OnSubStart7768304,
        ["7768305"] = self.OnSubStart7768305
    }
end

function Quest77683:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7768301"] = self.OnSubFinish7768301,
        ["7768302"] = self.OnSubFinish7768302,
        ["7768307"] = self.OnSubFinish7768307,
        ["7768303"] = self.OnSubFinish7768303,
        ["7768304"] = self.OnSubFinish7768304,
        ["7768305"] = self.OnSubFinish7768305
    }
end

function Quest77683:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77683:Start()
    print("Start")
end

function Quest77683:OnDestroy()
    print("OnDestroy")
end

function Quest77683:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77683:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77683:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q7768301N1339Trigger")
    this:DestroyNpcTrigger("Q7768302N1334Trigger")
    this:DestroyNpcTrigger("Q7768304N1339Trigger")
    this:DestroyNpcTrigger("Q7768307N1333Trigger")
    this:ClearNarratorTask()
    this:SafeDestroyQuestNpc(npcs.Npc1339.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc7808.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc1334.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1339.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1338.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1333.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc17724.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc17725.alias, 3)
    this:LightNotifyTo(npcs.Npc7456.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7457.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7458.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7459.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7462.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7463.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7465.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7869.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7880.alias, 0, true)
    this:RemoveLocalGadget(73196088, "1")
    this:RecycleAllRes()
end

function Quest77683:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest77683:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77683:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77683:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77683:OnSubStart7768301(arg1)
    print("OnSubStart7768301")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7768301, 60, true)
    this:CreateQuestNpc(arg1, npcs.Npc7808.id, 0, false, 0)
    this:CreateLocalGadget(73196088, "1", points.Q7768301_Gadget73196088_1_Point.pos, points.Q7768301_Gadget73196088_1_Point.rot, 1162, nil, nil, true, 0, true, nil)
    if this:GetQuestVar(7768301, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7768301, function(arg1)
            this:SetQuestVarByMainId(1, 1)
        end)
    end
end

function Quest77683:OnSubFinish7768301(arg1)
    print("OnSubFinish7768301")
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77683, true)
end

function Quest77683:OnSubStart7768302(arg1)
    print("OnSubStart7768302")
    this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
    this:NpcCreateWithNpcTriggerAndBlackscreen(7768302, 0, 60, 2, npcs.Npc1334.id)
    this:NotifyTo(npcs.Npc7456.alias, 1, true)
    this:NotifyTo(npcs.Npc7457.alias, 1, true)
    this:NotifyTo(npcs.Npc7458.alias, 1, true)
    this:NotifyTo(npcs.Npc7459.alias, 1, true)
    this:NotifyTo(npcs.Npc7462.alias, 1, true)
    this:NotifyTo(npcs.Npc7463.alias, 1, true)
    this:NotifyTo(npcs.Npc7465.alias, 1, true)
    this:NotifyTo(npcs.Npc7869.alias, 1, true)
    this:NotifyTo(npcs.Npc7880.alias, 1, true)
    this:CreateLocalGadget(73196088, "1", points.Q7768301_Gadget73196088_1_Point.pos, points.Q7768301_Gadget73196088_1_Point.rot, 1162, nil, nil, true, 0, true, nil)
end

function Quest77683:OnSubFinish7768302(arg1)
    print("OnSubFinish7768302")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1334.alias)
    this:LightNotifyTo(npcs.Npc7456.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7457.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7458.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7459.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7462.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7463.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7465.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7869.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7880.alias, 0, true)
    this:RemoveLocalGadget(73196088, "1")
    this:TransmitPlayerByData(arg1, 1, datas.TransmitDataNormal, nil, nil, nil)
end

function Quest77683:OnSubStart7768307(arg1)
    print("OnSubStart7768307")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1333.id, 0, 7768307, 60, true)
end

function Quest77683:OnSubFinish7768307(arg1)
    print("OnSubFinish7768307")
    this:NpcDestroyImmediately(3, npcs.Npc1333.alias)
end

function Quest77683:OnSubStart7768303(arg1)
    print("OnSubStart7768303")
end

function Quest77683:OnSubFinish7768303(arg1)
    print("OnSubFinish7768303")
    this:TransmitPlayerByData(arg1, 2, datas.TransmitDataNormal, nil, nil, nil)
end

function Quest77683:OnSubStart7768304(arg1)
    print("OnSubStart7768304")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7768304, 60, true)
    this:NotifyTo(npcs.Npc7456.alias, 1, true)
    this:NotifyTo(npcs.Npc7457.alias, 1, true)
    this:NotifyTo(npcs.Npc7458.alias, 1, true)
    this:NotifyTo(npcs.Npc7459.alias, 1, true)
    this:NotifyTo(npcs.Npc7462.alias, 1, true)
    this:NotifyTo(npcs.Npc7463.alias, 1, true)
    this:NotifyTo(npcs.Npc7465.alias, 1, true)
    this:NotifyTo(npcs.Npc7869.alias, 1, true)
    this:NotifyTo(npcs.Npc7880.alias, 1, true)
end

function Quest77683:OnSubFinish7768304(arg1)
    print("OnSubFinish7768304")
end

function Quest77683:OnSubStart7768305(arg1)
    print("OnSubStart7768305")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77683):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1339.alias, 77683):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1333.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1334.id, 0, false, 0)
    this:NotifyTo(npcs.Npc7456.alias, 1, true)
    this:NotifyTo(npcs.Npc7457.alias, 1, true)
    this:NotifyTo(npcs.Npc7458.alias, 1, true)
    this:NotifyTo(npcs.Npc7459.alias, 1, true)
    this:NotifyTo(npcs.Npc7462.alias, 1, true)
    this:NotifyTo(npcs.Npc7463.alias, 1, true)
    this:NotifyTo(npcs.Npc7465.alias, 1, true)
    this:NotifyTo(npcs.Npc7869.alias, 1, true)
    this:NotifyTo(npcs.Npc7880.alias, 1, true)
    this:CreateQuestNpc(arg1, npcs.Npc17724.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17724.alias, 77683):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17725.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17725.alias, 77683):DisableInteeHeadCtrl(true)
end

function Quest77683:OnSubFinish7768305(arg1)
    print("OnSubFinish7768305")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1333.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1334.alias)
    this:LightNotifyTo(npcs.Npc7456.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7457.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7458.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7459.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7462.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7463.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7465.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7869.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7880.alias, 0, true)
    this:NpcDestroyImmediately(3, npcs.Npc17724.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17725.alias)
    this:ActionSafeCall(function(arg1)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "1;1;0;2;2")
    end)
end

return Quest77683
