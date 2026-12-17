require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70171 = class("Quest70171", QuestActorProxy)
Quest70171.defaultAlias = "Quest70171"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest70171:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest70171:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7017101"] = self.OnSubStart7017101,
        ["7017102"] = self.OnSubStart7017102,
        ["7017103"] = self.OnSubStart7017103,
        ["7017104"] = self.OnSubStart7017104
    }
end

function Quest70171:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7017101"] = self.OnSubFinish7017101,
        ["7017102"] = self.OnSubFinish7017102,
        ["7017103"] = self.OnSubFinish7017103,
        ["7017104"] = self.OnSubFinish7017104
    }
end

function Quest70171:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70171:Start()
    print("Start")
end

function Quest70171:OnDestroy()
    print("OnDestroy")
end

function Quest70171:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70171:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70171:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70171:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70171:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 7017101 then
        this:SetQuestVarByMainId(1, 1)
    end

    if arg1 == 7017102 then
        this:SetQuestVarByMainId(1, 2)
    end

    if arg1 == 7017103 then
        this:SetQuestVarByMainId(1, 3)
    end
end

function Quest70171:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest70171:OnSubStart7017101(arg1)
    print("OnSubStart7017101")
    this:CreateQuestNpc(arg1, npcs.Npc17836.id, 0, false, 0)
end

function Quest70171:OnSubFinish7017101(arg1)
    print("OnSubFinish7017101")
    this:NpcDestroyImmediately(1004, npcs.Npc17836.alias)
end

function Quest70171:OnSubStart7017102(arg1)
    print("OnSubStart7017102")
end

function Quest70171:OnSubFinish7017102(arg1)
    print("OnSubFinish7017102")
end

function Quest70171:OnSubStart7017103(arg1)
    print("OnSubStart7017103")
end

function Quest70171:OnSubFinish7017103(arg1)
    print("OnSubFinish7017103")
end

function Quest70171:OnSubStart7017104(arg1)
    print("OnSubStart7017104")
end

function Quest70171:OnSubFinish7017104(arg1)
    print("OnSubFinish7017104")
end

return Quest70171
