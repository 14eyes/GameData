require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70094 = class("Quest70094", QuestActorProxy)
Quest70094.defaultAlias = "Quest70094"
local clientData
local this
local mainID
local actorAlias

function Quest70094:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest70094:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7009401"] = self.OnSubStart7009401}
end

function Quest70094:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7009401"] = self.OnSubFinish7009401}
end

function Quest70094:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70094:Start()
    print("Start")
end

function Quest70094:OnDestroy()
    print("OnDestroy")
end

function Quest70094:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70094:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70094:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70094:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70094:OnSubStart7009401(arg1)
    print("OnSubStart7009401")
end

function Quest70094:OnSubFinish7009401(arg1)
    print("OnSubFinish7009401")
end

return Quest70094
