require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77283 = class("Quest77283", QuestActorProxy)
Quest77283.defaultAlias = "Quest77283"
local clientData
local this
local mainID
local actorAlias

function Quest77283:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77283:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7728301"] = self.OnSubStart7728301, ["7728302"] = self.OnSubStart7728302}
end

function Quest77283:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7728301"] = self.OnSubFinish7728301, ["7728302"] = self.OnSubFinish7728302}
end

function Quest77283:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77283:Start()
    print("Start")
end

function Quest77283:OnDestroy()
    print("OnDestroy")
end

function Quest77283:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77283:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77283:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77283:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77283:OnSubStart7728301(arg1)
    print("OnSubStart7728301")
    actorUtils.FinishQuestWithParam({false}, {7728301})
end

function Quest77283:OnSubFinish7728301(arg1)
    print("OnSubFinish7728301")
end

function Quest77283:OnSubStart7728302(arg1)
    print("OnSubStart7728302")
end

function Quest77283:OnSubFinish7728302(arg1)
    print("OnSubFinish7728302")
end

return Quest77283
