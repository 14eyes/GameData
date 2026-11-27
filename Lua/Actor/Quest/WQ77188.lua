require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77188 = class("Quest77188", QuestActorProxy)
Quest77188.defaultAlias = "Quest77188"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77188:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77188:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7718801"] = self.OnSubStart7718801}
end

function Quest77188:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7718801"] = self.OnSubFinish7718801}
end

function Quest77188:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77188:Start()
    print("Start")
end

function Quest77188:OnDestroy()
    print("OnDestroy")
end

function Quest77188:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77188:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77188:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:SafeDestroyQuestNpc(npcs.Npc31172.alias, 3)
    this:RecycleAllRes()
end

function Quest77188:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77188:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77188:OnSubStart7718801(arg1)
    print("OnSubStart7718801")
    this:CreateQuestNpc(arg1, npcs.Npc31172.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc31172.alias, 77188):DoFreeStyle(1190, true, nil, true, true, false, false)
end

function Quest77188:OnSubFinish7718801(arg1)
    print("OnSubFinish7718801")
    this:NpcDestroyImmediately(3, npcs.Npc31172.alias)
end

return Quest77188
