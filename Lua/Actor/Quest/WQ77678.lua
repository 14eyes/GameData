require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77678 = class("Quest77678", QuestActorProxy)
Quest77678.defaultAlias = "Quest77678"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77678:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77678:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7767801"] = self.OnSubStart7767801}
end

function Quest77678:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7767801"] = self.OnSubFinish7767801}
end

function Quest77678:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77678:Start()
    print("Start")
end

function Quest77678:OnDestroy()
    print("OnDestroy")
end

function Quest77678:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77678:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77678:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77678:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77678:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77678:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77678:OnSubStart7767801(arg1)
    print("OnSubStart7767801")
    this:ActionSafeCall(function(arg1)
        this:AfterMainPageActiveSafeCall(function(arg1)
            this:NpcCreateWithNpcTriggerAndBlackscreen(7767801, 0, 20, 1, npcs.Npc1333.id)
        end, true)
    end)
end

function Quest77678:OnSubFinish7767801(arg1)
    print("OnSubFinish7767801")
    this:NpcDestroyImmediately(3, npcs.Npc1333.alias)
end

return Quest77678
