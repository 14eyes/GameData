require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77272 = class("Quest77272", QuestActorProxy)
Quest77272.defaultAlias = "Quest77272"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77272:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77272:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7727201"] = self.OnSubStart7727201,
        ["7727202"] = self.OnSubStart7727202,
        ["7727205"] = self.OnSubStart7727205,
        ["7727203"] = self.OnSubStart7727203
    }
end

function Quest77272:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7727201"] = self.OnSubFinish7727201,
        ["7727202"] = self.OnSubFinish7727202,
        ["7727205"] = self.OnSubFinish7727205,
        ["7727203"] = self.OnSubFinish7727203
    }
end

function Quest77272:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77272:Start()
    print("Start")
end

function Quest77272:OnDestroy()
    print("OnDestroy")
end

function Quest77272:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77272:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77272:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77272:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77272:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77272:OnSubStart7727201(arg1)
    print("OnSubStart7727201")
end

function Quest77272:OnSubFinish7727201(arg1)
    print("OnSubFinish7727201")
end

function Quest77272:OnSubStart7727202(arg1)
    print("OnSubStart7727202")
    this:CreateQuestNpc(arg1, npcs.Npc3686.id, 0, false, 0)
end

function Quest77272:OnSubFinish7727202(arg1)
    print("OnSubFinish7727202")
end

function Quest77272:OnSubStart7727205(arg1)
    print("OnSubStart7727205")
end

function Quest77272:OnSubFinish7727205(arg1)
    print("OnSubFinish7727205")
end

function Quest77272:OnSubStart7727203(arg1)
    print("OnSubStart7727203")
end

function Quest77272:OnSubFinish7727203(arg1)
    print("OnSubFinish7727203")
    this:NpcDestroyImmediately(3, npcs.Npc3686.alias)
end

return Quest77272
