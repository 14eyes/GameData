require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77297 = class("Quest77297", QuestActorProxy)
Quest77297.defaultAlias = "Quest77297"
local clientData
local this
local mainID
local actorAlias

function Quest77297:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77297:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7729701"] = self.OnSubStart7729701, ["7729702"] = self.OnSubStart7729702}
end

function Quest77297:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7729701"] = self.OnSubFinish7729701, ["7729702"] = self.OnSubFinish7729702}
end

function Quest77297:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77297:Start()
    print("Start")
end

function Quest77297:OnDestroy()
    print("OnDestroy")
end

function Quest77297:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77297:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77297:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77297:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77297:OnSubStart7729701(arg1)
    print("OnSubStart7729701")
    actorUtils.FinishQuestWithParam({false}, {7729701})
end

function Quest77297:OnSubFinish7729701(arg1)
    print("OnSubFinish7729701")
end

function Quest77297:OnSubStart7729702(arg1)
    print("OnSubStart7729702")
end

function Quest77297:OnSubFinish7729702(arg1)
    print("OnSubFinish7729702")
end

return Quest77297
