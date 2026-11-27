require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77298 = class("Quest77298", QuestActorProxy)
Quest77298.defaultAlias = "Quest77298"
local clientData
local this
local mainID
local actorAlias

function Quest77298:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77298:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7729801"] = self.OnSubStart7729801, ["7729802"] = self.OnSubStart7729802}
end

function Quest77298:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7729801"] = self.OnSubFinish7729801, ["7729802"] = self.OnSubFinish7729802}
end

function Quest77298:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77298:Start()
    print("Start")
end

function Quest77298:OnDestroy()
    print("OnDestroy")
end

function Quest77298:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77298:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77298:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77298:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77298:OnSubStart7729801(arg1)
    print("OnSubStart7729801")
    actorUtils.FinishQuestWithParam({false}, {7729801})
end

function Quest77298:OnSubFinish7729801(arg1)
    print("OnSubFinish7729801")
end

function Quest77298:OnSubStart7729802(arg1)
    print("OnSubStart7729802")
end

function Quest77298:OnSubFinish7729802(arg1)
    print("OnSubFinish7729802")
end

return Quest77298
