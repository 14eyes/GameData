require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest75676 = class("Quest75676", QuestActorProxy)
Quest75676.defaultAlias = "Quest75676"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest75676:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest75676:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7567601"] = self.OnSubStart7567601}
end

function Quest75676:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7567601"] = self.OnSubFinish7567601}
end

function Quest75676:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest75676:Start()
    print("Start")
end

function Quest75676:OnDestroy()
    print("OnDestroy")
end

function Quest75676:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest75676:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest75676:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q7567601N31590Trigger")
    this:SafeDestroyQuestNpc(npcs.Npc31590.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc31591.alias, 3)
    this:RecycleAllRes()
end

function Quest75676:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest75676:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest75676:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest75676:OnSubStart7567601(arg1)
    print("OnSubStart7567601")
    this:NpcCreateWithNpcTrigger(npcs.Npc31590.id, 0, 10, 7567601)
    this:GetQuestNpcActor(npcs.Npc31590.alias, 75676):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc31590.alias, 75676):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc31591.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc31591.alias, 75676):DoFreeStyle(1122, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc31591.alias, 75676):DisableInteeHeadCtrl(true)
end

function Quest75676:OnSubFinish7567601(arg1)
    print("OnSubFinish7567601")
    this:NpcDestroyImmediately(3, npcs.Npc31590.alias)
    this:NpcDestroyImmediately(3, npcs.Npc31591.alias)
    this:ActionSafeCall(function(arg1)
        this:ShowTutorialDialog(2923, nil)
    end)
end

return Quest75676
