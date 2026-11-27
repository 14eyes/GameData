require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77296 = class("Quest77296", QuestActorProxy)
Quest77296.defaultAlias = "Quest77296"
local clientData
local this
local mainID
local actorAlias

function Quest77296:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77296:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7729601"] = self.OnSubStart7729601, ["7729602"] = self.OnSubStart7729602}
end

function Quest77296:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7729601"] = self.OnSubFinish7729601, ["7729602"] = self.OnSubFinish7729602}
end

function Quest77296:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77296:Start()
    print("Start")
end

function Quest77296:OnDestroy()
    print("OnDestroy")
end

function Quest77296:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77296:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77296:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77296:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77296:OnSubStart7729601(arg1)
    print("OnSubStart7729601")
    actorUtils.FinishQuestWithParam({false}, {7729601})
end

function Quest77296:OnSubFinish7729601(arg1)
    print("OnSubFinish7729601")
end

function Quest77296:OnSubStart7729602(arg1)
    print("OnSubStart7729602")
end

function Quest77296:OnSubFinish7729602(arg1)
    print("OnSubFinish7729602")
end

return Quest77296
