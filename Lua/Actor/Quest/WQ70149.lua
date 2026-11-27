require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70149 = class("Quest70149", QuestActorProxy)
Quest70149.defaultAlias = "Quest70149"
local clientData
local this
local mainID
local actorAlias

function Quest70149:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest70149:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7014901"] = self.OnSubStart7014901}
end

function Quest70149:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7014901"] = self.OnSubFinish7014901}
end

function Quest70149:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70149:Start()
    print("Start")
end

function Quest70149:OnDestroy()
    print("OnDestroy")
end

function Quest70149:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70149:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70149:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70149:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70149:OnSubStart7014901(arg1)
    print("OnSubStart7014901")
end

function Quest70149:OnSubFinish7014901(arg1)
    print("OnSubFinish7014901")
end

return Quest70149
