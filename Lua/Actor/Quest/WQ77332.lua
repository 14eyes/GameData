require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77332 = class("Quest77332", QuestActorProxy)
Quest77332.defaultAlias = "Quest77332"
local clientData
local this
local mainID
local actorAlias

function Quest77332:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77332:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7733201"] = self.OnSubStart7733201}
end

function Quest77332:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7733201"] = self.OnSubFinish7733201}
end

function Quest77332:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77332:Start()
    print("Start")
end

function Quest77332:OnDestroy()
    print("OnDestroy")
end

function Quest77332:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77332:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77332:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77332:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77332:OnSubStart7733201(arg1)
    print("OnSubStart7733201")
end

function Quest77332:OnSubFinish7733201(arg1)
    print("OnSubFinish7733201")
end

return Quest77332
