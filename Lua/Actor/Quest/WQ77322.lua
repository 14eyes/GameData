require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77322 = class("Quest77322", QuestActorProxy)
Quest77322.defaultAlias = "Quest77322"
local clientData
local this
local mainID
local actorAlias

function Quest77322:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77322:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7732201"] = self.OnSubStart7732201}
end

function Quest77322:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7732201"] = self.OnSubFinish7732201}
end

function Quest77322:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77322:Start()
    print("Start")
end

function Quest77322:OnDestroy()
    print("OnDestroy")
end

function Quest77322:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77322:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77322:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77322:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77322:OnSubStart7732201(arg1)
    print("OnSubStart7732201")
end

function Quest77322:OnSubFinish7732201(arg1)
    print("OnSubFinish7732201")
end

return Quest77322
