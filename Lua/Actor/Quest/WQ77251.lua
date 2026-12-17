require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77251 = class("Quest77251", QuestActorProxy)
Quest77251.defaultAlias = "Quest77251"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77251:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77251:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7725101"] = self.OnSubStart7725101}
end

function Quest77251:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7725101"] = self.OnSubFinish7725101}
end

function Quest77251:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77251:Start()
    print("Start")
end

function Quest77251:OnDestroy()
    print("OnDestroy")
end

function Quest77251:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77251:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77251:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77251:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77251:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77251:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77251:OnSubStart7725101(arg1)
    print("OnSubStart7725101")
    this:AfterInterCall(function(arg1)
        if this.uActor == nil then
            return
        end

        this:AfterMainPageActiveSafeCall(function(arg1)
            if this.uActor == nil then
                return
            end

            this:NpcCreateWithNpcTriggerAndBlackscreen(7725101, 0, 15, 1, npcs.Npc1338.id)
        end, true)
    end)
end

function Quest77251:OnSubFinish7725101(arg1)
    print("OnSubFinish7725101")
    this:NpcDestroyImmediately(1164, npcs.Npc1338.alias)
end

return Quest77251
