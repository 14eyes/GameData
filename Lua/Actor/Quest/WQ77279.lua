require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77279 = class("Quest77279", QuestActorProxy)
Quest77279.defaultAlias = "Quest77279"
local clientData
local this
local mainID
local actorAlias

function Quest77279:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77279:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7727903"] = self.OnSubStart7727903,
        ["7727908"] = self.OnSubStart7727908,
        ["7727904"] = self.OnSubStart7727904,
        ["7727909"] = self.OnSubStart7727909,
        ["7727905"] = self.OnSubStart7727905,
        ["7727910"] = self.OnSubStart7727910,
        ["7727906"] = self.OnSubStart7727906,
        ["7727911"] = self.OnSubStart7727911,
        ["7727901"] = self.OnSubStart7727901,
        ["7727902"] = self.OnSubStart7727902,
        ["7727907"] = self.OnSubStart7727907
    }
end

function Quest77279:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7727903"] = self.OnSubFinish7727903,
        ["7727908"] = self.OnSubFinish7727908,
        ["7727904"] = self.OnSubFinish7727904,
        ["7727909"] = self.OnSubFinish7727909,
        ["7727905"] = self.OnSubFinish7727905,
        ["7727910"] = self.OnSubFinish7727910,
        ["7727906"] = self.OnSubFinish7727906,
        ["7727911"] = self.OnSubFinish7727911,
        ["7727901"] = self.OnSubFinish7727901,
        ["7727902"] = self.OnSubFinish7727902,
        ["7727907"] = self.OnSubFinish7727907
    }
end

function Quest77279:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77279:Start()
    print("Start")
end

function Quest77279:OnDestroy()
    print("OnDestroy")
end

function Quest77279:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77279:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77279:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77279:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77279:OnSubStart7727903(arg1)
    print("OnSubStart7727903")
end

function Quest77279:OnSubFinish7727903(arg1)
    print("OnSubFinish7727903")
end

function Quest77279:OnSubStart7727908(arg1)
    print("OnSubStart7727908")
end

function Quest77279:OnSubFinish7727908(arg1)
    print("OnSubFinish7727908")
end

function Quest77279:OnSubStart7727904(arg1)
    print("OnSubStart7727904")
end

function Quest77279:OnSubFinish7727904(arg1)
    print("OnSubFinish7727904")
end

function Quest77279:OnSubStart7727909(arg1)
    print("OnSubStart7727909")
end

function Quest77279:OnSubFinish7727909(arg1)
    print("OnSubFinish7727909")
end

function Quest77279:OnSubStart7727905(arg1)
    print("OnSubStart7727905")
end

function Quest77279:OnSubFinish7727905(arg1)
    print("OnSubFinish7727905")
end

function Quest77279:OnSubStart7727910(arg1)
    print("OnSubStart7727910")
end

function Quest77279:OnSubFinish7727910(arg1)
    print("OnSubFinish7727910")
end

function Quest77279:OnSubStart7727906(arg1)
    print("OnSubStart7727906")
end

function Quest77279:OnSubFinish7727906(arg1)
    print("OnSubFinish7727906")
end

function Quest77279:OnSubStart7727911(arg1)
    print("OnSubStart7727911")
end

function Quest77279:OnSubFinish7727911(arg1)
    print("OnSubFinish7727911")
end

function Quest77279:OnSubStart7727901(arg1)
    print("OnSubStart7727901")
end

function Quest77279:OnSubFinish7727901(arg1)
    print("OnSubFinish7727901")
end

function Quest77279:OnSubStart7727902(arg1)
    print("OnSubStart7727902")
end

function Quest77279:OnSubFinish7727902(arg1)
    print("OnSubFinish7727902")
end

function Quest77279:OnSubStart7727907(arg1)
    print("OnSubStart7727907")
end

function Quest77279:OnSubFinish7727907(arg1)
    print("OnSubFinish7727907")
end

return Quest77279
