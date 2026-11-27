require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70098 = class("Quest70098", QuestActorProxy)
Quest70098.defaultAlias = "Quest70098"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest70098:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest70098:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7009801"] = self.OnSubStart7009801}
end

function Quest70098:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7009801"] = self.OnSubFinish7009801}
end

function Quest70098:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70098:Start()
    print("Start")
end

function Quest70098:OnDestroy()
    print("OnDestroy")
end

function Quest70098:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70098:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70098:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70098:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70098:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest70098:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest70098:OnSubStart7009801(arg1)
    print("OnSubStart7009801")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc1310.id, 0, 7009801, 40, true)
end

function Quest70098:OnSubFinish7009801(arg1)
    print("OnSubFinish7009801")
    this:NpcDestroyImmediately(20374, npcs.Npc1310.alias)
    actorUtils.ShowContext("InLevelMapSaveTeyvatPage", 13009, "7009801")
end

return Quest70098
