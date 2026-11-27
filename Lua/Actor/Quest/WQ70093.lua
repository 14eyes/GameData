require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70093 = class("Quest70093", QuestActorProxy)
Quest70093.defaultAlias = "Quest70093"
local clientData
local this
local mainID
local actorAlias

function Quest70093:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest70093:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7009301"] = self.OnSubStart7009301}
end

function Quest70093:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7009301"] = self.OnSubFinish7009301}
end

function Quest70093:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70093:Start()
    print("Start")
end

function Quest70093:OnDestroy()
    print("OnDestroy")
end

function Quest70093:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70093:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70093:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70093:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest70093:OnSubStart7009301(arg1)
    print("OnSubStart7009301")
end

function Quest70093:OnSubFinish7009301(arg1)
    print("OnSubFinish7009301")
end

return Quest70093
