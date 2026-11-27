require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77146 = class("Quest77146", QuestActorProxy)
Quest77146.defaultAlias = "Quest77146"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77146:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77146:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7714601"] = self.OnSubStart7714601,
        ["7714603"] = self.OnSubStart7714603,
        ["7714629"] = self.OnSubStart7714629,
        ["7714604"] = self.OnSubStart7714604,
        ["7714615"] = self.OnSubStart7714615,
        ["7714605"] = self.OnSubStart7714605,
        ["7714607"] = self.OnSubStart7714607,
        ["7714608"] = self.OnSubStart7714608,
        ["7714609"] = self.OnSubStart7714609,
        ["7714612"] = self.OnSubStart7714612,
        ["7714610"] = self.OnSubStart7714610,
        ["7714613"] = self.OnSubStart7714613,
        ["7714606"] = self.OnSubStart7714606,
        ["7714611"] = self.OnSubStart7714611,
        ["7714614"] = self.OnSubStart7714614,
        ["7714617"] = self.OnSubStart7714617,
        ["7714618"] = self.OnSubStart7714618,
        ["7714619"] = self.OnSubStart7714619,
        ["7714621"] = self.OnSubStart7714621,
        ["7714624"] = self.OnSubStart7714624,
        ["7714602"] = self.OnSubStart7714602
    }
end

function Quest77146:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7714601"] = self.OnSubFinish7714601,
        ["7714603"] = self.OnSubFinish7714603,
        ["7714629"] = self.OnSubFinish7714629,
        ["7714604"] = self.OnSubFinish7714604,
        ["7714615"] = self.OnSubFinish7714615,
        ["7714605"] = self.OnSubFinish7714605,
        ["7714607"] = self.OnSubFinish7714607,
        ["7714608"] = self.OnSubFinish7714608,
        ["7714609"] = self.OnSubFinish7714609,
        ["7714612"] = self.OnSubFinish7714612,
        ["7714610"] = self.OnSubFinish7714610,
        ["7714613"] = self.OnSubFinish7714613,
        ["7714606"] = self.OnSubFinish7714606,
        ["7714611"] = self.OnSubFinish7714611,
        ["7714614"] = self.OnSubFinish7714614,
        ["7714617"] = self.OnSubFinish7714617,
        ["7714618"] = self.OnSubFinish7714618,
        ["7714619"] = self.OnSubFinish7714619,
        ["7714621"] = self.OnSubFinish7714621,
        ["7714624"] = self.OnSubFinish7714624,
        ["7714602"] = self.OnSubFinish7714602
    }
end

function Quest77146:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7714603"] = self.OnSubFailed7714603}
end

function Quest77146:Start()
    print("Start")
end

function Quest77146:OnDestroy()
    print("OnDestroy")
end

function Quest77146:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77146:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77146:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77146:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7714609Trigger_1", 77146)
    this:ActorDestroy("Q7714608Trigger", nil)
    this:ActorDestroy("Q7714610Trigger_2", 77146)
    this:ActorDestroy("Q7714611Trigger", 77146)
    this:ActorDestroy("Q7714615Trigger", 77146)
    this:BanCrowdNpc(3721, 32, datas.InstanceIDList, false, true)
    this:BanCrowdNpc(3721, 32, datas.InstanceIDList_1, false, true)
    this:ActorDestroy("Q7714605Trigger", nil)
    this:ActorDestroy("Q7714619Trigger_1", 77146)
    this:ActorDestroy("Q7714603Trigger_1", 77146)
    this:ActorDestroy("Q7714603Trigger", 77146)
end

function Quest77146:ActorDestroy(arg1, arg2)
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

function Quest77146:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77146:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77146:NpcDestroyWithDither(arg1, arg2)
    this:GetQuestNpcActor(arg2, 0):DestroyWithDitherEx(1)
    this:CallDelay(1, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end)
end

function Quest77146:OnSubStart7714601(arg1)
    print("OnSubStart7714601")
    this:NpcCreateWithNpcTrigger(npcs.Npc22787.id, 0, 3, 7714601)
    this:GetQuestNpcActor(npcs.Npc22787.alias, 77146):DoFreeStyle(1190, true, nil, true, true, false, false)
    if this:GetQuestVar(7714601, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId7714601, function(arg1)
            this:SetQuestVarByMainId(1, 1)
        end)
    end
end

function Quest77146:OnSubFinish7714601(arg1)
    print("OnSubFinish7714601")
    this:NpcDestroyImmediately(3, npcs.Npc22787.alias)
end

function Quest77146:OnSubStart7714603(arg1)
    print("OnSubStart7714603")
    this:CreateQuestNpc(arg1, npcs.Npc22441.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22442.id, 0, false, 0)
    this:BanCrowdNpc(3721, 32, datas.InstanceIDList, true, true)
    actorMgr:CreateActorWithPos("Q7714603Trigger_1", "Actor/Gadget/Q7714603Trigger_1", 70900002, 0, points._Q7714603Trigger_1Point_.pos, points._Q7714603Trigger_1Point_.rot, true, false, 3, nil, 0, 77146)
    actorMgr:CreateActorWithPos("Q7714603Trigger", "Actor/Gadget/Q7714603Trigger", 70900002, 0, points._Q7714603TriggerPoint_.pos, points._Q7714603TriggerPoint_.rot, true, false, 3, nil, 0, 77146)
end

function Quest77146:OnSubFinish7714603(arg1)
    print("OnSubFinish7714603")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22442.alias)
    this:ActorDestroy("Q7714603Trigger", 77146)
end

function Quest77146:OnSubFailed7714603(arg1)
    print("OnSubFailed7714603")
    this:ActorDestroy("Q7714603Trigger_1", 77146)
    this:ActorDestroy("Q7714603Trigger", 77146)
    this:DestroyQuestNpcActor(npcs.Npc22441.alias, 3)
    this:DestroyQuestNpcActor(npcs.Npc22442.alias, 3)
end

function Quest77146:OnSubStart7714629(arg1)
    print("OnSubStart7714629")
    this:BanCrowdNpc(3721, 32, datas.InstanceIDList_1, true, true)
    this:PlayCutsceneIndex(7714629, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7714629})
    end, nil, nil, false)
end

function Quest77146:OnSubFinish7714629(arg1)
    print("OnSubFinish7714629")
end

function Quest77146:OnSubStart7714604(arg1)
    print("OnSubStart7714604")
    this:CreateQuestNpc(arg1, npcs.Npc22441.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc22442.id, 0, 10, 7714604)
end

function Quest77146:OnSubFinish7714604(arg1)
    print("OnSubFinish7714604")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22442.alias)
end

function Quest77146:OnSubStart7714615(arg1)
    print("OnSubStart7714615")
    actorMgr:CreateActorWithPos("Q7714615Trigger", "Actor/Gadget/Q7714615Trigger", 70900002, 0, points._Q7714615TriggerPoint_.pos, points._Q7714615TriggerPoint_.rot, true, false, 3, nil, 0, 77146)
end

function Quest77146:OnSubFinish7714615(arg1)
    print("OnSubFinish7714615")
end

function Quest77146:OnSubStart7714605(arg1)
    print("OnSubStart7714605")
    actorMgr:CreateActorWithPos("Q7714605Trigger", "Actor/Gadget/Q7714605Trigger", 70900002, 0, points._Q7714605TriggerPoint_.pos, points._Q7714605TriggerPoint_.rot, true, false, 3, nil, 0, 77146)
end

function Quest77146:OnSubFinish7714605(arg1)
    print("OnSubFinish7714605")
end

function Quest77146:OnSubStart7714607(arg1)
    print("OnSubStart7714607")
    this:NpcCreateWithNpcTrigger(npcs.Npc22787.id, 0, 3, 7714607)
    this:GetQuestNpcActor(npcs.Npc22787.alias, 77146):DoFreeStyle(1171, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22789.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22789.alias, 77146):DoFreeStyle(1172, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22788.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22788.alias, 77146):DoFreeStyle(1120, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22790.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22790.alias, 77146):DoFreeStyle(1280, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22791.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22791.alias, 77146):DoFreeStyle(1192, true, nil, true, true, false, false)
end

function Quest77146:OnSubFinish7714607(arg1)
    print("OnSubFinish7714607")
    this:NpcDestroyImmediately(3, npcs.Npc22787.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22789.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22788.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22790.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22791.alias)
end

function Quest77146:OnSubStart7714608(arg1)
    print("OnSubStart7714608")
    actorMgr:CreateActorWithPos("Q7714608Trigger", "Actor/Gadget/Q7714608Trigger", 70900002, 0, points._Q7714608TriggerPoint_.pos, points._Q7714608TriggerPoint_.rot, true, false, 3, nil, 0, 77146)
end

function Quest77146:OnSubFinish7714608(arg1)
    print("OnSubFinish7714608")
end

function Quest77146:OnSubStart7714609(arg1)
    print("OnSubStart7714609")
    actorMgr:CreateActorWithPos("Q7714609Trigger_1", "Actor/Gadget/Q7714609Trigger_1", 70900002, 0, points._Q7714609Trigger_1Point_.pos, points._Q7714609Trigger_1Point_.rot, true, false, 3, nil, 0, 77146)
end

function Quest77146:OnSubFinish7714609(arg1)
    print("OnSubFinish7714609")
    this:QuestNarratorTask(datas.NarratorWithId7714609, nil)
end

function Quest77146:OnSubStart7714612(arg1)
    print("OnSubStart7714612")
    this:NpcCreateWithNpcTrigger(npcs.Npc22441.id, 0, 3, 7714612)
    this:GetQuestNpcActor(npcs.Npc22441.alias, 77146):DoFreeStyle(1190, true, nil, true, true, false, false)
end

function Quest77146:OnSubFinish7714612(arg1)
    print("OnSubFinish7714612")
    this:NpcDestroyWithDither(3, npcs.Npc22441.alias)
end

function Quest77146:OnSubStart7714610(arg1)
    print("OnSubStart7714610")
    this:CreateQuestNpc(arg1, npcs.Npc22788.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22788.alias, 77146):DoFreeStyle(1280, true, nil, true, true, false, false)
    this:NpcCreateWithNpcTrigger(npcs.Npc22789.id, 0, 5, 7714610)
    this:GetQuestNpcActor(npcs.Npc22789.alias, 77146):DoFreeStyle(1171, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22790.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22790.alias, 77146):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22791.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22791.alias, 77146):DoFreeStyle(1280, true, nil, true, true, false, false)
    actorMgr:CreateActorWithPos("Q7714610Trigger_2", "Actor/Gadget/Q7714610Trigger_2", 70900002, 0, points._Q7714610Trigger_2Point_.pos, points._Q7714610Trigger_2Point_.rot, true, false, 3, nil, 0, 77146)
end

function Quest77146:OnSubFinish7714610(arg1)
    print("OnSubFinish7714610")
end

function Quest77146:OnSubStart7714613(arg1)
    print("OnSubStart7714613")
    this:GetQuestNpcActor(npcs.Npc22789.alias, 77146):DoFreeStyle(1171, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc22790.alias, 77146):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc22791.alias, 77146):DoFreeStyle(1280, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc22788.alias, 77146):DoFreeStyle(1280, true, nil, true, true, false, false)
end

function Quest77146:OnSubFinish7714613(arg1)
    print("OnSubFinish7714613")
    this:NpcDestroyImmediately(3, npcs.Npc22789.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22790.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22791.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22788.alias)
    this:TransmitPlayerUseCustomizedTplByQuestId(7714613, 1, 6)
    this:SetNavigationByMainId(77192, true)
end

function Quest77146:OnSubStart7714606(arg1)
    print("OnSubStart7714606")
end

function Quest77146:OnSubFinish7714606(arg1)
    print("OnSubFinish7714606")
end

function Quest77146:OnSubStart7714611(arg1)
    print("OnSubStart7714611")
    this:CreateQuestNpc(arg1, npcs.Npc22790.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22790.alias, 77146):DoFreeStyle(1280, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22791.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22791.alias, 77146):DoFreeStyle(1190, true, nil, true, true, false, false)
    actorMgr:CreateActorWithPos("Q7714611Trigger", "Actor/Gadget/Q7714611Trigger", 70900002, 0, points._Q7714611TriggerPoint_.pos, points._Q7714611TriggerPoint_.rot, true, false, 3, nil, 0, 77146)
end

function Quest77146:OnSubFinish7714611(arg1)
    print("OnSubFinish7714611")
    this:NpcDestroyImmediately(3, npcs.Npc22790.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22791.alias)
end

function Quest77146:OnSubStart7714614(arg1)
    print("OnSubStart7714614")
    this:CreateQuestNpc(arg1, npcs.Npc22788.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22788.alias, 77146):DoFreeStyle(1171, true, nil, true, true, false, false)
    this:NpcCreateWithNpcTrigger(npcs.Npc22787.id, 0, 5, 7714614)
    this:GetQuestNpcActor(npcs.Npc22787.alias, 77146):DoFreeStyle(1171, true, nil, true, true, false, false)
end

function Quest77146:OnSubFinish7714614(arg1)
    print("OnSubFinish7714614")
    this:NpcDestroyImmediately(3, npcs.Npc22788.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22787.alias)
    this:TransmitPlayerUseCustomizedTplByQuestId(7714614, 3, 6)
    this:SetNavigationByMainId(77205, true)
end

function Quest77146:OnSubStart7714617(arg1)
    print("OnSubStart7714617")
end

function Quest77146:OnSubFinish7714617(arg1)
    print("OnSubFinish7714617")
    this:CallDelayByQuest("", 2, function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId7714617, nil)
    end)
end

function Quest77146:OnSubStart7714618(arg1)
    print("OnSubStart7714618")
    this:NpcCreateWithNpcTrigger(npcs.Npc22441.id, 0, 3, 7714618)
    this:GetQuestNpcActor(npcs.Npc22441.alias, 77146):DoFreeStyle(1120, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22787.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22787.alias, 77146):DoFreeStyle(1190, true, nil, true, true, false, false)
end

function Quest77146:OnSubFinish7714618(arg1)
    print("OnSubFinish7714618")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22787.alias)
    this:QuestNarratorTask(datas.NarratorWithId77414619, nil)
end

function Quest77146:OnSubStart7714619(arg1)
    print("OnSubStart7714619")
    actorMgr:CreateActorWithPos("Q7714619Trigger_1", "Actor/Gadget/Q7714619Trigger_1", 70900002, 0, points._Q7714619Trigger_1Point_.pos, points._Q7714619Trigger_1Point_.rot, true, false, 3, nil, 0, 77146)
end

function Quest77146:OnSubFinish7714619(arg1)
    print("OnSubFinish7714619")
end

function Quest77146:OnSubStart7714621(arg1)
    print("OnSubStart7714621")
end

function Quest77146:OnSubFinish7714621(arg1)
    print("OnSubFinish7714621")
end

function Quest77146:OnSubStart7714624(arg1)
    print("OnSubStart7714624")
end

function Quest77146:OnSubFinish7714624(arg1)
    print("OnSubFinish7714624")
end

function Quest77146:OnSubStart7714602(arg1)
    print("OnSubStart7714602")
end

function Quest77146:OnSubFinish7714602(arg1)
    print("OnSubFinish7714602")
end

return Quest77146
