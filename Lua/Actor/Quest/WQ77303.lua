require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77303 = class("Quest77303", QuestActorProxy)
Quest77303.defaultAlias = "Quest77303"
local clientData
local this
local mainID
local actorAlias

function Quest77303:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77303:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7730301"] = self.OnSubStart7730301}
end

function Quest77303:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7730301"] = self.OnSubFinish7730301}
end

function Quest77303:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77303:Start()
    print("Start")
end

function Quest77303:OnDestroy()
    print("OnDestroy")
end

function Quest77303:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77303:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77303:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77303:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77303:OnSubStart7730301(arg1)
    print("OnSubStart7730301")
end

function Quest77303:OnSubFinish7730301(arg1)
    print("OnSubFinish7730301")
end

return Quest77303
