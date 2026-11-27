require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77312 = class("Quest77312", QuestActorProxy)
Quest77312.defaultAlias = "Quest77312"
local clientData
local this
local mainID
local actorAlias

function Quest77312:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77312:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7731201"] = self.OnSubStart7731201}
end

function Quest77312:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7731201"] = self.OnSubFinish7731201}
end

function Quest77312:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77312:Start()
    print("Start")
end

function Quest77312:OnDestroy()
    print("OnDestroy")
end

function Quest77312:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77312:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77312:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77312:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77312:OnSubStart7731201(arg1)
    print("OnSubStart7731201")
end

function Quest77312:OnSubFinish7731201(arg1)
    print("OnSubFinish7731201")
end

return Quest77312
