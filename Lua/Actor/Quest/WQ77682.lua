require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77682 = class("Quest77682", QuestActorProxy)
Quest77682.defaultAlias = "Quest77682"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77682:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77682:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7768201"] = self.OnSubStart7768201,
        ["7768202"] = self.OnSubStart7768202,
        ["7768203"] = self.OnSubStart7768203,
        ["7768204"] = self.OnSubStart7768204
    }
end

function Quest77682:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7768201"] = self.OnSubFinish7768201,
        ["7768202"] = self.OnSubFinish7768202,
        ["7768203"] = self.OnSubFinish7768203,
        ["7768204"] = self.OnSubFinish7768204
    }
end

function Quest77682:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7768203"] = self.OnSubFailed7768203}
end

function Quest77682:Start()
    print("Start")
end

function Quest77682:OnDestroy()
    print("OnDestroy")
end

function Quest77682:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77682:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77682:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q7768201N1339Trigger")
    this:DestroyNpcTrigger("Q7768202N1341Trigger")
    this:DestroyNpcTrigger("Q7768204N1339Trigger")
    this:ClearNarratorTask()
    this:SafeDestroyQuestNpc(npcs.Npc1339.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc7808.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc1341.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1339.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc7417.alias, 3)
    this:LightNotifyTo(npcs.Npc7417.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7437.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7438.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7439.alias, 0, true)
    this:LightNotifyTo(npcs.Npc3730.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7440.alias, 0, true)
    this:BanCrowdNpc(3712, 15, nil, false, true)
    this:RecycleAllRes()
end

function Quest77682:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:BanCrowdNpc(3712, 15, nil, false, true)
end

function Quest77682:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77682:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77682:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77682:OnSubStart7768201(arg1)
    print("OnSubStart7768201")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 60, 7768201)
    this:CreateQuestNpc(arg1, npcs.Npc7808.id, 0, false, 0)
    if this:GetQuestVar(7768201, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7768201, function(arg1)
            this:SetQuestVarByMainId(1, 1)
        end)
    end
end

function Quest77682:OnSubFinish7768201(arg1)
    print("OnSubFinish7768201")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77682, true)
end

function Quest77682:OnSubStart7768202(arg1)
    print("OnSubStart7768202")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7768202, 0, 10, 0, npcs.Npc1341.id)
    this:NotifyTo(npcs.Npc7417.alias, 1, true)
    this:NotifyTo(npcs.Npc7437.alias, 1, true)
    this:NotifyTo(npcs.Npc7438.alias, 1, true)
    this:NotifyTo(npcs.Npc7439.alias, 1, true)
    this:NotifyTo(npcs.Npc3730.alias, 1, true)
    this:NotifyTo(npcs.Npc7440.alias, 1, true)
    this:BanCrowdNpc(3712, 15, nil, true, true)
end

function Quest77682:OnSubFinish7768202(arg1)
    print("OnSubFinish7768202")
    this:TransmitPlayerByData(arg1, 1, datas.TransmitDataNormal, nil, nil, nil)
end

function Quest77682:OnSubStart7768203(arg1)
    print("OnSubStart7768203")
    this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1341.id, 0, false, 0)
    this:NotifyTo(npcs.Npc7417.alias, 1, true)
    this:NotifyTo(npcs.Npc7437.alias, 1, true)
    this:NotifyTo(npcs.Npc7438.alias, 1, true)
    this:NotifyTo(npcs.Npc7439.alias, 1, true)
    this:NotifyTo(npcs.Npc3730.alias, 1, true)
    this:NotifyTo(npcs.Npc7440.alias, 1, true)
    this:BanCrowdNpc(3712, 15, nil, true, true)
end

function Quest77682:OnSubFinish7768203(arg1)
    print("OnSubFinish7768203")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1341.alias)
end

function Quest77682:OnSubFailed7768203(arg1)
    print("OnSubFailed7768203")
    this:RecycleAllRes()
end

function Quest77682:OnSubStart7768204(arg1)
    print("OnSubStart7768204")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7768204, 0, 40, 0, npcs.Npc1339.id)
    this:CreateQuestNpc(arg1, npcs.Npc7417.id, 0, false, 0)
    this:NotifyTo(npcs.Npc7437.alias, 1, true)
    this:NotifyTo(npcs.Npc7438.alias, 1, true)
    this:NotifyTo(npcs.Npc7439.alias, 1, true)
    this:NotifyTo(npcs.Npc3730.alias, 1, true)
    this:NotifyTo(npcs.Npc7440.alias, 1, true)
    this:BanCrowdNpc(3712, 15, nil, true, true)
end

function Quest77682:OnSubFinish7768204(arg1)
    print("OnSubFinish7768204")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(3, npcs.Npc7417.alias)
    this:LightNotifyTo(npcs.Npc7437.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7438.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7439.alias, 0, true)
    this:LightNotifyTo(npcs.Npc3730.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7440.alias, 0, true)
    this:ActionSafeCall(function(arg1_2)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "1;1;0;1;2")
        this:CreateQuestOrphanNpc(arg1, npcs.Npc7417.id, 0, false, 0.5, datas.QuestOrphanNpcPlaceList37120939, 70)
        this:BanCrowdNpc(3712, 15, nil, false, true)
    end)
end

return Quest77682
