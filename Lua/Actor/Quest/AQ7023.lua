require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7023 = class("Quest7023", QuestActorProxy)
Quest7023.defaultAlias = "Quest7023"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7023:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7023:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["702301"] = self.OnSubStart702301,
        ["702302"] = self.OnSubStart702302,
        ["702303"] = self.OnSubStart702303,
        ["702305"] = self.OnSubStart702305,
        ["702306"] = self.OnSubStart702306,
        ["702307"] = self.OnSubStart702307,
        ["702308"] = self.OnSubStart702308,
        ["702309"] = self.OnSubStart702309,
        ["702304"] = self.OnSubStart702304,
        ["702310"] = self.OnSubStart702310,
        ["702312"] = self.OnSubStart702312,
        ["702313"] = self.OnSubStart702313,
        ["702314"] = self.OnSubStart702314,
        ["702315"] = self.OnSubStart702315,
        ["702317"] = self.OnSubStart702317,
        ["702318"] = self.OnSubStart702318,
        ["702319"] = self.OnSubStart702319,
        ["702320"] = self.OnSubStart702320,
        ["702321"] = self.OnSubStart702321,
        ["702311"] = self.OnSubStart702311,
        ["702322"] = self.OnSubStart702322,
        ["702323"] = self.OnSubStart702323,
        ["702324"] = self.OnSubStart702324
    }
end

function Quest7023:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["702301"] = self.OnSubFinish702301,
        ["702302"] = self.OnSubFinish702302,
        ["702303"] = self.OnSubFinish702303,
        ["702305"] = self.OnSubFinish702305,
        ["702306"] = self.OnSubFinish702306,
        ["702307"] = self.OnSubFinish702307,
        ["702308"] = self.OnSubFinish702308,
        ["702309"] = self.OnSubFinish702309,
        ["702304"] = self.OnSubFinish702304,
        ["702310"] = self.OnSubFinish702310,
        ["702312"] = self.OnSubFinish702312,
        ["702313"] = self.OnSubFinish702313,
        ["702314"] = self.OnSubFinish702314,
        ["702315"] = self.OnSubFinish702315,
        ["702317"] = self.OnSubFinish702317,
        ["702318"] = self.OnSubFinish702318,
        ["702319"] = self.OnSubFinish702319,
        ["702320"] = self.OnSubFinish702320,
        ["702321"] = self.OnSubFinish702321,
        ["702311"] = self.OnSubFinish702311,
        ["702322"] = self.OnSubFinish702322,
        ["702323"] = self.OnSubFinish702323,
        ["702324"] = self.OnSubFinish702324
    }
end

function Quest7023:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["702315"] = self.OnSubFailed702315, ["702320"] = self.OnSubFailed702320}
end

function Quest7023:Start()
    print("Start")
end

function Quest7023:OnDestroy()
    print("OnDestroy")
end

function Quest7023:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7023:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7023:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7023:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q702308_TriggerInRoom", 7023)
    this:ActorDestroy("Q702317_TriggerOutRoom", 7023)
    this:ActorDestroy("Q702317_TriggerIn", 7023)
    this:ActorDestroy("Q702307_TriggerIn", 7023)
    this:ActorDestroy("Q702314_TriggerInRoom", 7023)
    this:ActorDestroy("Q702318_TriggerIn", 7023)
    this:ActorDestroy("Q702318_TriggerIn02", 7023)
    this:ActorDestroy("Q702319_TriggerIn", 7023)
    this:ActorDestroy("Q702321_TriggerIn", 7023)
    this:ActorDestroy("Q702323_TriggerIn", 7023)
end

function Quest7023:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 702301 then
        actorUtils.FinishQuestWithParam({false}, {702301})
    end
end

function Quest7023:ActorDestroy(arg1, arg2)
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

function Quest7023:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7023:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7023:OnSubStart702301(arg1)
    print("OnSubStart702301")
    this:DeployRangeStoryByQuest(110702301, 20376, {x = 0, y = -1.898, z = 129.294}, 2000, 2120)
end

function Quest7023:OnSubFinish702301(arg1)
    print("OnSubFinish702301")
    actorMgr:GetActor("7031"):ClearNarratorTask()
end

function Quest7023:OnSubStart702302(arg1)
    print("OnSubStart702302")
    this:CreateQuestNpc(arg1, npcs.Npc17200.id, 0, false, 0)
    this:DeployRangeStoryByQuest(110702302, 20376, {x = 0, y = -1.898, z = 129.294}, 2000, 2120)
end

function Quest7023:OnSubFinish702302(arg1)
    print("OnSubFinish702302")
    this:NpcDestroyImmediately(20376, npcs.Npc17200.alias)
    this:CancelRangeStoryByQuest(110702302)
    this:CancelRangeStoryByQuest(110702301)
end

function Quest7023:OnSubStart702303(arg1)
    print("OnSubStart702303")
end

function Quest7023:OnSubFinish702303(arg1)
    print("OnSubFinish702303")
    this:SetNavigationByMainId(7023, true)
end

function Quest7023:OnSubStart702305(arg1)
    print("OnSubStart702305")
end

function Quest7023:OnSubFinish702305(arg1)
    print("OnSubFinish702305")
end

function Quest7023:OnSubStart702306(arg1)
    print("OnSubStart702306")
end

function Quest7023:OnSubFinish702306(arg1)
    print("OnSubFinish702306")
    this:SetNavigationByMainId(7023, true)
    this:AfterMainPageActiveSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_Q702306, nil)
    end, true)
end

function Quest7023:OnSubStart702307(arg1)
    print("OnSubStart702307")
    actorMgr:CreateActorWithPos("Q702307_TriggerIn", "Actor/Gadget/Q702307_TriggerIn", 70900002, 0, points._Q702307_TriggerInPoint_.pos, points._Q702307_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7023)
end

function Quest7023:OnSubFinish702307(arg1)
    print("OnSubFinish702307")
    this:ActorDestroy("Q702307_TriggerIn", 7023)
    this:ClearNarratorTask()
    this:QuestNarratorTask(datas.NarratorWithId_Q702302, nil)
end

function Quest7023:OnSubStart702308(arg1)
    print("OnSubStart702308")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17200.id, 0, 702308, 50, true)
    actorMgr:CreateActorWithPos("Q702308_TriggerInRoom", "Actor/Gadget/Q702308_TriggerInRoom", 70900002, 0, points._Q702308_TriggerInRoomPoint_.pos, points._Q702308_TriggerInRoomPoint_.rot, true, false, 20374, nil, 0, 7023)
    this:DeployStoryByQuest(110702308)
end

function Quest7023:OnSubFinish702308(arg1)
    print("OnSubFinish702308")
    this:NpcDestroyImmediately(20376, npcs.Npc17200.alias)
    this:ActorDestroy("Q702308_TriggerInRoom", 7023)
    this:CancelStoryByQuest(110702308)
    this:ClearNarratorTask()
end

function Quest7023:OnSubStart702309(arg1)
    print("OnSubStart702309")
    this:CreateQuestNpc(arg1, npcs.Npc1335.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1345.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1334.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1333.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1332.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1331.id, 0, false, 0)
end

function Quest7023:OnSubFinish702309(arg1)
    print("OnSubFinish702309")
end

function Quest7023:OnSubStart702304(arg1)
    print("OnSubStart702304")
end

function Quest7023:OnSubFinish702304(arg1)
    print("OnSubFinish702304")
    this:NpcDestroyImmediately(20376, npcs.Npc1331.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1332.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1333.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1335.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1334.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1345.alias)
end

function Quest7023:OnSubStart702310(arg1)
    print("OnSubStart702310")
end

function Quest7023:OnSubFinish702310(arg1)
    print("OnSubFinish702310")
    this:SetNavigationByMainId(7023, true)
end

function Quest7023:OnSubStart702312(arg1)
    print("OnSubStart702312")
end

function Quest7023:OnSubFinish702312(arg1)
    print("OnSubFinish702312")
end

function Quest7023:OnSubStart702313(arg1)
    print("OnSubStart702313")
end

function Quest7023:OnSubFinish702313(arg1)
    print("OnSubFinish702313")
    this:SetNavigationByMainId(7023, true)
end

function Quest7023:OnSubStart702314(arg1)
    print("OnSubStart702314")
    actorMgr:CreateActorWithPos("Q702314_TriggerInRoom", "Actor/Gadget/Q702314_TriggerInRoom", 70900002, 0, points._Q702314_TriggerInRoomPoint_.pos, points._Q702314_TriggerInRoomPoint_.rot, true, false, 20374, nil, 0, 7023)
end

function Quest7023:OnSubFinish702314(arg1)
    print("OnSubFinish702314")
    this:ActorDestroy("Q702314_TriggerInRoom", 7023)
end

function Quest7023:OnSubStart702315(arg1)
    print("OnSubStart702315")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17200.id, 0, 702315, 50, true)
end

function Quest7023:OnSubFinish702315(arg1)
    print("OnSubFinish702315")
    this:NpcDestroyImmediately(20376, npcs.Npc17200.alias)
end

function Quest7023:OnSubFailed702315(arg1)
    print("OnSubFailed702315")
    this:RecycleAllRes()
end

function Quest7023:OnSubStart702317(arg1)
    print("OnSubStart702317")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.3, npcs.Npc17200.id, 0, 702317, 50, true)
    actorMgr:CreateActorWithPos("Q702317_TriggerOutRoom", "Actor/Gadget/Q702317_TriggerOutRoom", 70900002, 0, points._Q702317_TriggerOutRoomPoint_.pos, points._Q702317_TriggerOutRoomPoint_.rot, true, false, 20376, nil, 0, 7023)
    actorMgr:CreateActorWithPos("Q702317_TriggerIn", "Actor/Gadget/Q702317_TriggerIn", 70900002, 0, points._Q702317_TriggerInPoint_.pos, points._Q702317_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7023)
    this:DeployStoryByQuest(110702317)
end

function Quest7023:OnSubFinish702317(arg1)
    print("OnSubFinish702317")
    this:NpcDestroyImmediately(20374, npcs.Npc17200.alias)
    this:ActorDestroy("Q702317_TriggerOutRoom", 7023)
    this:ActorDestroy("Q702317_TriggerIn", 7023)
    this:CancelStoryByQuest(110702317)
end

function Quest7023:OnSubStart702318(arg1)
    print("OnSubStart702318")
    actorMgr:CreateActorWithPos("Q702318_TriggerIn02", "Actor/Gadget/Q702318_TriggerIn02", 70900002, 0, points._Q702318_TriggerIn02Point_.pos, points._Q702318_TriggerIn02Point_.rot, true, false, 20374, nil, 0, 7023)
    actorMgr:CreateActorWithPos("Q702318_TriggerIn", "Actor/Gadget/Q702318_TriggerIn", 70900002, 0, points._Q702318_TriggerInPoint_.pos, points._Q702318_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7023)
end

function Quest7023:OnSubFinish702318(arg1)
    print("OnSubFinish702318")
    this:ActorDestroy("Q702318_TriggerIn", 7023)
    this:ActorDestroy("Q702318_TriggerIn02", 7023)
end

function Quest7023:OnSubStart702319(arg1)
    print("OnSubStart702319")
    actorMgr:CreateActorWithPos("Q702319_TriggerIn", "Actor/Gadget/Q702319_TriggerIn", 70900002, 0, points._Q702319_TriggerInPoint_.pos, points._Q702319_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7023)
end

function Quest7023:OnSubFinish702319(arg1)
    print("OnSubFinish702319")
    this:ActorDestroy("Q702319_TriggerIn", 7023)
end

function Quest7023:OnSubStart702320(arg1)
    print("OnSubStart702320")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17200.id, 0, 702320, 50, true)
end

function Quest7023:OnSubFinish702320(arg1)
    print("OnSubFinish702320")
    this:NpcDestroyImmediately(20389, npcs.Npc17200.alias)
end

function Quest7023:OnSubFailed702320(arg1)
    print("OnSubFailed702320")
    this:RecycleAllRes()
end

function Quest7023:OnSubStart702321(arg1)
    print("OnSubStart702321")
    if sceneData.currSceneID == 20389 then
        this:PlayerEnterDungeonByData({entrySceneId = 20389, pointId = 1, dungeonId = 1345, questId = 702321, questPointCfgId = 1}, datas.__EmbedClientConfig_18, nil, nil)
    end

    actorMgr:CreateActorWithPos("Q702321_TriggerIn", "Actor/Gadget/Q702321_TriggerIn", 70900002, 0, points._Q702321_TriggerInPoint_.pos, points._Q702321_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7023)
end

function Quest7023:OnSubFinish702321(arg1)
    print("OnSubFinish702321")
end

function Quest7023:OnSubStart702311(arg1)
    print("OnSubStart702311")
end

function Quest7023:OnSubFinish702311(arg1)
    print("OnSubFinish702311")
end

function Quest7023:OnSubStart702322(arg1)
    print("OnSubStart702322")
end

function Quest7023:OnSubFinish702322(arg1)
    print("OnSubFinish702322")
end

function Quest7023:OnSubStart702323(arg1)
    print("OnSubStart702323")
    actorMgr:CreateActorWithPos("Q702323_TriggerIn", "Actor/Gadget/Q702323_TriggerIn", 70900002, 0, points._Q702323_TriggerInPoint_.pos, points._Q702323_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7023)
end

function Quest7023:OnSubFinish702323(arg1)
    print("OnSubFinish702323")
    this:ActorDestroy("Q702323_TriggerIn", 7023)
end

function Quest7023:OnSubStart702324(arg1)
    print("OnSubStart702324")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17200.id, 0, 702324, 40, true)
end

function Quest7023:OnSubFinish702324(arg1)
    print("OnSubFinish702324")
    this:NpcDestroyImmediately(20374, npcs.Npc17200.alias)
end

return Quest7023
