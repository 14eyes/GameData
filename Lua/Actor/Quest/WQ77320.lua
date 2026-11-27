require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77320 = class("Quest77320", QuestActorProxy)
Quest77320.defaultAlias = "Quest77320"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77320:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77320:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7732001"] = self.OnSubStart7732001, ["7732002"] = self.OnSubStart7732002}
end

function Quest77320:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7732001"] = self.OnSubFinish7732001, ["7732002"] = self.OnSubFinish7732002}
end

function Quest77320:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77320:Start()
    print("Start")
end

function Quest77320:OnDestroy()
    print("OnDestroy")
end

function Quest77320:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77320:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77320:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77320:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77320:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77320:OnSubStart7732001(arg1)
    print("OnSubStart7732001")
    this:CreateQuestNpc(arg1, npcs.Npc22994.id, 0, false, 0)
end

function Quest77320:OnSubFinish7732001(arg1)
    print("OnSubFinish7732001")
end

function Quest77320:OnSubStart7732002(arg1)
    print("OnSubStart7732002")
end

function Quest77320:OnSubFinish7732002(arg1)
    print("OnSubFinish7732002")
    this:NpcDestroyImmediately(3, npcs.Npc22994.alias)
end

return Quest77320
