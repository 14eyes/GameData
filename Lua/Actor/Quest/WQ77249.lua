require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77249 = class("Quest77249", QuestActorProxy)
Quest77249.defaultAlias = "Quest77249"
local clientData
local this
local mainID
local actorAlias

function Quest77249:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77249:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7724901"] = self.OnSubStart7724901}
end

function Quest77249:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7724901"] = self.OnSubFinish7724901}
end

function Quest77249:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77249:Start()
    print("Start")
end

function Quest77249:OnDestroy()
    print("OnDestroy")
end

function Quest77249:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77249:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77249:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77249:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77249:OnSubStart7724901(arg1)
    print("OnSubStart7724901")
    actorUtils.FinishQuestID(false, 7724901)
end

function Quest77249:OnSubFinish7724901(arg1)
    print("OnSubFinish7724901")
end

return Quest77249
