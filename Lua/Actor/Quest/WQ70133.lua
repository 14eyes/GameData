require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70133 = class("Quest70133", QuestActorProxy)
Quest70133.defaultAlias = "Quest70133"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest70133:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest70133:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7013301"] = self.OnSubStart7013301}
end

function Quest70133:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7013301"] = self.OnSubFinish7013301}
end

function Quest70133:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70133:Start()
    print("Start")
end

function Quest70133:OnDestroy()
    print("OnDestroy")
end

function Quest70133:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70133:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70133:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70133:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70133:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
    local n = 0.5
    if not arg6 then
        if not needLightUp then
            goto lbl_8
        end
    end

    n = 0
    ::lbl_8::
    this:CreateQuestNpcWithTriggerBlackEx("Q" .. arg4 .. "N" .. arg2 .. "Trigger", arg4, arg2, arg3, arg5, n, arg1, 0.5, 2)
end

function Quest70133:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest70133:OnSubStart7013301(arg1)
    print("OnSubStart7013301")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc1034.id, 0, 7013301, 40, true)
end

function Quest70133:OnSubFinish7013301(arg1)
    print("OnSubFinish7013301")
    this:NpcDestroyImmediately(20374, npcs.Npc1034.alias)
    actorUtils.ShowContext("InLevelMapSaveTeyvatPage", 33002, "7013301")
end

return Quest70133
