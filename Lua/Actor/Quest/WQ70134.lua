require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70134 = class("Quest70134", QuestActorProxy)
Quest70134.defaultAlias = "Quest70134"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest70134:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest70134:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7013401"] = self.OnSubStart7013401}
end

function Quest70134:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7013401"] = self.OnSubFinish7013401}
end

function Quest70134:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70134:Start()
    print("Start")
end

function Quest70134:OnDestroy()
    print("OnDestroy")
end

function Quest70134:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70134:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70134:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70134:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70134:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest70134:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest70134:OnSubStart7013401(arg1)
    print("OnSubStart7013401")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc1053.id, 0, 7013401, 20, true)
end

function Quest70134:OnSubFinish7013401(arg1)
    print("OnSubFinish7013401")
    this:NpcDestroyImmediately(20374, npcs.Npc1053.alias)
    actorUtils.ShowContext("InLevelMapSaveTeyvatPage", 43002, "7013401")
end

return Quest70134
