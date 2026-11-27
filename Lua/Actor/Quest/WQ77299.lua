require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77299 = class("Quest77299", QuestActorProxy)
Quest77299.defaultAlias = "Quest77299"
local clientData
local this
local mainID
local actorAlias

function Quest77299:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77299:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7729901"] = self.OnSubStart7729901, ["7729902"] = self.OnSubStart7729902}
end

function Quest77299:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7729901"] = self.OnSubFinish7729901, ["7729902"] = self.OnSubFinish7729902}
end

function Quest77299:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77299:Start()
    print("Start")
end

function Quest77299:OnDestroy()
    print("OnDestroy")
end

function Quest77299:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77299:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77299:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77299:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77299:OnSubStart7729901(arg1)
    print("OnSubStart7729901")
    actorUtils.FinishQuestWithParam({false}, {7729901})
end

function Quest77299:OnSubFinish7729901(arg1)
    print("OnSubFinish7729901")
end

function Quest77299:OnSubStart7729902(arg1)
    print("OnSubStart7729902")
end

function Quest77299:OnSubFinish7729902(arg1)
    print("OnSubFinish7729902")
end

return Quest77299
