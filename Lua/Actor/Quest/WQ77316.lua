require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77316 = class("Quest77316", QuestActorProxy)
Quest77316.defaultAlias = "Quest77316"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77316:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77316:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7731601"] = self.OnSubStart7731601,
        ["7731605"] = self.OnSubStart7731605,
        ["7731608"] = self.OnSubStart7731608,
        ["7731602"] = self.OnSubStart7731602,
        ["7731606"] = self.OnSubStart7731606,
        ["7731609"] = self.OnSubStart7731609,
        ["7731603"] = self.OnSubStart7731603,
        ["7731607"] = self.OnSubStart7731607,
        ["7731610"] = self.OnSubStart7731610,
        ["7731604"] = self.OnSubStart7731604,
        ["7731611"] = self.OnSubStart7731611
    }
end

function Quest77316:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7731601"] = self.OnSubFinish7731601,
        ["7731605"] = self.OnSubFinish7731605,
        ["7731608"] = self.OnSubFinish7731608,
        ["7731602"] = self.OnSubFinish7731602,
        ["7731606"] = self.OnSubFinish7731606,
        ["7731609"] = self.OnSubFinish7731609,
        ["7731603"] = self.OnSubFinish7731603,
        ["7731607"] = self.OnSubFinish7731607,
        ["7731610"] = self.OnSubFinish7731610,
        ["7731604"] = self.OnSubFinish7731604,
        ["7731611"] = self.OnSubFinish7731611
    }
end

function Quest77316:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7731605"] = self.OnSubFailed7731605,
        ["7731608"] = self.OnSubFailed7731608,
        ["7731602"] = self.OnSubFailed7731602,
        ["7731609"] = self.OnSubFailed7731609,
        ["7731610"] = self.OnSubFailed7731610
    }
end

function Quest77316:Start()
    print("Start")
end

function Quest77316:OnDestroy()
    print("OnDestroy")
end

function Quest77316:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77316:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77316:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77316:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77316:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77316:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77316:OnSubStart7731601(arg1)
    print("OnSubStart7731601")
    this:CreateQuestNpc(arg1, npcs.Npc3800.id, 0, false, 0)
end

function Quest77316:OnSubFinish7731601(arg1)
    print("OnSubFinish7731601")
    this:NpcDestroyImmediately(3, npcs.Npc3800.alias)
end

function Quest77316:OnSubStart7731605(arg1)
    print("OnSubStart7731605")
    this:CreateQuestNpc(arg1, npcs.Npc3800.id, 0, false, 0)
end

function Quest77316:OnSubFinish7731605(arg1)
    print("OnSubFinish7731605")
    this:NpcDestroyImmediately(3, npcs.Npc3800.alias)
end

function Quest77316:OnSubFailed7731605(arg1)
    print("OnSubFailed7731605")
    this:RecycleAllRes()
end

function Quest77316:OnSubStart7731608(arg1)
    print("OnSubStart7731608")
end

function Quest77316:OnSubFinish7731608(arg1)
    print("OnSubFinish7731608")
    this:NpcDestroyImmediately(3, npcs.Npc3800.alias)
end

function Quest77316:OnSubFailed7731608(arg1)
    print("OnSubFailed7731608")
    this:RecycleAllRes()
end

function Quest77316:OnSubStart7731602(arg1)
    print("OnSubStart7731602")
    this:NpcCreateWithNpcTrigger(npcs.Npc3800.id, 0, 5, 7731602)
end

function Quest77316:OnSubFinish7731602(arg1)
    print("OnSubFinish7731602")
end

function Quest77316:OnSubFailed7731602(arg1)
    print("OnSubFailed7731602")
    this:RecycleAllRes()
end

function Quest77316:OnSubStart7731606(arg1)
    print("OnSubStart7731606")
    this:CreateQuestNpc(arg1, npcs.Npc3800.id, 0, false, 0)
end

function Quest77316:OnSubFinish7731606(arg1)
    print("OnSubFinish7731606")
    this:NpcDestroyImmediately(3, npcs.Npc3800.alias)
end

function Quest77316:OnSubStart7731609(arg1)
    print("OnSubStart7731609")
end

function Quest77316:OnSubFinish7731609(arg1)
    print("OnSubFinish7731609")
    this:NpcDestroyImmediately(3, npcs.Npc3800.alias)
end

function Quest77316:OnSubFailed7731609(arg1)
    print("OnSubFailed7731609")
    this:RecycleAllRes()
end

function Quest77316:OnSubStart7731603(arg1)
    print("OnSubStart7731603")
    this:NpcCreateWithNpcTrigger(npcs.Npc3800.id, 0, 5, 7731603)
end

function Quest77316:OnSubFinish7731603(arg1)
    print("OnSubFinish7731603")
end

function Quest77316:OnSubStart7731607(arg1)
    print("OnSubStart7731607")
    this:CreateQuestNpc(arg1, npcs.Npc3800.id, 0, false, 0)
end

function Quest77316:OnSubFinish7731607(arg1)
    print("OnSubFinish7731607")
    this:NpcDestroyImmediately(3, npcs.Npc3800.alias)
end

function Quest77316:OnSubStart7731610(arg1)
    print("OnSubStart7731610")
end

function Quest77316:OnSubFinish7731610(arg1)
    print("OnSubFinish7731610")
    this:NpcDestroyImmediately(3, npcs.Npc3800.alias)
end

function Quest77316:OnSubFailed7731610(arg1)
    print("OnSubFailed7731610")
    this:RecycleAllRes()
end

function Quest77316:OnSubStart7731604(arg1)
    print("OnSubStart7731604")
    this:NpcCreateWithNpcTrigger(npcs.Npc3800.id, 0, 5, 7731604)
end

function Quest77316:OnSubFinish7731604(arg1)
    print("OnSubFinish7731604")
end

function Quest77316:OnSubStart7731611(arg1)
    print("OnSubStart7731611")
    this:CreateQuestNpc(arg1, npcs.Npc3800.id, 0, false, 0)
end

function Quest77316:OnSubFinish7731611(arg1)
    print("OnSubFinish7731611")
end

return Quest77316
