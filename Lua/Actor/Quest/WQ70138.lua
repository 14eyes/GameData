require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70138 = class("Quest70138", QuestActorProxy)
Quest70138.defaultAlias = "Quest70138"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest70138:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest70138:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7013801"] = self.OnSubStart7013801}
end

function Quest70138:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7013801"] = self.OnSubFinish7013801}
end

function Quest70138:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70138:Start()
    print("Start")
end

function Quest70138:OnDestroy()
    print("OnDestroy")
end

function Quest70138:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70138:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70138:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70138:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70138:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest70138:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest70138:OnSubStart7013801(arg1)
    print("OnSubStart7013801")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc1315.id, 0, 7013801, 40, true)
end

function Quest70138:OnSubFinish7013801(arg1)
    print("OnSubFinish7013801")
    this:NpcDestroyImmediately(20374, npcs.Npc1315.alias)
    actorUtils.ShowContext("InLevelMapSaveTeyvatPage", 73001, "7013801")
end

return Quest70138
