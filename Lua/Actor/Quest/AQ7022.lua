require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7022 = class("Quest7022", QuestActorProxy)
Quest7022.defaultAlias = "Quest7022"
local clientData
local this
local mainID
local actorAlias

function Quest7022:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest7022:OnSubStartHandlerBuild()
    self.subStartHandlers = {["702201"] = self.OnSubStart702201, ["702202"] = self.OnSubStart702202}
end

function Quest7022:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["702201"] = self.OnSubFinish702201, ["702202"] = self.OnSubFinish702202}
end

function Quest7022:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["702202"] = self.OnSubFailed702202}
end

function Quest7022:Start()
    print("Start")
end

function Quest7022:OnDestroy()
    print("OnDestroy")
end

function Quest7022:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7022:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7022:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7022:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest7022:OnSubStart702201(arg1)
    print("OnSubStart702201")
end

function Quest7022:OnSubFinish702201(arg1)
    print("OnSubFinish702201")
end

function Quest7022:OnSubStart702202(arg1)
    print("OnSubStart702202")
end

function Quest7022:OnSubFinish702202(arg1)
    print("OnSubFinish702202")
end

function Quest7022:OnSubFailed702202(arg1)
    print("OnSubFailed702202")
    this:RecycleAllRes()
end

return Quest7022
