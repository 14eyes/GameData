require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77326 = class("Quest77326", QuestActorProxy)
Quest77326.defaultAlias = "Quest77326"
local clientData
local this
local mainID
local actorAlias

function Quest77326:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77326:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7732601"] = self.OnSubStart7732601,
        ["7732602"] = self.OnSubStart7732602,
        ["7732603"] = self.OnSubStart7732603
    }
end

function Quest77326:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7732601"] = self.OnSubFinish7732601,
        ["7732602"] = self.OnSubFinish7732602,
        ["7732603"] = self.OnSubFinish7732603
    }
end

function Quest77326:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7732601"] = self.OnSubFailed7732601,
        ["7732602"] = self.OnSubFailed7732602,
        ["7732603"] = self.OnSubFailed7732603
    }
end

function Quest77326:Start()
    print("Start")
end

function Quest77326:OnDestroy()
    print("OnDestroy")
end

function Quest77326:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77326:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77326:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77326:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77326:OnSubStart7732601(arg1)
    print("OnSubStart7732601")
end

function Quest77326:OnSubFinish7732601(arg1)
    print("OnSubFinish7732601")
end

function Quest77326:OnSubFailed7732601(arg1)
    print("OnSubFailed7732601")
    this:RecycleAllRes()
end

function Quest77326:OnSubStart7732602(arg1)
    print("OnSubStart7732602")
end

function Quest77326:OnSubFinish7732602(arg1)
    print("OnSubFinish7732602")
end

function Quest77326:OnSubFailed7732602(arg1)
    print("OnSubFailed7732602")
    this:RecycleAllRes()
end

function Quest77326:OnSubStart7732603(arg1)
    print("OnSubStart7732603")
end

function Quest77326:OnSubFinish7732603(arg1)
    print("OnSubFinish7732603")
end

function Quest77326:OnSubFailed7732603(arg1)
    print("OnSubFailed7732603")
    this:RecycleAllRes()
end

return Quest77326
