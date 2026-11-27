require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77696 = class("Quest77696", QuestActorProxy)
Quest77696.defaultAlias = "Quest77696"
local clientData
local this
local mainID
local actorAlias

function Quest77696:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77696:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7769601"] = self.OnSubStart7769601, ["7769602"] = self.OnSubStart7769602}
end

function Quest77696:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7769601"] = self.OnSubFinish7769601, ["7769602"] = self.OnSubFinish7769602}
end

function Quest77696:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77696:Start()
    print("Start")
end

function Quest77696:OnDestroy()
    print("OnDestroy")
end

function Quest77696:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77696:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77696:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:RecycleAllRes()
end

function Quest77696:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77696:OnSubStart7769601(arg1)
    print("OnSubStart7769601")
    actorUtils.FinishQuestWithParam({false}, {7769601})
end

function Quest77696:OnSubFinish7769601(arg1)
    print("OnSubFinish7769601")
end

function Quest77696:OnSubStart7769602(arg1)
    print("OnSubStart7769602")
end

function Quest77696:OnSubFinish7769602(arg1)
    print("OnSubFinish7769602")
end

return Quest77696
