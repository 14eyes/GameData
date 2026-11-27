require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77192 = class("Quest77192", QuestActorProxy)
Quest77192.defaultAlias = "Quest77192"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77192:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77192:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7719201"] = self.OnSubStart7719201,
        ["7719215"] = self.OnSubStart7719215,
        ["7719202"] = self.OnSubStart7719202,
        ["7719213"] = self.OnSubStart7719213,
        ["7719204"] = self.OnSubStart7719204,
        ["7719216"] = self.OnSubStart7719216,
        ["7719205"] = self.OnSubStart7719205,
        ["7719206"] = self.OnSubStart7719206,
        ["7719207"] = self.OnSubStart7719207,
        ["7719211"] = self.OnSubStart7719211,
        ["7719212"] = self.OnSubStart7719212,
        ["7719208"] = self.OnSubStart7719208,
        ["7719209"] = self.OnSubStart7719209,
        ["7719210"] = self.OnSubStart7719210,
        ["7719217"] = self.OnSubStart7719217,
        ["7719218"] = self.OnSubStart7719218,
        ["7719214"] = self.OnSubStart7719214,
        ["7719203"] = self.OnSubStart7719203
    }
end

function Quest77192:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7719201"] = self.OnSubFinish7719201,
        ["7719215"] = self.OnSubFinish7719215,
        ["7719202"] = self.OnSubFinish7719202,
        ["7719213"] = self.OnSubFinish7719213,
        ["7719204"] = self.OnSubFinish7719204,
        ["7719216"] = self.OnSubFinish7719216,
        ["7719205"] = self.OnSubFinish7719205,
        ["7719206"] = self.OnSubFinish7719206,
        ["7719207"] = self.OnSubFinish7719207,
        ["7719211"] = self.OnSubFinish7719211,
        ["7719212"] = self.OnSubFinish7719212,
        ["7719208"] = self.OnSubFinish7719208,
        ["7719209"] = self.OnSubFinish7719209,
        ["7719210"] = self.OnSubFinish7719210,
        ["7719217"] = self.OnSubFinish7719217,
        ["7719218"] = self.OnSubFinish7719218,
        ["7719214"] = self.OnSubFinish7719214,
        ["7719203"] = self.OnSubFinish7719203
    }
end

function Quest77192:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7719216"] = self.OnSubFailed7719216,
        ["7719206"] = self.OnSubFailed7719206,
        ["7719207"] = self.OnSubFailed7719207,
        ["7719211"] = self.OnSubFailed7719211,
        ["7719212"] = self.OnSubFailed7719212,
        ["7719208"] = self.OnSubFailed7719208,
        ["7719209"] = self.OnSubFailed7719209,
        ["7719210"] = self.OnSubFailed7719210,
        ["7719217"] = self.OnSubFailed7719217
    }
end

function Quest77192:Start()
    print("Start")
end

function Quest77192:OnDestroy()
    print("OnDestroy")
end

function Quest77192:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77192:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77192:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77192:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7719203Trigger", 77192)
    this:ActorDestroy("Q7719204Trigger", 77192)
    this:ActorDestroy("Q7719207Trigger", 77192)
    this:ActorDestroy("Q7719211Trigger", 77192)
    this:ActorDestroy("Q7719213Trigger", 77192)
    this:ActorDestroy("Q7719215Trigger", 77192)
end

function Quest77192:ActorDestroy(arg1, arg2)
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

function Quest77192:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77192:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77192:OnSubStart7719201(arg1)
    print("OnSubStart7719201")
    this:NpcCreateWithNpcTrigger(npcs.Npc22787.id, 0, 5, 7719201)
end

function Quest77192:OnSubFinish7719201(arg1)
    print("OnSubFinish7719201")
    this:NpcDestroyImmediately(3, npcs.Npc22787.alias)
    this:QuestNarratorTask(datas.NarratorWithId7719215, nil)
end

function Quest77192:OnSubStart7719215(arg1)
    print("OnSubStart7719215")
    this:CreateQuestNpc(arg1, npcs.Npc22441.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7719215Trigger", "Actor/Gadget/Q7719215Trigger", 70900002, 0, points._Q7719215TriggerPoint_.pos, points._Q7719215TriggerPoint_.rot, true, false, 3, nil, 0, 77192)
end

function Quest77192:OnSubFinish7719215(arg1)
    print("OnSubFinish7719215")
    this:QuestNarratorTask(datas.NarratorWithId7719202, nil)
end

function Quest77192:OnSubStart7719202(arg1)
    print("OnSubStart7719202")
end

function Quest77192:OnSubFinish7719202(arg1)
    print("OnSubFinish7719202")
    this:QuestNarratorTask(datas.NarratorWithId7719213, nil)
end

function Quest77192:OnSubStart7719213(arg1)
    print("OnSubStart7719213")
    actorMgr:CreateActorWithPos("Q7719213Trigger", "Actor/Gadget/Q7719213Trigger", 70900002, 0, points._Q7719213TriggerPoint_.pos, points._Q7719213TriggerPoint_.rot, true, false, 3, nil, 0, 77192)
end

function Quest77192:OnSubFinish7719213(arg1)
    print("OnSubFinish7719213")
end

function Quest77192:OnSubStart7719204(arg1)
    print("OnSubStart7719204")
    actorMgr:CreateActorWithPos("Q7719204Trigger", "Actor/Gadget/Q7719204Trigger", 70900002, 0, points._Q7719204TriggerPoint_.pos, points._Q7719204TriggerPoint_.rot, true, false, 3, nil, 0, 77192)
end

function Quest77192:OnSubFinish7719204(arg1)
    print("OnSubFinish7719204")
    this:CallDelayByQuest("", 3, function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId7719204, nil)
    end)
end

function Quest77192:OnSubStart7719216(arg1)
    print("OnSubStart7719216")
end

function Quest77192:OnSubFinish7719216(arg1)
    print("OnSubFinish7719216")
end

function Quest77192:OnSubFailed7719216(arg1)
    print("OnSubFailed7719216")
    this:RecycleAllRes()
end

function Quest77192:OnSubStart7719205(arg1)
    print("OnSubStart7719205")
end

function Quest77192:OnSubFinish7719205(arg1)
    print("OnSubFinish7719205")
end

function Quest77192:OnSubStart7719206(arg1)
    print("OnSubStart7719206")
end

function Quest77192:OnSubFinish7719206(arg1)
    print("OnSubFinish7719206")
    this:QuestNarratorTask(datas.NarratorWithId_7719207, nil)
end

function Quest77192:OnSubFailed7719206(arg1)
    print("OnSubFailed7719206")
    this:RecycleAllRes()
end

function Quest77192:OnSubStart7719207(arg1)
    print("OnSubStart7719207")
    actorMgr:CreateActorWithPos("Q7719207Trigger", "Actor/Gadget/Q7719207Trigger", 70900002, 0, points._Q7719207TriggerPoint_.pos, points._Q7719207TriggerPoint_.rot, true, false, 3, nil, 0, 77192)
end

function Quest77192:OnSubFinish7719207(arg1)
    print("OnSubFinish7719207")
end

function Quest77192:OnSubFailed7719207(arg1)
    print("OnSubFailed7719207")
    this:RecycleAllRes()
end

function Quest77192:OnSubStart7719211(arg1)
    print("OnSubStart7719211")
    actorMgr:CreateActorWithPos("Q7719211Trigger", "Actor/Gadget/Q7719211Trigger", 70900002, 0, points._Q7719211TriggerPoint_.pos, points._Q7719211TriggerPoint_.rot, true, false, 3, nil, 0, 77192)
end

function Quest77192:OnSubFinish7719211(arg1)
    print("OnSubFinish7719211")
    this:QuestNarratorTask(datas.NarratorWithId7719212, nil)
end

function Quest77192:OnSubFailed7719211(arg1)
    print("OnSubFailed7719211")
    this:RecycleAllRes()
end

function Quest77192:OnSubStart7719212(arg1)
    print("OnSubStart7719212")
end

function Quest77192:OnSubFinish7719212(arg1)
    print("OnSubFinish7719212")
end

function Quest77192:OnSubFailed7719212(arg1)
    print("OnSubFailed7719212")
    this:RecycleAllRes()
end

function Quest77192:OnSubStart7719208(arg1)
    print("OnSubStart7719208")
end

function Quest77192:OnSubFinish7719208(arg1)
    print("OnSubFinish7719208")
end

function Quest77192:OnSubFailed7719208(arg1)
    print("OnSubFailed7719208")
    this:RecycleAllRes()
end

function Quest77192:OnSubStart7719209(arg1)
    print("OnSubStart7719209")
end

function Quest77192:OnSubFinish7719209(arg1)
    print("OnSubFinish7719209")
    this:QuestNarratorTask(datas.NarratorWithId7719210, nil)
end

function Quest77192:OnSubFailed7719209(arg1)
    print("OnSubFailed7719209")
    this:RecycleAllRes()
end

function Quest77192:OnSubStart7719210(arg1)
    print("OnSubStart7719210")
end

function Quest77192:OnSubFinish7719210(arg1)
    print("OnSubFinish7719210")
end

function Quest77192:OnSubFailed7719210(arg1)
    print("OnSubFailed7719210")
    this:RecycleAllRes()
end

function Quest77192:OnSubStart7719217(arg1)
    print("OnSubStart7719217")
end

function Quest77192:OnSubFinish7719217(arg1)
    print("OnSubFinish7719217")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
end

function Quest77192:OnSubFailed7719217(arg1)
    print("OnSubFailed7719217")
    this:RecycleAllRes()
end

function Quest77192:OnSubStart7719218(arg1)
    print("OnSubStart7719218")
    this:PlayCutsceneIndex(7719210, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7719218})
    end, nil, nil, false)
end

function Quest77192:OnSubFinish7719218(arg1)
    print("OnSubFinish7719218")
    this:TransmitPlayerUseCustomizedTplByQuestId(7719218, 4, 0)
end

function Quest77192:OnSubStart7719214(arg1)
    print("OnSubStart7719214")
    this:NpcCreateWithNpcTrigger(npcs.Npc22441.id, 0, 5, 7719214)
end

function Quest77192:OnSubFinish7719214(arg1)
    print("OnSubFinish7719214")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
end

function Quest77192:OnSubStart7719203(arg1)
    print("OnSubStart7719203")
    actorMgr:CreateActorWithPos("Q7719203Trigger", "Actor/Gadget/Q7719203Trigger", 70900002, 0, points._Q7719203TriggerPoint_.pos, points._Q7719203TriggerPoint_.rot, true, false, 3, nil, 0, 77192)
end

function Quest77192:OnSubFinish7719203(arg1)
    print("OnSubFinish7719203")
end

return Quest77192
