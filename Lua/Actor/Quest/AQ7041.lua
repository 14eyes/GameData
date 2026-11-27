require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7041 = class("Quest7041", QuestActorProxy)
Quest7041.defaultAlias = "Quest7041"
local clientData
local this
local mainID
local actorAlias

function Quest7041:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest7041:OnSubStartHandlerBuild()
    self.subStartHandlers = {["704101"] = self.OnSubStart704101, ["704102"] = self.OnSubStart704102}
end

function Quest7041:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["704101"] = self.OnSubFinish704101, ["704102"] = self.OnSubFinish704102}
end

function Quest7041:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest7041:Start()
    print("Start")
end

function Quest7041:OnDestroy()
    print("OnDestroy")
end

function Quest7041:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7041:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7041:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7041:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest7041:OnSubStart704101(arg1)
    print("OnSubStart704101")
end

function Quest7041:OnSubFinish704101(arg1)
    print("OnSubFinish704101")
end

function Quest7041:OnSubStart704102(arg1)
    print("OnSubStart704102")
    actorUtils.FinishQuestWithParam({false}, {704102})
end

function Quest7041:OnSubFinish704102(arg1)
    print("OnSubFinish704102")
end

return Quest7041
