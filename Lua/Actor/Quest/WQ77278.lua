require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77278 = class("Quest77278", QuestActorProxy)
Quest77278.defaultAlias = "Quest77278"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77278:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77278:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7727808"] = self.OnSubStart7727808,
        ["7727801"] = self.OnSubStart7727801,
        ["7727802"] = self.OnSubStart7727802,
        ["7727803"] = self.OnSubStart7727803,
        ["7727804"] = self.OnSubStart7727804,
        ["7727805"] = self.OnSubStart7727805,
        ["7727806"] = self.OnSubStart7727806,
        ["7727807"] = self.OnSubStart7727807
    }
end

function Quest77278:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7727808"] = self.OnSubFinish7727808,
        ["7727801"] = self.OnSubFinish7727801,
        ["7727802"] = self.OnSubFinish7727802,
        ["7727803"] = self.OnSubFinish7727803,
        ["7727804"] = self.OnSubFinish7727804,
        ["7727805"] = self.OnSubFinish7727805,
        ["7727806"] = self.OnSubFinish7727806,
        ["7727807"] = self.OnSubFinish7727807
    }
end

function Quest77278:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7727804"] = self.OnSubFailed7727804, ["7727807"] = self.OnSubFailed7727807}
end

function Quest77278:Start()
    print("Start")
end

function Quest77278:OnDestroy()
    print("OnDestroy")
end

function Quest77278:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77278:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77278:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77278:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77278:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77278:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77278:OnSubStart7727808(arg1)
    print("OnSubStart7727808")
end

function Quest77278:OnSubFinish7727808(arg1)
    print("OnSubFinish7727808")
end

function Quest77278:OnSubStart7727801(arg1)
    print("OnSubStart7727801")
    this:CreateQuestNpc(arg1, npcs.Npc3640.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc3640.alias, 77278):DoFreeStyle(1230, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc3640.alias, 77278):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc3641.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc3641.alias, 77278):DoFreeStyle(1230, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc3641.alias, 77278):DisableInteeHeadCtrl(true)
end

function Quest77278:OnSubFinish7727801(arg1)
    print("OnSubFinish7727801")
end

function Quest77278:OnSubStart7727802(arg1)
    print("OnSubStart7727802")
    this:GetQuestNpcActor(npcs.Npc3640.alias, 77278):DoFreeStyle(1230, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc3640.alias, 77278):DisableInteeHeadCtrl(true)
    this:NpcCreateWithNpcTrigger(npcs.Npc3641.id, 0, 10, 7727802)
    this:GetQuestNpcActor(npcs.Npc3641.alias, 77278):DoFreeStyle(1230, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc3641.alias, 77278):DisableInteeHeadCtrl(true)
end

function Quest77278:OnSubFinish7727802(arg1)
    print("OnSubFinish7727802")
end

function Quest77278:OnSubStart7727803(arg1)
    print("OnSubStart7727803")
    this:GetQuestNpcActor(npcs.Npc3640.alias, 77278):DoFreeStyle(1160, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc3640.alias, 77278):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc3641.alias, 77278):DoFreeStyle(1230, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc3641.alias, 77278):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc3714.id, 0, false, 0)
end

function Quest77278:OnSubFinish7727803(arg1)
    print("OnSubFinish7727803")
end

function Quest77278:OnSubStart7727804(arg1)
    print("OnSubStart7727804")
    this:NpcCreateWithNpcTrigger(npcs.Npc3641.id, 0, 10, 7727804)
end

function Quest77278:OnSubFinish7727804(arg1)
    print("OnSubFinish7727804")
    this:NpcDestroyImmediately(3, npcs.Npc3640.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3641.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3714.alias)
end

function Quest77278:OnSubFailed7727804(arg1)
    print("OnSubFailed7727804")
    this:RecycleAllRes()
end

function Quest77278:OnSubStart7727805(arg1)
    print("OnSubStart7727805")
end

function Quest77278:OnSubFinish7727805(arg1)
    print("OnSubFinish7727805")
end

function Quest77278:OnSubStart7727806(arg1)
    print("OnSubStart7727806")
    this:CreateQuestNpc(arg1, npcs.Npc3640.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3641.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3714.id, 0, false, 0)
end

function Quest77278:OnSubFinish7727806(arg1)
    print("OnSubFinish7727806")
end

function Quest77278:OnSubStart7727807(arg1)
    print("OnSubStart7727807")
    this:NpcCreateWithNpcTrigger(npcs.Npc3641.id, 0, 10, 7727807)
end

function Quest77278:OnSubFinish7727807(arg1)
    print("OnSubFinish7727807")
    this:NpcDestroyImmediately(3, npcs.Npc3640.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3641.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3714.alias)
end

function Quest77278:OnSubFailed7727807(arg1)
    print("OnSubFailed7727807")
    this:RecycleAllRes()
end

return Quest77278
