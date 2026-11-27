require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7026 = class("Quest7026", QuestActorProxy)
Quest7026.defaultAlias = "Quest7026"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7026:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7026:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["702613"] = self.OnSubStart702613,
        ["702601"] = self.OnSubStart702601,
        ["702615"] = self.OnSubStart702615,
        ["702611"] = self.OnSubStart702611,
        ["702602"] = self.OnSubStart702602,
        ["702629"] = self.OnSubStart702629,
        ["702603"] = self.OnSubStart702603,
        ["702604"] = self.OnSubStart702604,
        ["702630"] = self.OnSubStart702630,
        ["702612"] = self.OnSubStart702612,
        ["702617"] = self.OnSubStart702617,
        ["702616"] = self.OnSubStart702616,
        ["702608"] = self.OnSubStart702608,
        ["702619"] = self.OnSubStart702619,
        ["702632"] = self.OnSubStart702632,
        ["702620"] = self.OnSubStart702620,
        ["702621"] = self.OnSubStart702621,
        ["702633"] = self.OnSubStart702633,
        ["702622"] = self.OnSubStart702622,
        ["702628"] = self.OnSubStart702628,
        ["702605"] = self.OnSubStart702605,
        ["702624"] = self.OnSubStart702624,
        ["702606"] = self.OnSubStart702606,
        ["702626"] = self.OnSubStart702626,
        ["702627"] = self.OnSubStart702627,
        ["702623"] = self.OnSubStart702623,
        ["702625"] = self.OnSubStart702625,
        ["702631"] = self.OnSubStart702631,
        ["702618"] = self.OnSubStart702618,
        ["702607"] = self.OnSubStart702607,
        ["702609"] = self.OnSubStart702609,
        ["702610"] = self.OnSubStart702610,
        ["702614"] = self.OnSubStart702614
    }
end

function Quest7026:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["702613"] = self.OnSubFinish702613,
        ["702601"] = self.OnSubFinish702601,
        ["702615"] = self.OnSubFinish702615,
        ["702611"] = self.OnSubFinish702611,
        ["702602"] = self.OnSubFinish702602,
        ["702629"] = self.OnSubFinish702629,
        ["702603"] = self.OnSubFinish702603,
        ["702604"] = self.OnSubFinish702604,
        ["702630"] = self.OnSubFinish702630,
        ["702612"] = self.OnSubFinish702612,
        ["702617"] = self.OnSubFinish702617,
        ["702616"] = self.OnSubFinish702616,
        ["702608"] = self.OnSubFinish702608,
        ["702619"] = self.OnSubFinish702619,
        ["702632"] = self.OnSubFinish702632,
        ["702620"] = self.OnSubFinish702620,
        ["702621"] = self.OnSubFinish702621,
        ["702633"] = self.OnSubFinish702633,
        ["702622"] = self.OnSubFinish702622,
        ["702628"] = self.OnSubFinish702628,
        ["702605"] = self.OnSubFinish702605,
        ["702624"] = self.OnSubFinish702624,
        ["702606"] = self.OnSubFinish702606,
        ["702626"] = self.OnSubFinish702626,
        ["702627"] = self.OnSubFinish702627,
        ["702623"] = self.OnSubFinish702623,
        ["702625"] = self.OnSubFinish702625,
        ["702631"] = self.OnSubFinish702631,
        ["702618"] = self.OnSubFinish702618,
        ["702607"] = self.OnSubFinish702607,
        ["702609"] = self.OnSubFinish702609,
        ["702610"] = self.OnSubFinish702610,
        ["702614"] = self.OnSubFinish702614
    }
end

function Quest7026:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["702612"] = self.OnSubFailed702612,
        ["702616"] = self.OnSubFailed702616,
        ["702628"] = self.OnSubFailed702628,
        ["702605"] = self.OnSubFailed702605,
        ["702624"] = self.OnSubFailed702624,
        ["702606"] = self.OnSubFailed702606,
        ["702625"] = self.OnSubFailed702625,
        ["702631"] = self.OnSubFailed702631,
        ["702618"] = self.OnSubFailed702618,
        ["702607"] = self.OnSubFailed702607
    }
end

function Quest7026:Start()
    print("Start")
end

function Quest7026:OnDestroy()
    print("OnDestroy")
end

function Quest7026:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7026:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7026:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7026:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q702602_TriggerOutRoom", 7026)
    this:ActorDestroy("Q702607_TriggerIn", 7026)
    this:ActorDestroy("Q702609_TriggerIn", 7026)
    this:ActorDestroy("Q702610_TriggerIn", 7026)
    this:ActorDestroy("Q702604_TriggerIn", 7026)
    this:ActorDestroy("Q702604_TriggerIn", 7026)
    this:ActorDestroy("Q702606_TriggerIn", 7026)
    this:ActorDestroy("Q702606_TriggerInTalk", 7026)
    this:ActorDestroy("Q702611_TriggerInRoom", 7026)
    this:ActorDestroy("Q702616_TriggerIn01", 7026)
    this:ActorDestroy("Q702616_TriggerInTalk", 7026)
    this:ActorDestroy("Q702616_TriggerIn02", 7026)
    this:ActorDestroy("Q702618_TriggerIn", 7026)
    this:ActorDestroy("Q702629_TriggerIn", 7026)
end

function Quest7026:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 702604 then
        actorMgr:CreateActorWithPos("Q702604_TriggerIn", "Actor/Gadget/Q702604_TriggerIn", 70900002, 0, points._Q702604_TriggerInPoint_.pos, points._Q702604_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7026)
    end
end

function Quest7026:ActorDestroy(arg1, arg2)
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

function Quest7026:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7026:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7026:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7026:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest7026:OnSubStart702613(arg1)
    print("OnSubStart702613")
end

function Quest7026:OnSubFinish702613(arg1)
    print("OnSubFinish702613")
end

function Quest7026:OnSubStart702601(arg1)
    print("OnSubStart702601")
    this:NpcCreateWithNpcTrigger(npcs.Npc1050.id, 0, 10, 702601)
    this:CreateQuestNpc(arg1, npcs.Npc1054.id, 0, false, 0)
end

function Quest7026:OnSubFinish702601(arg1)
    print("OnSubFinish702601")
    this:NpcDestroyImmediately(20374, npcs.Npc1050.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1054.alias)
end

function Quest7026:OnSubStart702615(arg1)
    print("OnSubStart702615")
end

function Quest7026:OnSubFinish702615(arg1)
    print("OnSubFinish702615")
end

function Quest7026:OnSubStart702611(arg1)
    print("OnSubStart702611")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc1056.id, 0, 702611, 50, true)
    this:CreateQuestNpc(arg1, npcs.Npc13993.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc16566.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q702611_TriggerInRoom", "Actor/Gadget/Q702611_TriggerInRoom", 70900002, 0, points._Q702611_TriggerInRoomPoint_.pos, points._Q702611_TriggerInRoomPoint_.rot, true, false, 20374, nil, 0, 7026)
end

function Quest7026:OnSubFinish702611(arg1)
    print("OnSubFinish702611")
    this:NpcDestroyImmediately(20392, npcs.Npc1056.alias)
    this:NpcDestroyImmediately(20392, npcs.Npc13993.alias)
    this:NpcDestroyImmediately(20392, npcs.Npc16566.alias)
    this:ActorDestroy("Q702611_TriggerInRoom", 7026)
end

function Quest7026:OnSubStart702602(arg1)
    print("OnSubStart702602")
    this:NpcCreateWithNpcTrigger(npcs.Npc17203.id, 0, 50, 702602)
    actorMgr:CreateActorWithPos("Q702602_TriggerOutRoom", "Actor/Gadget/Q702602_TriggerOutRoom", 70900002, 0, points._Q702602_TriggerOutRoomPoint_.pos, points._Q702602_TriggerOutRoomPoint_.rot, true, false, 20392, nil, 0, 7026)
end

function Quest7026:OnSubFinish702602(arg1)
    print("OnSubFinish702602")
    this:NpcDestroyImmediately(20374, npcs.Npc17203.alias)
    this:ActorDestroy("Q702602_TriggerOutRoom", 7026)
end

function Quest7026:OnSubStart702629(arg1)
    print("OnSubStart702629")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17203.id, 0, 702629, 50, true)
    actorMgr:CreateActorWithPos("Q702629_TriggerIn", "Actor/Gadget/Q702629_TriggerIn", 70900002, 0, points._Q702629_TriggerInPoint_.pos, points._Q702629_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7026)
end

function Quest7026:OnSubFinish702629(arg1)
    print("OnSubFinish702629")
    this:NpcDestroyImmediately(20374, npcs.Npc17203.alias)
    this:ActorDestroy("Q702629_TriggerIn", 7026)
end

function Quest7026:OnSubStart702603(arg1)
    print("OnSubStart702603")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17203.id, 0, 702603, 50, true)
end

function Quest7026:OnSubFinish702603(arg1)
    print("OnSubFinish702603")
    this:NpcDestroyImmediately(20374, npcs.Npc17203.alias)
end

function Quest7026:OnSubStart702604(arg1)
    print("OnSubStart702604")
    if this:GetQuestVar(702604, 0) == 0 then
        actorMgr:CreateActorWithPos("Q702604_TriggerIn", "Actor/Gadget/Q702604_TriggerIn", 70900002, 0, points._Q702604_TriggerInPoint_.pos, points._Q702604_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7026)
    end
end

function Quest7026:OnSubFinish702604(arg1)
    print("OnSubFinish702604")
    this:SetQuestVarByMainId(0, 1)
    this:ActorDestroy("Q702604_TriggerIn", 7026)
end

function Quest7026:OnSubStart702630(arg1)
    print("OnSubStart702630")
    if sceneData.currSceneID == 20374 then
        this:PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374006, dungeonId = 1356, questId = 702630, questPointCfgId = 1}, datas.__EmbedClientConfig_11, nil, nil)
    end
end

function Quest7026:OnSubFinish702630(arg1)
    print("OnSubFinish702630")
end

function Quest7026:OnSubStart702612(arg1)
    print("OnSubStart702612")
    this:NpcCreateWithNpcTrigger(npcs.Npc1056.id, 0, 50, 702612)
end

function Quest7026:OnSubFinish702612(arg1)
    print("OnSubFinish702612")
    this:NpcDestroyImmediately(20385, npcs.Npc1056.alias)
end

function Quest7026:OnSubFailed702612(arg1)
    print("OnSubFailed702612")
    this:RecycleAllRes()
end

function Quest7026:OnSubStart702617(arg1)
    print("OnSubStart702617")
    actorMgr:CreateActorWithPos("Q702616_TriggerIn02", "Actor/Gadget/Q702616_TriggerIn02", 70900002, 0, points._Q702616_TriggerIn02Point_.pos, points._Q702616_TriggerIn02Point_.rot, true, false, 20385, nil, 0, 7026)
end

function Quest7026:OnSubFinish702617(arg1)
    print("OnSubFinish702617")
    this:ActorDestroy("Q702616_TriggerIn02", 7026)
    if sceneData.currSceneID == 20385 then
        this:CallDelayByQuest("", 2, function(arg1)
            this:QuestNarratorTask(datas.NarratorWithId_702617, nil)
        end)
    end
end

function Quest7026:OnSubStart702616(arg1)
    print("OnSubStart702616")
    actorMgr:CreateActorWithPos("Q702616_TriggerInTalk", "Actor/Gadget/Q702616_TriggerInTalk", 70900002, 0, points._Q702616_TriggerInTalkPoint_.pos, points._Q702616_TriggerInTalkPoint_.rot, true, false, 20385, nil, 0, 7026)
    actorMgr:CreateActorWithPos("Q702616_TriggerIn01", "Actor/Gadget/Q702616_TriggerIn01", 70900002, 0, points._Q702616_TriggerIn01Point_.pos, points._Q702616_TriggerIn01Point_.rot, true, false, 20385, nil, 0, 7026)
end

function Quest7026:OnSubFinish702616(arg1)
    print("OnSubFinish702616")
    this:NpcDestroyImmediately(20385, npcs.Npc17203.alias)
    this:ActorDestroy("Q702616_TriggerIn01", 7026)
end

function Quest7026:OnSubFailed702616(arg1)
    print("OnSubFailed702616")
    this:RecycleAllRes()
end

function Quest7026:OnSubStart702608(arg1)
    print("OnSubStart702608")
end

function Quest7026:OnSubFinish702608(arg1)
    print("OnSubFinish702608")
end

function Quest7026:OnSubStart702619(arg1)
    print("OnSubStart702619")
    this:NpcCreateWithNpcTrigger(npcs.Npc17203.id, 0, 60, 702619)
end

function Quest7026:OnSubFinish702619(arg1)
    print("OnSubFinish702619")
    this:NpcDestroyImmediately(20385, npcs.Npc17203.alias)
end

function Quest7026:OnSubStart702632(arg1)
    print("OnSubStart702632")
    this:QuestNarratorTask(datas.NarratorWithId_Q202619, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {702632})
    end)
end

function Quest7026:OnSubFinish702632(arg1)
    print("OnSubFinish702632")
end

function Quest7026:OnSubStart702620(arg1)
    print("OnSubStart702620")
end

function Quest7026:OnSubFinish702620(arg1)
    print("OnSubFinish702620")
end

function Quest7026:OnSubStart702621(arg1)
    print("OnSubStart702621")
    this:NpcCreateWithNpcTrigger(npcs.Npc17203.id, 0, 60, 702621)
end

function Quest7026:OnSubFinish702621(arg1)
    print("OnSubFinish702621")
    this:NpcDestroyImmediately(20385, npcs.Npc17203.alias)
end

function Quest7026:OnSubStart702633(arg1)
    print("OnSubStart702633")
    this:QuestNarratorTask(datas.NarratorWithId_Q702621, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {702633})
    end)
end

function Quest7026:OnSubFinish702633(arg1)
    print("OnSubFinish702633")
end

function Quest7026:OnSubStart702622(arg1)
    print("OnSubStart702622")
end

function Quest7026:OnSubFinish702622(arg1)
    print("OnSubFinish702622")
end

function Quest7026:OnSubStart702628(arg1)
    print("OnSubStart702628")
    this:DeployStoryByQuest(110702628)
end

function Quest7026:OnSubFinish702628(arg1)
    print("OnSubFinish702628")
    this:CancelStoryByQuest(110702628)
end

function Quest7026:OnSubFailed702628(arg1)
    print("OnSubFailed702628")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110702628)
end

function Quest7026:OnSubStart702605(arg1)
    print("OnSubStart702605")
    this:NpcCreateWithNpcTrigger(npcs.Npc1056.id, 0, 30, 702605)
end

function Quest7026:OnSubFinish702605(arg1)
    print("OnSubFinish702605")
    this:NpcDestroyImmediately(20385, npcs.Npc1056.alias)
end

function Quest7026:OnSubFailed702605(arg1)
    print("OnSubFailed702605")
    this:RecycleAllRes()
end

function Quest7026:OnSubStart702624(arg1)
    print("OnSubStart702624")
end

function Quest7026:OnSubFinish702624(arg1)
    print("OnSubFinish702624")
end

function Quest7026:OnSubFailed702624(arg1)
    print("OnSubFailed702624")
    this:RecycleAllRes()
end

function Quest7026:OnSubStart702606(arg1)
    print("OnSubStart702606")
    actorMgr:CreateActorWithPos("Q702606_TriggerInTalk", "Actor/Gadget/Q702606_TriggerInTalk", 70900002, 0, points._Q702606_TriggerInTalkPoint_.pos, points._Q702606_TriggerInTalkPoint_.rot, true, false, 20385, nil, 0, 7026)
    this:QuestNarratorTask(datas.NarratorWithId_Q702605, function(arg1)
        actorMgr:CreateActorWithPos("Q702606_TriggerIn", "Actor/Gadget/Q702606_TriggerIn", 70900002, 0, points._Q702606_TriggerInPoint_.pos, points._Q702606_TriggerInPoint_.rot, true, false, 20385, nil, 0, 7026)
    end)
end

function Quest7026:OnSubFinish702606(arg1)
    print("OnSubFinish702606")
    this:NpcDestroyImmediately(20385, npcs.Npc17203.alias)
    this:ClearNarratorTask()
    this:ActorDestroy("Q702606_TriggerIn", 7026)
end

function Quest7026:OnSubFailed702606(arg1)
    print("OnSubFailed702606")
    this:RecycleAllRes()
end

function Quest7026:OnSubStart702626(arg1)
    print("OnSubStart702626")
end

function Quest7026:OnSubFinish702626(arg1)
    print("OnSubFinish702626")
end

function Quest7026:OnSubStart702627(arg1)
    print("OnSubStart702627")
end

function Quest7026:OnSubFinish702627(arg1)
    print("OnSubFinish702627")
end

function Quest7026:OnSubStart702623(arg1)
    print("OnSubStart702623")
    if this:GetSubQuestState(702618) ~= 3 then
        this:NpcCreateWithNpcTriggerAndBlackscreen(702623, 0, 60, 0.5, npcs.Npc17203.id)
    end
end

function Quest7026:OnSubFinish702623(arg1)
    print("OnSubFinish702623")
    this:NpcDestroyImmediately(20385, npcs.Npc17203.alias)
end

function Quest7026:OnSubStart702625(arg1)
    print("OnSubStart702625")
    this:CreateQuestNpc(arg1, npcs.Npc17657.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17658.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17659.id, 0, false, 0)
end

function Quest7026:OnSubFinish702625(arg1)
    print("OnSubFinish702625")
end

function Quest7026:OnSubFailed702625(arg1)
    print("OnSubFailed702625")
    this:RecycleAllRes()
end

function Quest7026:OnSubStart702631(arg1)
    print("OnSubStart702631")
    this:NpcCreateWithNpcTrigger(npcs.Npc17203.id, 0, 30, 702631)
end

function Quest7026:OnSubFinish702631(arg1)
    print("OnSubFinish702631")
    this:NpcDestroyImmediately(20385, npcs.Npc17657.alias)
    this:NpcDestroyImmediately(20385, npcs.Npc17658.alias)
    this:NpcDestroyImmediately(20385, npcs.Npc17659.alias)
    this:NpcDestroyImmediately(20385, npcs.Npc17203.alias)
end

function Quest7026:OnSubFailed702631(arg1)
    print("OnSubFailed702631")
    this:RecycleAllRes()
end

function Quest7026:OnSubStart702618(arg1)
    print("OnSubStart702618")
    this:NpcCreateWithNpcTrigger(npcs.Npc17203.id, 0, 50, 702618)
    actorMgr:CreateActorWithPos("Q702618_TriggerIn", "Actor/Gadget/Q702618_TriggerIn", 70900002, 0, points._Q702618_TriggerInPoint_.pos, points._Q702618_TriggerInPoint_.rot, true, false, 20385, nil, 0, 7026)
end

function Quest7026:OnSubFinish702618(arg1)
    print("OnSubFinish702618")
    this:NpcDestroyImmediately(20385, npcs.Npc17203.alias)
    this:ActorDestroy("Q702618_TriggerIn", 7026)
end

function Quest7026:OnSubFailed702618(arg1)
    print("OnSubFailed702618")
    this:RecycleAllRes()
end

function Quest7026:OnSubStart702607(arg1)
    print("OnSubStart702607")
end

function Quest7026:OnSubFinish702607(arg1)
    print("OnSubFinish702607")
end

function Quest7026:OnSubFailed702607(arg1)
    print("OnSubFailed702607")
    this:RecycleAllRes()
end

function Quest7026:OnSubStart702609(arg1)
    print("OnSubStart702609")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17203.id, 0, 702609, 50, true)
    actorMgr:CreateActorWithPos("Q702607_TriggerIn", "Actor/Gadget/Q702607_TriggerIn", 70900002, 0, points._Q702607_TriggerInPoint_.pos, points._Q702607_TriggerInPoint_.rot, true, false, 20385, nil, 0, 7026)
    actorMgr:CreateActorWithPos("Q702609_TriggerIn", "Actor/Gadget/Q702609_TriggerIn", 70900002, 0, points._Q702609_TriggerInPoint_.pos, points._Q702609_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7026)
end

function Quest7026:OnSubFinish702609(arg1)
    print("OnSubFinish702609")
    this:NpcDestroyImmediately(20389, npcs.Npc17203.alias)
    this:ActorDestroy("Q702607_TriggerIn", 7026)
    this:ActorDestroy("Q702609_TriggerIn", 7026)
end

function Quest7026:OnSubStart702610(arg1)
    print("OnSubStart702610")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17203.id, 0, 702610, 15, true)
    actorMgr:CreateActorWithPos("Q702610_TriggerIn", "Actor/Gadget/Q702610_TriggerIn", 70900002, 0, points._Q702610_TriggerInPoint_.pos, points._Q702610_TriggerInPoint_.rot, true, false, 20389, nil, 0, 7026)
end

function Quest7026:OnSubFinish702610(arg1)
    print("OnSubFinish702610")
    this:NpcDestroyImmediately(20374, npcs.Npc17203.alias)
    this:ActorDestroy("Q702610_TriggerIn", 7026)
end

function Quest7026:OnSubStart702614(arg1)
    print("OnSubStart702614")
    actorUtils.FinishQuestWithParam({false}, {702614})
end

function Quest7026:OnSubFinish702614(arg1)
    print("OnSubFinish702614")
end

return Quest7026
