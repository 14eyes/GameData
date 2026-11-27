require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77318 = class("Quest77318", QuestActorProxy)
Quest77318.defaultAlias = "Quest77318"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77318:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77318:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7731801"] = self.OnSubStart7731801,
        ["7731802"] = self.OnSubStart7731802,
        ["7731899"] = self.OnSubStart7731899,
        ["7731888"] = self.OnSubStart7731888
    }
end

function Quest77318:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7731801"] = self.OnSubFinish7731801,
        ["7731802"] = self.OnSubFinish7731802,
        ["7731899"] = self.OnSubFinish7731899,
        ["7731888"] = self.OnSubFinish7731888
    }
end

function Quest77318:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77318:Start()
    print("Start")
end

function Quest77318:OnDestroy()
    print("OnDestroy")
end

function Quest77318:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77318:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77318:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77318:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77318:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77318:OnSubStart7731801(arg1)
    print("OnSubStart7731801")
end

function Quest77318:OnSubFinish7731801(arg1)
    print("OnSubFinish7731801")
end

function Quest77318:OnSubStart7731802(arg1)
    print("OnSubStart7731802")
end

function Quest77318:OnSubFinish7731802(arg1)
    print("OnSubFinish7731802")
end

function Quest77318:OnSubStart7731899(arg1)
    print("OnSubStart7731899")
    this:CreateQuestNpc(arg1, npcs.Npc22449.id, 0, false, 0)
end

function Quest77318:OnSubFinish7731899(arg1)
    print("OnSubFinish7731899")
    this:NpcDestroyImmediately(3, npcs.Npc22449.alias)
end

function Quest77318:OnSubStart7731888(arg1)
    print("OnSubStart7731888")
end

function Quest77318:OnSubFinish7731888(arg1)
    print("OnSubFinish7731888")
end

return Quest77318
