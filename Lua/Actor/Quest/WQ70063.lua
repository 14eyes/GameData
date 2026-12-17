require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70063 = class("Quest70063", QuestActorProxy)
Quest70063.defaultAlias = "Quest70063"
local clientData
local this
local mainID
local actorAlias

function Quest70063:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest70063:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7006301"] = self.OnSubStart7006301}
end

function Quest70063:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7006301"] = self.OnSubFinish7006301}
end

function Quest70063:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70063:Start()
    print("Start")
end

function Quest70063:OnDestroy()
    print("OnDestroy")
end

function Quest70063:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70063:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70063:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70063:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70063:OnSubStart7006301(arg1)
    print("OnSubStart7006301")
end

function Quest70063:OnSubFinish7006301(arg1)
    print("OnSubFinish7006301")
end

return Quest70063
