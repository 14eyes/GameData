require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7042 = class("Quest7042", QuestActorProxy)
Quest7042.defaultAlias = "Quest7042"
local clientData
local this
local mainID
local actorAlias

function Quest7042:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest7042:OnSubStartHandlerBuild()
    self.subStartHandlers = {["704201"] = self.OnSubStart704201, ["704202"] = self.OnSubStart704202}
end

function Quest7042:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["704201"] = self.OnSubFinish704201, ["704202"] = self.OnSubFinish704202}
end

function Quest7042:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest7042:Start()
    print("Start")
end

function Quest7042:OnDestroy()
    print("OnDestroy")
end

function Quest7042:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7042:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7042:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7042:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest7042:OnSubStart704201(arg1)
    print("OnSubStart704201")
end

function Quest7042:OnSubFinish704201(arg1)
    print("OnSubFinish704201")
end

function Quest7042:OnSubStart704202(arg1)
    print("OnSubStart704202")
end

function Quest7042:OnSubFinish704202(arg1)
    print("OnSubFinish704202")
end

return Quest7042
