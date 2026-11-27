require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70131 = class("Quest70131", QuestActorProxy)
Quest70131.defaultAlias = "Quest70131"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest70131:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest70131:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7013101"] = self.OnSubStart7013101}
end

function Quest70131:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7013101"] = self.OnSubFinish7013101}
end

function Quest70131:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70131:Start()
    print("Start")
end

function Quest70131:OnDestroy()
    print("OnDestroy")
end

function Quest70131:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70131:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70131:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70131:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70131:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest70131:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest70131:OnSubStart7013101(arg1)
    print("OnSubStart7013101")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc10211.id, 0, 7013101, 40, true)
end

function Quest70131:OnSubFinish7013101(arg1)
    print("OnSubFinish7013101")
    this:NpcDestroyImmediately(20374, npcs.Npc10211.alias)
    actorUtils.ShowContext("InLevelMapSaveTeyvatPage", 23002, "7013101")
end

return Quest70131
