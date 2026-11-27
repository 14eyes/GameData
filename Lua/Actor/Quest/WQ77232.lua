require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77232 = class("Quest77232", QuestActorProxy)
Quest77232.defaultAlias = "Quest77232"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77232:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77232:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7723201"] = self.OnSubStart7723201,
        ["7723202"] = self.OnSubStart7723202,
        ["7723203"] = self.OnSubStart7723203
    }
end

function Quest77232:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7723201"] = self.OnSubFinish7723201,
        ["7723202"] = self.OnSubFinish7723202,
        ["7723203"] = self.OnSubFinish7723203
    }
end

function Quest77232:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77232:Start()
    print("Start")
end

function Quest77232:OnDestroy()
    print("OnDestroy")
end

function Quest77232:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77232:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77232:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77232:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest77232:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77232:OnSubStart7723201(arg1)
    print("OnSubStart7723201")
    this:CreateQuestNpc(arg1, npcs.Npc21822.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc21822.alias, 77232):DoFreeStyle(1090, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22426.alias, 77232):DoFreeStyle(1030, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc22426.alias, 77232):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc21822.alias, 77232):DisableInteeHeadCtrl(true)
end

function Quest77232:OnSubFinish7723201(arg1)
    print("OnSubFinish7723201")
end

function Quest77232:OnSubStart7723202(arg1)
    print("OnSubStart7723202")
    this:GetQuestNpcActor(npcs.Npc21822.alias, 77232):DoFreeStyle(1090, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc22426.alias, 77232):DoFreeStyle(1030, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc22426.alias, 77232):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc21822.alias, 77232):DisableInteeHeadCtrl(true)
end

function Quest77232:OnSubFinish7723202(arg1)
    print("OnSubFinish7723202")
    this:GetQuestNpcActor(npcs.Npc22426.alias, 77232):DisableInteeHeadCtrl(false)
    this:GetQuestNpcActor(npcs.Npc21822.alias, 77232):DisableInteeHeadCtrl(false)
end

function Quest77232:OnSubStart7723203(arg1)
    print("OnSubStart7723203")
    this:CreateQuestNpc(arg1, npcs.Npc21822.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc21822.alias, 77232):DoFreeStyle(1283, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22426.alias, 77232):DoFreeStyle(1230, true, nil, true, true, false, false)
end

function Quest77232:OnSubFinish7723203(arg1)
    print("OnSubFinish7723203")
    this:NpcDestroyImmediately(3, npcs.Npc21822.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22426.alias)
end

return Quest77232
