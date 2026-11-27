require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77687 = class("Quest77687", QuestActorProxy)
Quest77687.defaultAlias = "Quest77687"
local clientData
local this
local mainID
local actorAlias

function Quest77687:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77687:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7768701"] = self.OnSubStart7768701}
end

function Quest77687:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7768701"] = self.OnSubFinish7768701}
end

function Quest77687:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77687:Start()
    print("Start")
end

function Quest77687:OnDestroy()
    print("OnDestroy")
end

function Quest77687:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77687:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77687:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:RecycleAllRes()
end

function Quest77687:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77687:OnSubStart7768701(arg1)
    print("OnSubStart7768701")
end

function Quest77687:OnSubFinish7768701(arg1)
    print("OnSubFinish7768701")
end

return Quest77687
