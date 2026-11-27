require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77699 = class("Quest77699", QuestActorProxy)
Quest77699.defaultAlias = "Quest77699"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77699:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77699:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7769901"] = self.OnSubStart7769901}
end

function Quest77699:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7769901"] = self.OnSubFinish7769901}
end

function Quest77699:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77699:Start()
    print("Start")
end

function Quest77699:OnDestroy()
    print("OnDestroy")
end

function Quest77699:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77699:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77699:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:SafeDestroyQuestNpc(npcs.Npc31172.alias, 3)
    this:RecycleAllRes()
end

function Quest77699:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77699:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77699:OnSubStart7769901(arg1)
    print("OnSubStart7769901")
    this:CreateQuestNpc(arg1, npcs.Npc31172.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc31172.alias, 77699):DoFreeStyle(1230, true, nil, true, true, false, false)
end

function Quest77699:OnSubFinish7769901(arg1)
    print("OnSubFinish7769901")
    this:NpcDestroyImmediately(3, npcs.Npc31172.alias)
end

return Quest77699
