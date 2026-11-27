require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77319 = class("Quest77319", QuestActorProxy)
Quest77319.defaultAlias = "Quest77319"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77319:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77319:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7731901"] = self.OnSubStart7731901,
        ["7731902"] = self.OnSubStart7731902,
        ["7731903"] = self.OnSubStart7731903
    }
end

function Quest77319:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7731901"] = self.OnSubFinish7731901,
        ["7731902"] = self.OnSubFinish7731902,
        ["7731903"] = self.OnSubFinish7731903
    }
end

function Quest77319:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7731903"] = self.OnSubFailed7731903}
end

function Quest77319:Start()
    print("Start")
end

function Quest77319:OnDestroy()
    print("OnDestroy")
end

function Quest77319:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77319:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77319:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77319:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77319:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77319:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77319:OnSubStart7731901(arg1)
    print("OnSubStart7731901")
    this:CreateQuestNpc(arg1, npcs.Npc22993.id, 0, false, 0)
end

function Quest77319:OnSubFinish7731901(arg1)
    print("OnSubFinish7731901")
end

function Quest77319:OnSubStart7731902(arg1)
    print("OnSubStart7731902")
end

function Quest77319:OnSubFinish7731902(arg1)
    print("OnSubFinish7731902")
end

function Quest77319:OnSubStart7731903(arg1)
    print("OnSubStart7731903")
    this:NpcCreateWithNpcTrigger(npcs.Npc22993.id, 0, 5, 7731903)
end

function Quest77319:OnSubFinish7731903(arg1)
    print("OnSubFinish7731903")
    this:NpcDestroyImmediately(3, npcs.Npc22993.alias)
end

function Quest77319:OnSubFailed7731903(arg1)
    print("OnSubFailed7731903")
    this:RecycleAllRes()
end

return Quest77319
