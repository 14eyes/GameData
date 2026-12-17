require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77124 = class("Quest77124", QuestActorProxy)
Quest77124.defaultAlias = "Quest77124"
local clientData
local this
local mainID
local actorAlias

function Quest77124:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77124:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7712401"] = self.OnSubStart7712401}
end

function Quest77124:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7712401"] = self.OnSubFinish7712401}
end

function Quest77124:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7712401"] = self.OnSubFailed7712401}
end

function Quest77124:Start()
    print("Start")
end

function Quest77124:OnDestroy()
    print("OnDestroy")
end

function Quest77124:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77124:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77124:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77124:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77124:OnSubStart7712401(arg1)
    print("OnSubStart7712401")
end

function Quest77124:OnSubFinish7712401(arg1)
    print("OnSubFinish7712401")
end

function Quest77124:OnSubFailed7712401(arg1)
    print("OnSubFailed7712401")
    this:RecycleAllRes()
end

return Quest77124
