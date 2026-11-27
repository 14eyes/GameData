require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77324 = class("Quest77324", QuestActorProxy)
Quest77324.defaultAlias = "Quest77324"
local clientData
local this
local mainID
local actorAlias

function Quest77324:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77324:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7732401"] = self.OnSubStart7732401}
end

function Quest77324:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7732401"] = self.OnSubFinish7732401}
end

function Quest77324:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77324:Start()
    print("Start")
end

function Quest77324:OnDestroy()
    print("OnDestroy")
end

function Quest77324:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77324:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77324:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77324:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77324:OnSubStart7732401(arg1)
    print("OnSubStart7732401")
    actorUtils.FinishQuestWithParam({false}, {7732401})
end

function Quest77324:OnSubFinish7732401(arg1)
    print("OnSubFinish7732401")
end

return Quest77324
