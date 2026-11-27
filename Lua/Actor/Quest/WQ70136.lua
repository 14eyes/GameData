require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70136 = class("Quest70136", QuestActorProxy)
Quest70136.defaultAlias = "Quest70136"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest70136:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest70136:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7013601"] = self.OnSubStart7013601}
end

function Quest70136:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7013601"] = self.OnSubFinish7013601}
end

function Quest70136:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70136:Start()
    print("Start")
end

function Quest70136:OnDestroy()
    print("OnDestroy")
end

function Quest70136:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70136:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70136:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70136:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70136:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest70136:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest70136:OnSubStart7013601(arg1)
    print("OnSubStart7013601")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc1089.id, 0, 7013601, 40, true)
end

function Quest70136:OnSubFinish7013601(arg1)
    print("OnSubFinish7013601")
    this:NpcDestroyImmediately(20374, npcs.Npc1089.alias)
    actorUtils.ShowContext("InLevelMapSaveTeyvatPage", 63002, "7013601")
end

return Quest70136
