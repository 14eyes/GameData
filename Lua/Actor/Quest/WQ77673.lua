require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77673 = class("Quest77673", QuestActorProxy)
Quest77673.defaultAlias = "Quest77673"
local clientData
local this
local mainID
local actorAlias

function Quest77673:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77673:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7767301"] = self.OnSubStart7767301}
end

function Quest77673:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7767301"] = self.OnSubFinish7767301}
end

function Quest77673:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77673:Start()
    print("Start")
end

function Quest77673:OnDestroy()
    print("OnDestroy")
end

function Quest77673:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77673:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77673:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:RecycleAllRes()
end

function Quest77673:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77673:OnSubStart7767301(arg1)
    print("OnSubStart7767301")
end

function Quest77673:OnSubFinish7767301(arg1)
    print("OnSubFinish7767301")
end

return Quest77673
