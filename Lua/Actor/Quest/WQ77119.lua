require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77119 = class("Quest77119", QuestActorProxy)
Quest77119.defaultAlias = "Quest77119"
local clientData
local this
local mainID
local actorAlias

function Quest77119:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77119:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7711901"] = self.OnSubStart7711901}
end

function Quest77119:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7711901"] = self.OnSubFinish7711901}
end

function Quest77119:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77119:Start()
    print("Start")
end

function Quest77119:OnDestroy()
    print("OnDestroy")
end

function Quest77119:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77119:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77119:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77119:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77119:OnSubStart7711901(arg1)
    print("OnSubStart7711901")
end

function Quest77119:OnSubFinish7711901(arg1)
    print("OnSubFinish7711901")
end

return Quest77119
