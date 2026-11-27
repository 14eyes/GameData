require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77697 = class("Quest77697", QuestActorProxy)
Quest77697.defaultAlias = "Quest77697"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77697:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77697:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7769701"] = self.OnSubStart7769701}
end

function Quest77697:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7769701"] = self.OnSubFinish7769701}
end

function Quest77697:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77697:Start()
    print("Start")
end

function Quest77697:OnDestroy()
    print("OnDestroy")
end

function Quest77697:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77697:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77697:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:SafeDestroyQuestNpc(npcs.Npc7434.alias, 3)
    this:LightNotifyTo(npcs.Npc7435.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7436.alias, 0, true)
    this:RecycleAllRes()
end

function Quest77697:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77697:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77697:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77697:OnSubStart7769701(arg1)
    print("OnSubStart7769701")
    this:NotifyTo(npcs.Npc7435.alias, 1, true)
    this:NotifyTo(npcs.Npc7436.alias, 1, true)
    this:NpcCreateWithNpcTrigger(npcs.Npc7434.id, 0, 5, 7769701)
end

function Quest77697:OnSubFinish7769701(arg1)
    print("OnSubFinish7769701")
    this:LightNotifyTo(npcs.Npc7435.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7436.alias, 0, true)
    this:NpcDestroyImmediately(3, npcs.Npc7434.alias)
end

return Quest77697
