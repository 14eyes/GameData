require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77253 = class("Quest77253", QuestActorProxy)
Quest77253.defaultAlias = "Quest77253"
local clientData
local this
local mainID
local actorAlias

function Quest77253:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77253:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7725301"] = self.OnSubStart7725301,
        ["7725302"] = self.OnSubStart7725302,
        ["7725303"] = self.OnSubStart7725303
    }
end

function Quest77253:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7725301"] = self.OnSubFinish7725301,
        ["7725302"] = self.OnSubFinish7725302,
        ["7725303"] = self.OnSubFinish7725303
    }
end

function Quest77253:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77253:Start()
    print("Start")
end

function Quest77253:OnDestroy()
    print("OnDestroy")
end

function Quest77253:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77253:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77253:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77253:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77253:OnSubStart7725301(arg1)
    print("OnSubStart7725301")
end

function Quest77253:OnSubFinish7725301(arg1)
    print("OnSubFinish7725301")
end

function Quest77253:OnSubStart7725302(arg1)
    print("OnSubStart7725302")
end

function Quest77253:OnSubFinish7725302(arg1)
    print("OnSubFinish7725302")
end

function Quest77253:OnSubStart7725303(arg1)
    print("OnSubStart7725303")
end

function Quest77253:OnSubFinish7725303(arg1)
    print("OnSubFinish7725303")
end

return Quest77253
