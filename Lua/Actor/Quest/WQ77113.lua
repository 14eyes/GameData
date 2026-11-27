require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77113 = class("Quest77113", QuestActorProxy)
Quest77113.defaultAlias = "Quest77113"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77113:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77113:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7711301"] = self.OnSubStart7711301,
        ["7711304"] = self.OnSubStart7711304,
        ["7711338"] = self.OnSubStart7711338,
        ["7711355"] = self.OnSubStart7711355,
        ["7711339"] = self.OnSubStart7711339,
        ["7711356"] = self.OnSubStart7711356,
        ["7711340"] = self.OnSubStart7711340,
        ["7711325"] = self.OnSubStart7711325,
        ["7711326"] = self.OnSubStart7711326,
        ["7711329"] = self.OnSubStart7711329,
        ["7711305"] = self.OnSubStart7711305,
        ["7711306"] = self.OnSubStart7711306,
        ["7711328"] = self.OnSubStart7711328,
        ["7711332"] = self.OnSubStart7711332,
        ["7711333"] = self.OnSubStart7711333,
        ["7711323"] = self.OnSubStart7711323,
        ["7711307"] = self.OnSubStart7711307,
        ["7711308"] = self.OnSubStart7711308,
        ["7711327"] = self.OnSubStart7711327,
        ["7711309"] = self.OnSubStart7711309,
        ["7711342"] = self.OnSubStart7711342,
        ["7711310"] = self.OnSubStart7711310,
        ["7711311"] = self.OnSubStart7711311,
        ["7711348"] = self.OnSubStart7711348,
        ["7711354"] = self.OnSubStart7711354,
        ["7711349"] = self.OnSubStart7711349,
        ["7711350"] = self.OnSubStart7711350,
        ["7711351"] = self.OnSubStart7711351,
        ["7711352"] = self.OnSubStart7711352,
        ["7711353"] = self.OnSubStart7711353,
        ["7711344"] = self.OnSubStart7711344,
        ["7711345"] = self.OnSubStart7711345,
        ["7711346"] = self.OnSubStart7711346,
        ["7711334"] = self.OnSubStart7711334,
        ["7711357"] = self.OnSubStart7711357,
        ["7711312"] = self.OnSubStart7711312,
        ["7711313"] = self.OnSubStart7711313,
        ["7711330"] = self.OnSubStart7711330,
        ["7711314"] = self.OnSubStart7711314,
        ["7711315"] = self.OnSubStart7711315,
        ["7711316"] = self.OnSubStart7711316,
        ["7711335"] = self.OnSubStart7711335,
        ["7711336"] = self.OnSubStart7711336,
        ["7711337"] = self.OnSubStart7711337,
        ["7711331"] = self.OnSubStart7711331,
        ["7711317"] = self.OnSubStart7711317,
        ["7711343"] = self.OnSubStart7711343,
        ["7711318"] = self.OnSubStart7711318,
        ["7711319"] = self.OnSubStart7711319,
        ["7711320"] = self.OnSubStart7711320,
        ["7711321"] = self.OnSubStart7711321,
        ["7711322"] = self.OnSubStart7711322,
        ["7711302"] = self.OnSubStart7711302,
        ["7711303"] = self.OnSubStart7711303,
        ["7711324"] = self.OnSubStart7711324
    }
end

function Quest77113:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7711301"] = self.OnSubFinish7711301,
        ["7711304"] = self.OnSubFinish7711304,
        ["7711338"] = self.OnSubFinish7711338,
        ["7711355"] = self.OnSubFinish7711355,
        ["7711339"] = self.OnSubFinish7711339,
        ["7711356"] = self.OnSubFinish7711356,
        ["7711340"] = self.OnSubFinish7711340,
        ["7711325"] = self.OnSubFinish7711325,
        ["7711326"] = self.OnSubFinish7711326,
        ["7711329"] = self.OnSubFinish7711329,
        ["7711305"] = self.OnSubFinish7711305,
        ["7711306"] = self.OnSubFinish7711306,
        ["7711328"] = self.OnSubFinish7711328,
        ["7711332"] = self.OnSubFinish7711332,
        ["7711333"] = self.OnSubFinish7711333,
        ["7711323"] = self.OnSubFinish7711323,
        ["7711307"] = self.OnSubFinish7711307,
        ["7711308"] = self.OnSubFinish7711308,
        ["7711327"] = self.OnSubFinish7711327,
        ["7711309"] = self.OnSubFinish7711309,
        ["7711342"] = self.OnSubFinish7711342,
        ["7711310"] = self.OnSubFinish7711310,
        ["7711311"] = self.OnSubFinish7711311,
        ["7711348"] = self.OnSubFinish7711348,
        ["7711354"] = self.OnSubFinish7711354,
        ["7711349"] = self.OnSubFinish7711349,
        ["7711350"] = self.OnSubFinish7711350,
        ["7711351"] = self.OnSubFinish7711351,
        ["7711352"] = self.OnSubFinish7711352,
        ["7711353"] = self.OnSubFinish7711353,
        ["7711344"] = self.OnSubFinish7711344,
        ["7711345"] = self.OnSubFinish7711345,
        ["7711346"] = self.OnSubFinish7711346,
        ["7711334"] = self.OnSubFinish7711334,
        ["7711357"] = self.OnSubFinish7711357,
        ["7711312"] = self.OnSubFinish7711312,
        ["7711313"] = self.OnSubFinish7711313,
        ["7711330"] = self.OnSubFinish7711330,
        ["7711314"] = self.OnSubFinish7711314,
        ["7711315"] = self.OnSubFinish7711315,
        ["7711316"] = self.OnSubFinish7711316,
        ["7711335"] = self.OnSubFinish7711335,
        ["7711336"] = self.OnSubFinish7711336,
        ["7711337"] = self.OnSubFinish7711337,
        ["7711331"] = self.OnSubFinish7711331,
        ["7711317"] = self.OnSubFinish7711317,
        ["7711343"] = self.OnSubFinish7711343,
        ["7711318"] = self.OnSubFinish7711318,
        ["7711319"] = self.OnSubFinish7711319,
        ["7711320"] = self.OnSubFinish7711320,
        ["7711321"] = self.OnSubFinish7711321,
        ["7711322"] = self.OnSubFinish7711322,
        ["7711302"] = self.OnSubFinish7711302,
        ["7711303"] = self.OnSubFinish7711303,
        ["7711324"] = self.OnSubFinish7711324
    }
end

function Quest77113:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7711339"] = self.OnSubFailed7711339}
end

function Quest77113:Start()
    print("Start")
end

function Quest77113:OnDestroy()
    print("OnDestroy")
end

function Quest77113:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77113:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77113:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77113:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7711301Trigger_1", 77113)
    this:ActorDestroy("Q7711304Trigger", 77113)
    this:ActorDestroy("Q7711325Trigger", 77113)
    this:ActorDestroy("Q7711327Trigger", 77113)
    this:ActorDestroy("Q7711328Trigger", 77113)
    this:ActorDestroy("Q7711309Trigger_1", 77113)
    this:ActorDestroy("Q7711334Trigger", 77113)
    this:ActorDestroy("Q7711314Trigger", 77113)
    this:ActorDestroy("Q7711314Trigger_1", 77113)
    this:ActorDestroy("Q7711314Trigger_2", 77113)
    this:ActorDestroy("Q7711315Trigger", 77113)
    this:ActorDestroy("Q7711316Trigger", 77113)
    this:ActorDestroy("Q7711344Trigger", 77113)
end

function Quest77113:ActorDestroy(arg1, arg2)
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

function Quest77113:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77113:NpcDestroyWithBlackscreen(arg1, arg2)
    globalActor:ShowBlackScreen(0.5, 1, 0.5, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end, nil, nil, "", false, true)
end

function Quest77113:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77113:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77113:CheckSubQuestState(arg1, arg2, arg3)
    local subQuestState = self:GetSubQuestState(arg1)
    local v
    if arg3 then
        v = subQuestState ~= arg2
    else
        v = subQuestState == arg2
    end

    return v
end

function Quest77113:OnSubStart7711301(arg1)
    print("OnSubStart7711301")
    this:CreateQuestNpc(arg1, npcs.Npc22441.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22787.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22787.alias, 77113):DoFreeStyle(1214, true, nil, true, true, false, false)
    this:NpcCreateWithNpcTrigger(npcs.Npc22922.id, 0, 46, 7711301)
    actorMgr:CreateActorWithPos("Q7711301Trigger_1", "Actor/Gadget/Q7711301Trigger_1", 70900002, 0, points._Q7711301Trigger_1Point_.pos, points._Q7711301Trigger_1Point_.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711301(arg1)
    print("OnSubFinish7711301")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22787.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22922.alias)
end

function Quest77113:OnSubStart7711304(arg1)
    print("OnSubStart7711304")
    actorMgr:CreateActorWithPos("Q7711304Trigger", "Actor/Gadget/Q7711304Trigger", 70900002, 0, points.Q7711304Trigger.pos, points.Q7711304Trigger.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711304(arg1)
    print("OnSubFinish7711304")
end

function Quest77113:OnSubStart7711338(arg1)
    print("OnSubStart7711338")
end

function Quest77113:OnSubFinish7711338(arg1)
    print("OnSubFinish7711338")
end

function Quest77113:OnSubStart7711355(arg1)
    print("OnSubStart7711355")
    this:NpcCreateWithNpcTrigger(npcs.Npc22750.id, 0, 6, 7711355)
    this:GetQuestNpcActor(npcs.Npc22750.alias, 77113):DoFreeStyle(1070, true, nil, true, true, false, false)
end

function Quest77113:OnSubFinish7711355(arg1)
    print("OnSubFinish7711355")
    this:NpcDestroyImmediately(3, npcs.Npc22750.alias)
end

function Quest77113:OnSubStart7711339(arg1)
    print("OnSubStart7711339")
end

function Quest77113:OnSubFinish7711339(arg1)
    print("OnSubFinish7711339")
end

function Quest77113:OnSubFailed7711339(arg1)
    print("OnSubFailed7711339")
    this:RecycleAllRes()
end

function Quest77113:OnSubStart7711356(arg1)
    print("OnSubStart7711356")
    this:NpcCreateWithNpcTrigger(npcs.Npc22751.id, 0, 10, 7711356)
    this:GetQuestNpcActor(npcs.Npc22751.alias, 77113):DoFreeStyle(1070, true, nil, true, true, false, false)
end

function Quest77113:OnSubFinish7711356(arg1)
    print("OnSubFinish7711356")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22751.alias)
end

function Quest77113:OnSubStart7711340(arg1)
    print("OnSubStart7711340")
end

function Quest77113:OnSubFinish7711340(arg1)
    print("OnSubFinish7711340")
    this:QuestNarratorTask(datas.NarratorWithId_7711325, nil)
end

function Quest77113:OnSubStart7711325(arg1)
    print("OnSubStart7711325")
    actorMgr:CreateActorWithPos("Q7711325Trigger", "Actor/Gadget/Q7711325Trigger", 70900002, 0, points.Q7711325Trigger.pos, points.Q7711325Trigger.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711325(arg1)
    print("OnSubFinish7711325")
    this:QuestNarratorTask(datas.NarratorWithId_7711326, nil)
end

function Quest77113:OnSubStart7711326(arg1)
    print("OnSubStart7711326")
    this:CancelStoryByQuest(147711300)
    this:CallDelay(9, function(arg1)
        this:ShowBlackScreenWithDialogText(0.5, 3, 0.5, nil, function(arg1)
            actorUtils.FinishQuestWithParam({false}, {7711326})
        end, nil, 771130122, false, true)
    end)
end

function Quest77113:OnSubFinish7711326(arg1)
    print("OnSubFinish7711326")
    this:QuestNarratorTask(datas.NarratorWithId_7711327, nil)
end

function Quest77113:OnSubStart7711329(arg1)
    print("OnSubStart7711329")
end

function Quest77113:OnSubFinish7711329(arg1)
    print("OnSubFinish7711329")
    if this:CheckSubQuestState(7711305, 3, false) then
        this:QuestNarratorTask(datas.NarratorWithId_7711329, nil)
    end
end

function Quest77113:OnSubStart7711305(arg1)
    print("OnSubStart7711305")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7711305, 0, 6, 1, npcs.Npc22441.id)
    this:GetQuestNpcActor(npcs.Npc22441.alias, 77113):DoFreeStyle(1171, true, nil, true, true, false, false)
end

function Quest77113:OnSubFinish7711305(arg1)
    print("OnSubFinish7711305")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22441.alias)
end

function Quest77113:OnSubStart7711306(arg1)
    print("OnSubStart7711306")
end

function Quest77113:OnSubFinish7711306(arg1)
    print("OnSubFinish7711306")
    this:QuestNarratorTask(datas.NarratorWithId_7711306, nil)
end

function Quest77113:OnSubStart7711328(arg1)
    print("OnSubStart7711328")
    actorMgr:CreateActorWithPos("Q7711328Trigger", "Actor/Gadget/Q7711328Trigger", 70900002, 0, points.Q7711328Trigger.pos, points.Q7711328Trigger.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711328(arg1)
    print("OnSubFinish7711328")
end

function Quest77113:OnSubStart7711332(arg1)
    print("OnSubStart7711332")
end

function Quest77113:OnSubFinish7711332(arg1)
    print("OnSubFinish7711332")
end

function Quest77113:OnSubStart7711333(arg1)
    print("OnSubStart7711333")
end

function Quest77113:OnSubFinish7711333(arg1)
    print("OnSubFinish7711333")
    this:QuestNarratorTask(datas.NarratorWithId_7711333, nil)
end

function Quest77113:OnSubStart7711323(arg1)
    print("OnSubStart7711323")
end

function Quest77113:OnSubFinish7711323(arg1)
    print("OnSubFinish7711323")
    this:QuestNarratorTask(datas.NarratorWithId_7711323, nil)
end

function Quest77113:OnSubStart7711307(arg1)
    print("OnSubStart7711307")
end

function Quest77113:OnSubFinish7711307(arg1)
    print("OnSubFinish7711307")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
    this:CallDelayByQuest("", 5, function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_7711308, nil)
    end)
end

function Quest77113:OnSubStart7711308(arg1)
    print("OnSubStart7711308")
    this:GetQuestNpcActor(npcs.Npc22441.alias, 77113):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:QuestNarratorTask(datas.NarratorWithId_7711308, nil)
end

function Quest77113:OnSubFinish7711308(arg1)
    print("OnSubFinish7711308")
end

function Quest77113:OnSubStart7711327(arg1)
    print("OnSubStart7711327")
    actorMgr:CreateActorWithPos("Q7711327Trigger_1", "Actor/Gadget/Q7711327Trigger_1", 70900002, 0, points._Q7711327Trigger_1Point_.pos, points._Q7711327Trigger_1Point_.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711327(arg1)
    print("OnSubFinish7711327")
end

function Quest77113:OnSubStart7711309(arg1)
    print("OnSubStart7711309")
    this:CreateQuestNpc(arg1, npcs.Npc22788.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22788.alias, 77113):DoFreeStyle(1070, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22789.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22789.alias, 77113):DoFreeStyle(1214, true, nil, true, true, false, false)
    actorMgr:CreateActorWithPos("Q7711309Trigger_1", "Actor/Gadget/Q7711309Trigger_1", 70900002, 0, points.Q7711309Trigger_1.pos, points.Q7711309Trigger_1.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711309(arg1)
    print("OnSubFinish7711309")
    this:QuestNarratorTask(datas.NarratorWithId_7711342, nil)
end

function Quest77113:OnSubStart7711342(arg1)
    print("OnSubStart7711342")
    this:GetQuestNpcActor(npcs.Npc22788.alias, 77113):DoFreeStyle(1070, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc22789.alias, 77113):DoFreeStyle(1214, true, nil, true, true, false, false)
    actorMgr:CreateActorWithPos("Q7711342Trigger", "Actor/Gadget/Q7711342Trigger", 70900002, 0, points._Q7711342TriggerPoint_.pos, points._Q7711342TriggerPoint_.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711342(arg1)
    print("OnSubFinish7711342")
end

function Quest77113:OnSubStart7711310(arg1)
    print("OnSubStart7711310")
    this:CreateQuestNpc(arg1, npcs.Npc22441.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc22788.id, 0, 15, 7711310)
    this:CreateQuestNpc(arg1, npcs.Npc22789.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7711310Trigger", "Actor/Gadget/Q7711310Trigger", 70900002, 0, points.Q7711310Trigger_3.pos, points.Q7711310Trigger_3.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711310(arg1)
    print("OnSubFinish7711310")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22788.alias)
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22441.alias)
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22789.alias)
    this:QuestNarratorTask(datas.NarratorWithId_7711310, nil)
    this:ActorDestroy("Q7711310Trigger", 77113)
    this:ActorDestroy("Q7711342Trigger", 77113)
end

function Quest77113:OnSubStart7711311(arg1)
    print("OnSubStart7711311")
end

function Quest77113:OnSubFinish7711311(arg1)
    print("OnSubFinish7711311")
    this:QuestNarratorTask(datas.NarratorWithId_7711370, nil)
end

function Quest77113:OnSubStart7711348(arg1)
    print("OnSubStart7711348")
end

function Quest77113:OnSubFinish7711348(arg1)
    print("OnSubFinish7711348")
end

function Quest77113:OnSubStart7711354(arg1)
    print("OnSubStart7711354")
    this:CallDelay(1, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7711354})
        this:ShowBlackScreenWithDialogText(1, 3, 1, nil, function(arg1)
            this:QuestNarratorTask(datas.NarratorWithId_7711354, nil)
        end, nil, 771130172, false, true)
    end)
end

function Quest77113:OnSubFinish7711354(arg1)
    print("OnSubFinish7711354")
end

function Quest77113:OnSubStart7711349(arg1)
    print("OnSubStart7711349")
end

function Quest77113:OnSubFinish7711349(arg1)
    print("OnSubFinish7711349")
end

function Quest77113:OnSubStart7711350(arg1)
    print("OnSubStart7711350")
end

function Quest77113:OnSubFinish7711350(arg1)
    print("OnSubFinish7711350")
end

function Quest77113:OnSubStart7711351(arg1)
    print("OnSubStart7711351")
end

function Quest77113:OnSubFinish7711351(arg1)
    print("OnSubFinish7711351")
end

function Quest77113:OnSubStart7711352(arg1)
    print("OnSubStart7711352")
end

function Quest77113:OnSubFinish7711352(arg1)
    print("OnSubFinish7711352")
end

function Quest77113:OnSubStart7711353(arg1)
    print("OnSubStart7711353")
end

function Quest77113:OnSubFinish7711353(arg1)
    print("OnSubFinish7711353")
end

function Quest77113:OnSubStart7711344(arg1)
    print("OnSubStart7711344")
    actorMgr:CreateActorWithPos("Q7711344Trigger", "Actor/Gadget/Q7711344Trigger", 70900002, 0, points._Q7711344TriggerPoint_.pos, points._Q7711344TriggerPoint_.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711344(arg1)
    print("OnSubFinish7711344")
end

function Quest77113:OnSubStart7711345(arg1)
    print("OnSubStart7711345")
end

function Quest77113:OnSubFinish7711345(arg1)
    print("OnSubFinish7711345")
    this:QuestNarratorTask(datas.NarratorWithId_7711345, nil)
end

function Quest77113:OnSubStart7711346(arg1)
    print("OnSubStart7711346")
end

function Quest77113:OnSubFinish7711346(arg1)
    print("OnSubFinish7711346")
    this:QuestNarratorTask(datas.NarratorWithId_7711346, nil)
end

function Quest77113:OnSubStart7711334(arg1)
    print("OnSubStart7711334")
    actorMgr:CreateActorWithPos("Q7711334Trigger", "Actor/Gadget/Q7711334Trigger", 70900002, 0, points._Q7711334TriggerPoint_.pos, points._Q7711334TriggerPoint_.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711334(arg1)
    print("OnSubFinish7711334")
end

function Quest77113:OnSubStart7711357(arg1)
    print("OnSubStart7711357")
end

function Quest77113:OnSubFinish7711357(arg1)
    print("OnSubFinish7711357")
end

function Quest77113:OnSubStart7711312(arg1)
    print("OnSubStart7711312")
    this:NpcCreateWithNpcTrigger(npcs.Npc22790.id, 0, 7, 7711312)
    this:CreateQuestNpc(arg1, npcs.Npc22791.id, 0, false, 0)
end

function Quest77113:OnSubFinish7711312(arg1)
    print("OnSubFinish7711312")
    this:NpcDestroyImmediately(3, npcs.Npc22790.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22791.alias)
end

function Quest77113:OnSubStart7711313(arg1)
    print("OnSubStart7711313")
end

function Quest77113:OnSubFinish7711313(arg1)
    print("OnSubFinish7711313")
end

function Quest77113:OnSubStart7711330(arg1)
    print("OnSubStart7711330")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7711330, 0, 15, 1, npcs.Npc22790.id)
    this:CreateQuestNpc(arg1, npcs.Npc22791.id, 0, false, 0)
end

function Quest77113:OnSubFinish7711330(arg1)
    print("OnSubFinish7711330")
    this:NpcDestroyImmediately(3, npcs.Npc22790.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22791.alias)
end

function Quest77113:OnSubStart7711314(arg1)
    print("OnSubStart7711314")
    actorMgr:CreateActorWithPos("Q7711314Trigger", "Actor/Gadget/Q7711314Trigger", 70900002, 0, points._Q7711314TriggerPoint_.pos, points._Q7711314TriggerPoint_.rot, true, false, 3, nil, 0, 77113)
    actorMgr:CreateActorWithPos("Q7711314Trigger_1", "Actor/Gadget/Q7711314Trigger_1", 70900002, 0, points.Q7711314Trigger_1.pos, points.Q7711314Trigger_1.rot, true, false, 3, nil, 0, 77113)
    actorMgr:CreateActorWithPos("Q7711314Trigger_2", "Actor/Gadget/Q7711314Trigger_2", 70900002, 0, points._Q7711314Trigger_2Point_.pos, points._Q7711314Trigger_2Point_.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711314(arg1)
    print("OnSubFinish7711314")
    this:QuestNarratorTask(datas.NarratorWithId_7711301, nil)
end

function Quest77113:OnSubStart7711315(arg1)
    print("OnSubStart7711315")
    actorMgr:CreateActorWithPos("Q7711315Trigger", "Actor/Gadget/Q7711315Trigger", 70900002, 0, points._Q7711315TriggerPoint_.pos, points._Q7711315TriggerPoint_.rot, true, false, 3, nil, 0, 77113)
end

function Quest77113:OnSubFinish7711315(arg1)
    print("OnSubFinish7711315")
end

function Quest77113:OnSubStart7711316(arg1)
    print("OnSubStart7711316")
    actorMgr:CreateActorWithPos("Q7711316Trigger", "Actor/Gadget/Q7711316Trigger", 70900002, 0, points._Q7711316TriggerPoint_.pos, points._Q7711316TriggerPoint_.rot, true, false, 3, nil, 0, 77113)
    this:QuestNarratorTask(datas.NarratorWithId_7711316, nil)
end

function Quest77113:OnSubFinish7711316(arg1)
    print("OnSubFinish7711316")
end

function Quest77113:OnSubStart7711335(arg1)
    print("OnSubStart7711335")
end

function Quest77113:OnSubFinish7711335(arg1)
    print("OnSubFinish7711335")
    this:QuestNarratorTask(datas.NarratorWithId_7711335, nil)
end

function Quest77113:OnSubStart7711336(arg1)
    print("OnSubStart7711336")
end

function Quest77113:OnSubFinish7711336(arg1)
    print("OnSubFinish7711336")
    this:QuestNarratorTask(datas.NarratorWithId_7711336, nil)
end

function Quest77113:OnSubStart7711337(arg1)
    print("OnSubStart7711337")
end

function Quest77113:OnSubFinish7711337(arg1)
    print("OnSubFinish7711337")
    this:QuestNarratorTask(datas.NarratorWithId_7711337, nil)
end

function Quest77113:OnSubStart7711331(arg1)
    print("OnSubStart7711331")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7711331, 0, 15, 1, npcs.Npc22440.id)
end

function Quest77113:OnSubFinish7711331(arg1)
    print("OnSubFinish7711331")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22440.alias)
end

function Quest77113:OnSubStart7711317(arg1)
    print("OnSubStart7711317")
    this:PlayCutsceneIndex(7711317, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7711317})
    end, nil, nil, false)
end

function Quest77113:OnSubFinish7711317(arg1)
    print("OnSubFinish7711317")
end

function Quest77113:OnSubStart7711343(arg1)
    print("OnSubStart7711343")
    this:TransmitPlayerUseCustomizedTplByQuestId(7711343, 1, 6)
    actorUtils.FinishQuestWithParam({false}, {7711343})
end

function Quest77113:OnSubFinish7711343(arg1)
    print("OnSubFinish7711343")
end

function Quest77113:OnSubStart7711318(arg1)
    print("OnSubStart7711318")
end

function Quest77113:OnSubFinish7711318(arg1)
    print("OnSubFinish7711318")
end

function Quest77113:OnSubStart7711319(arg1)
    print("OnSubStart7711319")
end

function Quest77113:OnSubFinish7711319(arg1)
    print("OnSubFinish7711319")
end

function Quest77113:OnSubStart7711320(arg1)
    print("OnSubStart7711320")
end

function Quest77113:OnSubFinish7711320(arg1)
    print("OnSubFinish7711320")
end

function Quest77113:OnSubStart7711321(arg1)
    print("OnSubStart7711321")
end

function Quest77113:OnSubFinish7711321(arg1)
    print("OnSubFinish7711321")
end

function Quest77113:OnSubStart7711322(arg1)
    print("OnSubStart7711322")
end

function Quest77113:OnSubFinish7711322(arg1)
    print("OnSubFinish7711322")
end

function Quest77113:OnSubStart7711302(arg1)
    print("OnSubStart7711302")
end

function Quest77113:OnSubFinish7711302(arg1)
    print("OnSubFinish7711302")
end

function Quest77113:OnSubStart7711303(arg1)
    print("OnSubStart7711303")
end

function Quest77113:OnSubFinish7711303(arg1)
    print("OnSubFinish7711303")
end

function Quest77113:OnSubStart7711324(arg1)
    print("OnSubStart7711324")
end

function Quest77113:OnSubFinish7711324(arg1)
    print("OnSubFinish7711324")
end

return Quest77113
