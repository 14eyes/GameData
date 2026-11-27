require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest75677 = class("Quest75677", QuestActorProxy)
Quest75677.defaultAlias = "Quest75677"
local clientData
local this
local mainID
local actorAlias

function Quest75677:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest75677:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7567701"] = self.OnSubStart7567701}
end

function Quest75677:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7567701"] = self.OnSubFinish7567701}
end

function Quest75677:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest75677:Start()
    print("Start")
end

function Quest75677:OnDestroy()
    print("OnDestroy")
end

function Quest75677:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest75677:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest75677:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest75677:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest75677:OnSubStart7567701(arg1)
    print("OnSubStart7567701")
end

function Quest75677:OnSubFinish7567701(arg1)
    print("OnSubFinish7567701")
end

return Quest75677
