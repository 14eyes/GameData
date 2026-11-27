require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77258 = class("Quest77258", QuestActorProxy)
Quest77258.defaultAlias = "Quest77258"
local clientData
local this
local mainID
local actorAlias

function Quest77258:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77258:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7725801"] = self.OnSubStart7725801}
end

function Quest77258:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7725801"] = self.OnSubFinish7725801}
end

function Quest77258:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77258:Start()
    print("Start")
end

function Quest77258:OnDestroy()
    print("OnDestroy")
end

function Quest77258:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77258:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77258:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77258:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77258:OnSubStart7725801(arg1)
    print("OnSubStart7725801")
end

function Quest77258:OnSubFinish7725801(arg1)
    print("OnSubFinish7725801")
end

return Quest77258
