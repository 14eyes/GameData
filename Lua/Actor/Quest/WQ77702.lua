require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77702 = class("Quest77702", QuestActorProxy)
Quest77702.defaultAlias = "Quest77702"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77702:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77702:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7770201"] = self.OnSubStart7770201}
end

function Quest77702:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7770201"] = self.OnSubFinish7770201}
end

function Quest77702:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77702:Start()
    print("Start")
end

function Quest77702:OnDestroy()
    print("OnDestroy")
end

function Quest77702:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77702:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77702:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q7770201N31725Trigger")
    this:SafeDestroyQuestNpc(npcs.Npc31725.alias, 3)
    this:RecycleAllRes()
end

function Quest77702:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77702:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77702:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77702:OnSubStart7770201(arg1)
    print("OnSubStart7770201")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7770201, 0, 10, 2, npcs.Npc31725.id)
end

function Quest77702:OnSubFinish7770201(arg1)
    print("OnSubFinish7770201")
    this:NpcDestroyImmediately(3, npcs.Npc31725.alias)
end

return Quest77702
