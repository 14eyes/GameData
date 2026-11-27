require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70139 = class("Quest70139", QuestActorProxy)
Quest70139.defaultAlias = "Quest70139"
local clientData
local this
local mainID
local actorAlias

function Quest70139:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest70139:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7013901"] = self.OnSubStart7013901,
        ["7013902"] = self.OnSubStart7013902,
        ["7013903"] = self.OnSubStart7013903
    }
end

function Quest70139:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7013901"] = self.OnSubFinish7013901,
        ["7013902"] = self.OnSubFinish7013902,
        ["7013903"] = self.OnSubFinish7013903
    }
end

function Quest70139:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70139:Start()
    print("Start")
end

function Quest70139:OnDestroy()
    print("OnDestroy")
end

function Quest70139:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70139:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70139:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70139:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70139:OnSubStart7013901(arg1)
    print("OnSubStart7013901")
end

function Quest70139:OnSubFinish7013901(arg1)
    print("OnSubFinish7013901")
end

function Quest70139:OnSubStart7013902(arg1)
    print("OnSubStart7013902")
end

function Quest70139:OnSubFinish7013902(arg1)
    print("OnSubFinish7013902")
end

function Quest70139:OnSubStart7013903(arg1)
    print("OnSubStart7013903")
end

function Quest70139:OnSubFinish7013903(arg1)
    print("OnSubFinish7013903")
end

return Quest70139
