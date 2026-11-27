require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70135 = class("Quest70135", QuestActorProxy)
Quest70135.defaultAlias = "Quest70135"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest70135:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest70135:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7013501"] = self.OnSubStart7013501}
end

function Quest70135:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7013501"] = self.OnSubFinish7013501}
end

function Quest70135:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70135:Start()
    print("Start")
end

function Quest70135:OnDestroy()
    print("OnDestroy")
end

function Quest70135:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70135:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70135:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70135:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70135:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest70135:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest70135:OnSubStart7013501(arg1)
    print("OnSubStart7013501")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc1078.id, 0, 7013501, 40, true)
end

function Quest70135:OnSubFinish7013501(arg1)
    print("OnSubFinish7013501")
    this:NpcDestroyImmediately(20374, npcs.Npc1078.alias)
    actorUtils.ShowContext("InLevelMapSaveTeyvatPage", 53001, "7013501")
end

return Quest70135
