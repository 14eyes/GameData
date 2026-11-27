require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77225 = class("Quest77225", QuestActorProxy)
Quest77225.defaultAlias = "Quest77225"
local clientData
local this
local mainID
local actorAlias

function Quest77225:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77225:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7722501"] = self.OnSubStart7722501}
end

function Quest77225:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7722501"] = self.OnSubFinish7722501}
end

function Quest77225:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77225:Start()
    print("Start")
end

function Quest77225:OnDestroy()
    print("OnDestroy")
end

function Quest77225:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77225:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77225:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77225:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77225:OnSubStart7722501(arg1)
    print("OnSubStart7722501")
end

function Quest77225:OnSubFinish7722501(arg1)
    print("OnSubFinish7722501")
end

return Quest77225
