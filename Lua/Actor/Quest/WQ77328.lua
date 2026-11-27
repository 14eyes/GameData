require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77328 = class("Quest77328", QuestActorProxy)
Quest77328.defaultAlias = "Quest77328"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77328:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77328:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7732801"] = self.OnSubStart7732801}
end

function Quest77328:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7732801"] = self.OnSubFinish7732801}
end

function Quest77328:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77328:Start()
    print("Start")
end

function Quest77328:OnDestroy()
    print("OnDestroy")
end

function Quest77328:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77328:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77328:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77328:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77328:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77328:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77328:OnSubStart7732801(arg1)
    print("OnSubStart7732801")
    this:NpcCreateWithNpcTrigger(npcs.Npc22904.id, 0, 15, 7732801)
end

function Quest77328:OnSubFinish7732801(arg1)
    print("OnSubFinish7732801")
    this:NpcDestroyImmediately(3, npcs.Npc22904.alias)
end

return Quest77328
