require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77331 = class("Quest77331", QuestActorProxy)
Quest77331.defaultAlias = "Quest77331"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77331:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77331:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7733101"] = self.OnSubStart7733101, ["7733102"] = self.OnSubStart7733102}
end

function Quest77331:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7733101"] = self.OnSubFinish7733101, ["7733102"] = self.OnSubFinish7733102}
end

function Quest77331:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77331:Start()
    print("Start")
end

function Quest77331:OnDestroy()
    print("OnDestroy")
end

function Quest77331:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77331:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77331:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77331:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77331:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77331:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77331:OnSubStart7733101(arg1)
    print("OnSubStart7733101")
end

function Quest77331:OnSubFinish7733101(arg1)
    print("OnSubFinish7733101")
end

function Quest77331:OnSubStart7733102(arg1)
    print("OnSubStart7733102")
    this:NpcCreateWithNpcTrigger(npcs.Npc22472.id, 0, 5, 7733102)
end

function Quest77331:OnSubFinish7733102(arg1)
    print("OnSubFinish7733102")
    this:NpcDestroyImmediately(3, npcs.Npc22472.alias)
end

return Quest77331
