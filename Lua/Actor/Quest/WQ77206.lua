require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77206 = class("Quest77206", QuestActorProxy)
Quest77206.defaultAlias = "Quest77206"
local clientData
local this
local mainID
local actorAlias

function Quest77206:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77206:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7720601"] = self.OnSubStart7720601}
end

function Quest77206:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7720601"] = self.OnSubFinish7720601}
end

function Quest77206:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77206:Start()
    print("Start")
end

function Quest77206:OnDestroy()
    print("OnDestroy")
end

function Quest77206:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77206:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77206:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77206:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77206:OnSubStart7720601(arg1)
    print("OnSubStart7720601")
end

function Quest77206:OnSubFinish7720601(arg1)
    print("OnSubFinish7720601")
end

return Quest77206
