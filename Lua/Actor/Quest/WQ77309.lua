require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77309 = class("Quest77309", QuestActorProxy)
Quest77309.defaultAlias = "Quest77309"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77309:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77309:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7730901"] = self.OnSubStart7730901,
        ["7730902"] = self.OnSubStart7730902,
        ["7730903"] = self.OnSubStart7730903
    }
end

function Quest77309:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7730901"] = self.OnSubFinish7730901,
        ["7730902"] = self.OnSubFinish7730902,
        ["7730903"] = self.OnSubFinish7730903
    }
end

function Quest77309:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7730902"] = self.OnSubFailed7730902}
end

function Quest77309:Start()
    print("Start")
end

function Quest77309:OnDestroy()
    print("OnDestroy")
end

function Quest77309:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77309:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77309:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77309:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77309:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77309:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77309:OnSubStart7730901(arg1)
    print("OnSubStart7730901")
end

function Quest77309:OnSubFinish7730901(arg1)
    print("OnSubFinish7730901")
end

function Quest77309:OnSubStart7730902(arg1)
    print("OnSubStart7730902")
end

function Quest77309:OnSubFinish7730902(arg1)
    print("OnSubFinish7730902")
end

function Quest77309:OnSubFailed7730902(arg1)
    print("OnSubFailed7730902")
    this:RecycleAllRes()
end

function Quest77309:OnSubStart7730903(arg1)
    print("OnSubStart7730903")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7730903, 0, 25, 0, npcs.Paimon.id)
end

function Quest77309:OnSubFinish7730903(arg1)
    print("OnSubFinish7730903")
    this:NpcDestroyImmediately(3, npcs.Paimon.alias)
end

return Quest77309
