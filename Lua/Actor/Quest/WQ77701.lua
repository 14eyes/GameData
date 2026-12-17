require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77701 = class("Quest77701", QuestActorProxy)
Quest77701.defaultAlias = "Quest77701"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77701:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77701:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7770101"] = self.OnSubStart7770101, ["7770102"] = self.OnSubStart7770102}
end

function Quest77701:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7770101"] = self.OnSubFinish7770101, ["7770102"] = self.OnSubFinish7770102}
end

function Quest77701:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77701:Start()
    print("Start")
end

function Quest77701:OnDestroy()
    print("OnDestroy")
end

function Quest77701:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77701:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77701:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q7770101N17837Trigger")
    this:DestroyNpcTrigger("Q7770102N31725Trigger")
    this:SafeDestroyQuestNpc(npcs.Npc17837.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc31725.alias, 3)
    this:RecycleAllRes()
end

function Quest77701:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77701:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77701:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77701:OnSubStart7770101(arg1)
    print("OnSubStart7770101")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7770101, 0, 10, 2, npcs.Npc17837.id)
end

function Quest77701:OnSubFinish7770101(arg1)
    print("OnSubFinish7770101")
    this:NpcDestroyImmediately(3, npcs.Npc17837.alias)
    this:TransmitPlayerByQuestId(7770101, 1, nil, nil, datas.TransmitData)
end

function Quest77701:OnSubStart7770102(arg1)
    print("OnSubStart7770102")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7770102, 0, 10, 2, npcs.Npc31725.id)
end

function Quest77701:OnSubFinish7770102(arg1)
    print("OnSubFinish7770102")
    this:NpcDestroyImmediately(3, npcs.Npc31725.alias)
end

return Quest77701
