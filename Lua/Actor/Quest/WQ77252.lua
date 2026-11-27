require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77252 = class("Quest77252", QuestActorProxy)
Quest77252.defaultAlias = "Quest77252"
local clientData
local this
local mainID
local actorAlias

function Quest77252:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77252:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7725201"] = self.OnSubStart7725201}
end

function Quest77252:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7725201"] = self.OnSubFinish7725201}
end

function Quest77252:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77252:Start()
    print("Start")
end

function Quest77252:OnDestroy()
    print("OnDestroy")
end

function Quest77252:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77252:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77252:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77252:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77252:OnSubStart7725201(arg1)
    print("OnSubStart7725201")
end

function Quest77252:OnSubFinish7725201(arg1)
    print("OnSubFinish7725201")
end

return Quest77252
