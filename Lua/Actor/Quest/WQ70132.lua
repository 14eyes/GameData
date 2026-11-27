require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70132 = class("Quest70132", QuestActorProxy)
Quest70132.defaultAlias = "Quest70132"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest70132:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest70132:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7013202"] = self.OnSubStart7013202, ["7013201"] = self.OnSubStart7013201}
end

function Quest70132:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7013202"] = self.OnSubFinish7013202, ["7013201"] = self.OnSubFinish7013201}
end

function Quest70132:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70132:Start()
    print("Start")
end

function Quest70132:OnDestroy()
    print("OnDestroy")
end

function Quest70132:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70132:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70132:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70132:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70132:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest70132:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest70132:OnSubStart7013202(arg1)
    print("OnSubStart7013202")
    actorUtils.FinishQuestWithParam({false}, {7013202})
end

function Quest70132:OnSubFinish7013202(arg1)
    print("OnSubFinish7013202")
end

function Quest70132:OnSubStart7013201(arg1)
    print("OnSubStart7013201")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc10211.id, 0, 7013201, 60, true)
end

function Quest70132:OnSubFinish7013201(arg1)
    print("OnSubFinish7013201")
    this:NpcDestroyImmediately(20374, npcs.Npc10211.alias)
end

return Quest70132
