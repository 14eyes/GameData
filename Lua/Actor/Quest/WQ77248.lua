require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77248 = class("Quest77248", QuestActorProxy)
Quest77248.defaultAlias = "Quest77248"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77248:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77248:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7724801"] = self.OnSubStart7724801,
        ["7724802"] = self.OnSubStart7724802,
        ["7724809"] = self.OnSubStart7724809,
        ["7724803"] = self.OnSubStart7724803,
        ["7724804"] = self.OnSubStart7724804,
        ["7724805"] = self.OnSubStart7724805,
        ["7724806"] = self.OnSubStart7724806,
        ["7724808"] = self.OnSubStart7724808,
        ["7724807"] = self.OnSubStart7724807
    }
end

function Quest77248:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7724801"] = self.OnSubFinish7724801,
        ["7724802"] = self.OnSubFinish7724802,
        ["7724809"] = self.OnSubFinish7724809,
        ["7724803"] = self.OnSubFinish7724803,
        ["7724804"] = self.OnSubFinish7724804,
        ["7724805"] = self.OnSubFinish7724805,
        ["7724806"] = self.OnSubFinish7724806,
        ["7724808"] = self.OnSubFinish7724808,
        ["7724807"] = self.OnSubFinish7724807
    }
end

function Quest77248:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77248:Start()
    print("Start")
end

function Quest77248:OnDestroy()
    print("OnDestroy")
end

function Quest77248:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77248:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77248:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77248:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7724802Trigger", 77248)
    this:ActorDestroy("Q7724804Trigger", 77248)
    this:ActorDestroy("Q7724804Trigger_1", 77248)
    this:ActorDestroy("Q7724804Trigger_2", 77248)
    this:ActorDestroy("Q7724809Trigger", 77248)
end

function Quest77248:ActorDestroy(arg1, arg2)
    if arg2 == nil or arg2 == 0 then
        local actor = actorMgr:GetActor(arg1)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    else
        local str = arg1 .. tostring(arg2)
        local actor = actorMgr:GetActor(str)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    end
end

function Quest77248:CallDelayNpcCreateWithNpcTriggerAndBlack(arg1, arg2, arg3, arg4, arg5)
    this:CallDelayByQuest("Q" .. arg1 .. "N" .. arg5 .. "CallDelay", 2, function(arg1_2)
        this:CreateQuestNpcWithTriggerBlackEx("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, 0.5, arg4, 0.5, 2)
    end)
end

function Quest77248:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77248:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77248:OnSubStart7724801(arg1)
    print("OnSubStart7724801")
    this:CreateQuestNpc(arg1, npcs.Npc22441.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22441.alias, 77248):DoFreeStyle(1120, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22442.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22442.alias, 77248):DoFreeStyle(1171, true, nil, true, true, false, false)
end

function Quest77248:OnSubFinish7724801(arg1)
    print("OnSubFinish7724801")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22442.alias)
end

function Quest77248:OnSubStart7724802(arg1)
    print("OnSubStart7724802")
    this:CallDelayNpcCreateWithNpcTriggerAndBlack(7724802, 0, 5, 0, npcs.Npc22441.id)
    actorMgr:CreateActorWithPos("Q7724802Trigger", "Actor/Gadget/Q7724802Trigger", 70900002, 0, points._Q7724802TriggerPoint_.pos, points._Q7724802TriggerPoint_.rot, true, false, 3, nil, 0, 77248)
end

function Quest77248:OnSubFinish7724802(arg1)
    print("OnSubFinish7724802")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
    this:TransmitPlayerById(arg1, 6, nil, nil, nil)
end

function Quest77248:OnSubStart7724809(arg1)
    print("OnSubStart7724809")
    actorMgr:CreateActorWithPos("Q7724809Trigger", "Actor/Gadget/Q7724809Trigger", 70900002, 0, points._Q7724809TriggerPoint_.pos, points._Q7724809TriggerPoint_.rot, true, false, 3, nil, 0, 77248)
end

function Quest77248:OnSubFinish7724809(arg1)
    print("OnSubFinish7724809")
end

function Quest77248:OnSubStart7724803(arg1)
    print("OnSubStart7724803")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7724803, 0, 5, 0, npcs.Npc22441.id)
end

function Quest77248:OnSubFinish7724803(arg1)
    print("OnSubFinish7724803")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
end

function Quest77248:OnSubStart7724804(arg1)
    print("OnSubStart7724804")
    this:CreateQuestNpc(arg1, npcs.Npc22529.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22530.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22968.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22969.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22970.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22971.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7724804Trigger", "Actor/Gadget/Q7724804Trigger", 70900002, 0, points._Q7724804TriggerPoint_.pos, points._Q7724804TriggerPoint_.rot, true, false, 3, nil, 0, 77248)
    actorMgr:CreateActorWithPos("Q7724804Trigger_1", "Actor/Gadget/Q7724804Trigger_1", 70900002, 0, points._Q7724804Trigger_1Point_.pos, points._Q7724804Trigger_1Point_.rot, true, false, 3, nil, 0, 77248)
    actorMgr:CreateActorWithPos("Q7724804Trigger_2", "Actor/Gadget/Q7724804Trigger_2", 70900002, 0, points._Q7724804Trigger_2Point_.pos, points._Q7724804Trigger_2Point_.rot, true, false, 3, nil, 0, 77248)
end

function Quest77248:OnSubFinish7724804(arg1)
    print("OnSubFinish7724804")
    this:DeployStoryByQuest(147724804)
    this:QuestNarratorTask(datas.NarratorWithId_7713422, nil)
end

function Quest77248:OnSubStart7724805(arg1)
    print("OnSubStart7724805")
    this:CreateQuestNpc(arg1, npcs.Npc22441.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22441.alias, 77248):DoFreeStyle(1050, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22440.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22440.alias, 77248):DoFreeStyle(1140, true, nil, true, true, false, false)
    this:NpcCreateWithNpcTriggerAndBlackscreen(7724805, 0, 20, 0, npcs.Npc22904.id)
    this:CreateQuestNpc(arg1, npcs.Npc22970.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22971.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22968.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22969.id, 0, false, 0)
end

function Quest77248:OnSubFinish7724805(arg1)
    print("OnSubFinish7724805")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22440.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22904.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22970.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22971.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22529.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22530.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22968.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22969.alias)
end

function Quest77248:OnSubStart7724806(arg1)
    print("OnSubStart7724806")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7724806, 0, 10, 0, npcs.Npc22441.id)
end

function Quest77248:OnSubFinish7724806(arg1)
    print("OnSubFinish7724806")
end

function Quest77248:OnSubStart7724808(arg1)
    print("OnSubStart7724808")
    this:PlayCutsceneIndex(7724806, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7724808})
    end, nil, nil, false)
end

function Quest77248:OnSubFinish7724808(arg1)
    print("OnSubFinish7724808")
end

function Quest77248:OnSubStart7724807(arg1)
    print("OnSubStart7724807")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7724807, 0, 10, 0, npcs.Npc22441.id)
end

function Quest77248:OnSubFinish7724807(arg1)
    print("OnSubFinish7724807")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
end

return Quest77248
