require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77254 = class("Quest77254", QuestActorProxy)
Quest77254.defaultAlias = "Quest77254"
local clientData
local this
local mainID
local actorAlias

function Quest77254:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77254:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7725401"] = self.OnSubStart7725401}
end

function Quest77254:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7725401"] = self.OnSubFinish7725401}
end

function Quest77254:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77254:Start()
    print("Start")
end

function Quest77254:OnDestroy()
    print("OnDestroy")
end

function Quest77254:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77254:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77254:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77254:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77254:OnSubStart7725401(arg1)
    print("OnSubStart7725401")
end

function Quest77254:OnSubFinish7725401(arg1)
    print("OnSubFinish7725401")
end

return Quest77254
