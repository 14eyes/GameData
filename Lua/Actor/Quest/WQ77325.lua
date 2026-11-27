require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77325 = class("Quest77325", QuestActorProxy)
Quest77325.defaultAlias = "Quest77325"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77325:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77325:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7732501"] = self.OnSubStart7732501}
end

function Quest77325:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7732501"] = self.OnSubFinish7732501}
end

function Quest77325:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77325:Start()
    print("Start")
end

function Quest77325:OnDestroy()
    print("OnDestroy")
end

function Quest77325:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77325:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77325:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77325:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77325:OnSubStart7732501(arg1)
    print("OnSubStart7732501")
    this:CreateQuestNpc(arg1, npcs.Npc22534.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22534.alias, 77325):DoFreeStyle(1060, true, nil, true, true, false, false)
end

function Quest77325:OnSubFinish7732501(arg1)
    print("OnSubFinish7732501")
end

return Quest77325
