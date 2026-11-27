require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77314 = class("Quest77314", QuestActorProxy)
Quest77314.defaultAlias = "Quest77314"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77314:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77314:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7731401"] = self.OnSubStart7731401}
end

function Quest77314:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7731401"] = self.OnSubFinish7731401}
end

function Quest77314:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77314:Start()
    print("Start")
end

function Quest77314:OnDestroy()
    print("OnDestroy")
end

function Quest77314:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77314:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77314:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77314:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77314:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77314:OnSubStart7731401(arg1)
    print("OnSubStart7731401")
    this:CreateQuestNpc(arg1, npcs.Npc3800.id, 0, false, 0)
end

function Quest77314:OnSubFinish7731401(arg1)
    print("OnSubFinish7731401")
    this:NpcDestroyImmediately(3, npcs.Npc3800.alias)
end

return Quest77314
