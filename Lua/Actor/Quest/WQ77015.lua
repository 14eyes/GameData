require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77015 = class("Quest77015", QuestActorProxy)
Quest77015.defaultAlias = "Quest77015"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77015:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77015:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7701501"] = self.OnSubStart7701501,
        ["7701502"] = self.OnSubStart7701502,
        ["7701503"] = self.OnSubStart7701503,
        ["7701504"] = self.OnSubStart7701504,
        ["7701505"] = self.OnSubStart7701505,
        ["7701506"] = self.OnSubStart7701506,
        ["7701508"] = self.OnSubStart7701508,
        ["7701509"] = self.OnSubStart7701509,
        ["7701507"] = self.OnSubStart7701507
    }
end

function Quest77015:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7701501"] = self.OnSubFinish7701501,
        ["7701502"] = self.OnSubFinish7701502,
        ["7701503"] = self.OnSubFinish7701503,
        ["7701504"] = self.OnSubFinish7701504,
        ["7701505"] = self.OnSubFinish7701505,
        ["7701506"] = self.OnSubFinish7701506,
        ["7701508"] = self.OnSubFinish7701508,
        ["7701509"] = self.OnSubFinish7701509,
        ["7701507"] = self.OnSubFinish7701507
    }
end

function Quest77015:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7701502"] = self.OnSubFailed7701502,
        ["7701504"] = self.OnSubFailed7701504,
        ["7701506"] = self.OnSubFailed7701506,
        ["7701509"] = self.OnSubFailed7701509
    }
end

function Quest77015:Start()
    print("Start")
end

function Quest77015:OnDestroy()
    print("OnDestroy")
end

function Quest77015:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77015:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77015:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77015:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77015:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77015:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77015:OnSubStart7701501(arg1)
    print("OnSubStart7701501")
end

function Quest77015:OnSubFinish7701501(arg1)
    print("OnSubFinish7701501")
end

function Quest77015:OnSubStart7701502(arg1)
    print("OnSubStart7701502")
end

function Quest77015:OnSubFinish7701502(arg1)
    print("OnSubFinish7701502")
end

function Quest77015:OnSubFailed7701502(arg1)
    print("OnSubFailed7701502")
    this:RecycleAllRes()
end

function Quest77015:OnSubStart7701503(arg1)
    print("OnSubStart7701503")
    this:CreateQuestNpc(arg1, npcs.Npc3630.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc22904.id, 0, 50, 7701503)
end

function Quest77015:OnSubFinish7701503(arg1)
    print("OnSubFinish7701503")
    this:NpcDestroyImmediately(3, npcs.Npc3630.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22904.alias)
end

function Quest77015:OnSubStart7701504(arg1)
    print("OnSubStart7701504")
end

function Quest77015:OnSubFinish7701504(arg1)
    print("OnSubFinish7701504")
end

function Quest77015:OnSubFailed7701504(arg1)
    print("OnSubFailed7701504")
    this:RecycleAllRes()
end

function Quest77015:OnSubStart7701505(arg1)
    print("OnSubStart7701505")
    this:CreateQuestNpc(arg1, npcs.Npc3630.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc22904.id, 0, 50, 7701505)
end

function Quest77015:OnSubFinish7701505(arg1)
    print("OnSubFinish7701505")
    this:NpcDestroyImmediately(3, npcs.Npc3630.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22904.alias)
    this:TransmitPlayerById(arg1, 1, nil, nil, nil)
end

function Quest77015:OnSubStart7701506(arg1)
    print("OnSubStart7701506")
end

function Quest77015:OnSubFinish7701506(arg1)
    print("OnSubFinish7701506")
end

function Quest77015:OnSubFailed7701506(arg1)
    print("OnSubFailed7701506")
    this:RecycleAllRes()
end

function Quest77015:OnSubStart7701508(arg1)
    print("OnSubStart7701508")
    this:CreateQuestNpc(arg1, npcs.Npc3630.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc22904.id, 0, 50, 7701508)
end

function Quest77015:OnSubFinish7701508(arg1)
    print("OnSubFinish7701508")
    this:NpcDestroyImmediately(3, npcs.Npc3630.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22904.alias)
end

function Quest77015:OnSubStart7701509(arg1)
    print("OnSubStart7701509")
end

function Quest77015:OnSubFinish7701509(arg1)
    print("OnSubFinish7701509")
end

function Quest77015:OnSubFailed7701509(arg1)
    print("OnSubFailed7701509")
    this:RecycleAllRes()
end

function Quest77015:OnSubStart7701507(arg1)
    print("OnSubStart7701507")
    this:CreateQuestNpc(arg1, npcs.Npc3630.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc22904.id, 0, 50, 7701507)
end

function Quest77015:OnSubFinish7701507(arg1)
    print("OnSubFinish7701507")
    this:NpcDestroyImmediately(3, npcs.Npc3630.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22904.alias)
end

return Quest77015
