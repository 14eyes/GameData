require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77323 = class("Quest77323", QuestActorProxy)
Quest77323.defaultAlias = "Quest77323"
local clientData
local this
local mainID
local actorAlias

function Quest77323:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest77323:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7732301"] = self.OnSubStart7732301,
        ["7732302"] = self.OnSubStart7732302,
        ["7732303"] = self.OnSubStart7732303,
        ["7732304"] = self.OnSubStart7732304,
        ["7732305"] = self.OnSubStart7732305,
        ["7732306"] = self.OnSubStart7732306
    }
end

function Quest77323:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7732301"] = self.OnSubFinish7732301,
        ["7732302"] = self.OnSubFinish7732302,
        ["7732303"] = self.OnSubFinish7732303,
        ["7732304"] = self.OnSubFinish7732304,
        ["7732305"] = self.OnSubFinish7732305,
        ["7732306"] = self.OnSubFinish7732306
    }
end

function Quest77323:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77323:Start()
    print("Start")
end

function Quest77323:OnDestroy()
    print("OnDestroy")
end

function Quest77323:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77323:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77323:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77323:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77323:OnSubStart7732301(arg1)
    print("OnSubStart7732301")
end

function Quest77323:OnSubFinish7732301(arg1)
    print("OnSubFinish7732301")
end

function Quest77323:OnSubStart7732302(arg1)
    print("OnSubStart7732302")
end

function Quest77323:OnSubFinish7732302(arg1)
    print("OnSubFinish7732302")
end

function Quest77323:OnSubStart7732303(arg1)
    print("OnSubStart7732303")
end

function Quest77323:OnSubFinish7732303(arg1)
    print("OnSubFinish7732303")
end

function Quest77323:OnSubStart7732304(arg1)
    print("OnSubStart7732304")
end

function Quest77323:OnSubFinish7732304(arg1)
    print("OnSubFinish7732304")
end

function Quest77323:OnSubStart7732305(arg1)
    print("OnSubStart7732305")
end

function Quest77323:OnSubFinish7732305(arg1)
    print("OnSubFinish7732305")
end

function Quest77323:OnSubStart7732306(arg1)
    print("OnSubStart7732306")
    actorUtils.FinishQuestWithParam({false}, {7732306})
end

function Quest77323:OnSubFinish7732306(arg1)
    print("OnSubFinish7732306")
end

return Quest77323
