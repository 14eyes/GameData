require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77330 = class("Quest77330", QuestActorProxy)
Quest77330.defaultAlias = "Quest77330"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77330:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77330:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7733001"] = self.OnSubStart7733001, ["7733002"] = self.OnSubStart7733002}
end

function Quest77330:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7733001"] = self.OnSubFinish7733001, ["7733002"] = self.OnSubFinish7733002}
end

function Quest77330:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77330:Start()
    print("Start")
end

function Quest77330:OnDestroy()
    print("OnDestroy")
end

function Quest77330:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77330:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77330:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77330:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77330:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77330:OnSubStart7733001(arg1)
    print("OnSubStart7733001")
    this:CreateQuestNpc(arg1, npcs.Npc23002.id, 0, false, 0)
end

function Quest77330:OnSubFinish7733001(arg1)
    print("OnSubFinish7733001")
    this:NpcDestroyImmediately(3, npcs.Npc23002.alias)
end

function Quest77330:OnSubStart7733002(arg1)
    print("OnSubStart7733002")
end

function Quest77330:OnSubFinish7733002(arg1)
    print("OnSubFinish7733002")
end

return Quest77330
