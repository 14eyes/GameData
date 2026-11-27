require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77265 = class("Quest77265", QuestActorProxy)
Quest77265.defaultAlias = "Quest77265"
local clientData
local this
local mainID
local actorAlias

function Quest77265:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77265:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7726501"] = self.OnSubStart7726501}
end

function Quest77265:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7726501"] = self.OnSubFinish7726501}
end

function Quest77265:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77265:Start()
    print("Start")
end

function Quest77265:OnDestroy()
    print("OnDestroy")
end

function Quest77265:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77265:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77265:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77265:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77265:OnSubStart7726501(arg1)
    print("OnSubStart7726501")
end

function Quest77265:OnSubFinish7726501(arg1)
    print("OnSubFinish7726501")
end

return Quest77265
