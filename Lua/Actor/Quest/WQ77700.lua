require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77700 = class("Quest77700", QuestActorProxy)
Quest77700.defaultAlias = "Quest77700"
local clientData
local this
local mainID
local actorAlias

function Quest77700:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77700:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7770001"] = self.OnSubStart7770001, ["7770002"] = self.OnSubStart7770002}
end

function Quest77700:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7770001"] = self.OnSubFinish7770001, ["7770002"] = self.OnSubFinish7770002}
end

function Quest77700:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77700:Start()
    print("Start")
end

function Quest77700:OnDestroy()
    print("OnDestroy")
end

function Quest77700:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77700:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77700:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77700:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77700:OnSubStart7770001(arg1)
    print("OnSubStart7770001")
    actorUtils.FinishQuestWithParam({false}, {7770001})
end

function Quest77700:OnSubFinish7770001(arg1)
    print("OnSubFinish7770001")
end

function Quest77700:OnSubStart7770002(arg1)
    print("OnSubStart7770002")
    actorUtils.FinishQuestWithParam({false}, {7770002})
end

function Quest77700:OnSubFinish7770002(arg1)
    print("OnSubFinish7770002")
end

return Quest77700
