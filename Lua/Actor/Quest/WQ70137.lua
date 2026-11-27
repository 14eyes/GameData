require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70137 = class("Quest70137", QuestActorProxy)
Quest70137.defaultAlias = "Quest70137"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest70137:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest70137:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7013702"] = self.OnSubStart7013702, ["7013701"] = self.OnSubStart7013701}
end

function Quest70137:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7013702"] = self.OnSubFinish7013702, ["7013701"] = self.OnSubFinish7013701}
end

function Quest70137:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70137:Start()
    print("Start")
end

function Quest70137:OnDestroy()
    print("OnDestroy")
end

function Quest70137:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70137:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70137:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:RecycleAllRes()
end

function Quest70137:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70137:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest70137:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest70137:OnSubStart7013702(arg1)
    print("OnSubStart7013702")
    actorUtils.FinishQuestWithParam({false}, {7013702})
end

function Quest70137:OnSubFinish7013702(arg1)
    print("OnSubFinish7013702")
end

function Quest70137:OnSubStart7013701(arg1)
    print("OnSubStart7013701")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1089.id, 0, 7013701, 60, true)
end

function Quest70137:OnSubFinish7013701(arg1)
    print("OnSubFinish7013701")
    this:NpcDestroyImmediately(20374, npcs.Npc1089.alias)
end

return Quest70137
