require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77250 = class("Quest77250", QuestActorProxy)
Quest77250.defaultAlias = "Quest77250"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77250:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77250:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7725001"] = self.OnSubStart7725001, ["7725002"] = self.OnSubStart7725002}
end

function Quest77250:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7725001"] = self.OnSubFinish7725001, ["7725002"] = self.OnSubFinish7725002}
end

function Quest77250:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77250:Start()
    print("Start")
end

function Quest77250:OnDestroy()
    print("OnDestroy")
end

function Quest77250:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77250:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77250:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77250:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77250:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77250:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77250:OnSubStart7725001(arg1)
    print("OnSubStart7725001")
    this:CreateQuestNpc(arg1, npcs.Npc22441.id, 0, false, 0)
end

function Quest77250:OnSubFinish7725001(arg1)
    print("OnSubFinish7725001")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
end

function Quest77250:OnSubStart7725002(arg1)
    print("OnSubStart7725002")
    this:NpcCreateWithNpcTrigger(npcs.Npc22442.id, 0, 5, 7725002)
end

function Quest77250:OnSubFinish7725002(arg1)
    print("OnSubFinish7725002")
    this:NpcDestroyImmediately(3, npcs.Npc22442.alias)
end

return Quest77250
