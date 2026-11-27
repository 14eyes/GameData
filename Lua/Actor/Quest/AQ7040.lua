require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7040 = class("Quest7040", QuestActorProxy)
Quest7040.defaultAlias = "Quest7040"
local clientData
local this
local mainID
local actorAlias

function Quest7040:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest7040:OnSubStartHandlerBuild()
    self.subStartHandlers = {["704001"] = self.OnSubStart704001}
end

function Quest7040:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["704001"] = self.OnSubFinish704001}
end

function Quest7040:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest7040:Start()
    print("Start")
end

function Quest7040:OnDestroy()
    print("OnDestroy")
end

function Quest7040:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7040:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7040:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7040:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest7040:OnSubStart704001(arg1)
    print("OnSubStart704001")
    actorUtils.FinishQuestWithParam({false}, {704001})
end

function Quest7040:OnSubFinish704001(arg1)
    print("OnSubFinish704001")
end

return Quest7040
