require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77133 = class("Quest77133", QuestActorProxy)
Quest77133.defaultAlias = "Quest77133"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77133:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77133:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7713301"] = self.OnSubStart7713301, ["7713302"] = self.OnSubStart7713302}
end

function Quest77133:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7713301"] = self.OnSubFinish7713301, ["7713302"] = self.OnSubFinish7713302}
end

function Quest77133:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77133:Start()
    print("Start")
end

function Quest77133:OnDestroy()
    print("OnDestroy")
end

function Quest77133:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77133:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77133:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77133:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77133:OnSubStart7713301(arg1)
    print("OnSubStart7713301")
end

function Quest77133:OnSubFinish7713301(arg1)
    print("OnSubFinish7713301")
end

function Quest77133:OnSubStart7713302(arg1)
    print("OnSubStart7713302")
    this:CreateQuestNpc(arg1, npcs.Paimon.id, 0, false, 0)
end

function Quest77133:OnSubFinish7713302(arg1)
    print("OnSubFinish7713302")
end

return Quest77133
