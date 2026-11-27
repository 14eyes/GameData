require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77241 = class("Quest77241", QuestActorProxy)
Quest77241.defaultAlias = "Quest77241"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77241:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77241:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7724101"] = self.OnSubStart7724101,
        ["7724119"] = self.OnSubStart7724119,
        ["7724113"] = self.OnSubStart7724113,
        ["7724118"] = self.OnSubStart7724118,
        ["7724102"] = self.OnSubStart7724102,
        ["7724114"] = self.OnSubStart7724114,
        ["7724103"] = self.OnSubStart7724103,
        ["7724104"] = self.OnSubStart7724104,
        ["7724120"] = self.OnSubStart7724120,
        ["7724121"] = self.OnSubStart7724121,
        ["7724105"] = self.OnSubStart7724105,
        ["7724106"] = self.OnSubStart7724106,
        ["7724117"] = self.OnSubStart7724117,
        ["7724107"] = self.OnSubStart7724107,
        ["7724122"] = self.OnSubStart7724122,
        ["7724116"] = self.OnSubStart7724116,
        ["7724108"] = self.OnSubStart7724108,
        ["7724109"] = self.OnSubStart7724109,
        ["7724110"] = self.OnSubStart7724110,
        ["7724111"] = self.OnSubStart7724111,
        ["7724112"] = self.OnSubStart7724112,
        ["7724115"] = self.OnSubStart7724115
    }
end

function Quest77241:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7724101"] = self.OnSubFinish7724101,
        ["7724119"] = self.OnSubFinish7724119,
        ["7724113"] = self.OnSubFinish7724113,
        ["7724118"] = self.OnSubFinish7724118,
        ["7724102"] = self.OnSubFinish7724102,
        ["7724114"] = self.OnSubFinish7724114,
        ["7724103"] = self.OnSubFinish7724103,
        ["7724104"] = self.OnSubFinish7724104,
        ["7724120"] = self.OnSubFinish7724120,
        ["7724121"] = self.OnSubFinish7724121,
        ["7724105"] = self.OnSubFinish7724105,
        ["7724106"] = self.OnSubFinish7724106,
        ["7724117"] = self.OnSubFinish7724117,
        ["7724107"] = self.OnSubFinish7724107,
        ["7724122"] = self.OnSubFinish7724122,
        ["7724116"] = self.OnSubFinish7724116,
        ["7724108"] = self.OnSubFinish7724108,
        ["7724109"] = self.OnSubFinish7724109,
        ["7724110"] = self.OnSubFinish7724110,
        ["7724111"] = self.OnSubFinish7724111,
        ["7724112"] = self.OnSubFinish7724112,
        ["7724115"] = self.OnSubFinish7724115
    }
end

function Quest77241:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7724102"] = self.OnSubFailed7724102,
        ["7724117"] = self.OnSubFailed7724117,
        ["7724110"] = self.OnSubFailed7724110
    }
end

function Quest77241:Start()
    print("Start")
end

function Quest77241:OnDestroy()
    print("OnDestroy")
end

function Quest77241:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77241:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77241:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77241:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7724101Trigger", 77241)
    this:ActorDestroy("Q7724103Trigger", 77241)
    this:ActorDestroy("Q7724106Trigger", 77241)
    this:ActorDestroy("Q7724109Trigger", 77241)
    this:ActorDestroy("Q7724118Trigger", 77241)
    this:ActorDestroy("Q7724122Trigger", 77241)
    this:BanCrowdNpc(3719, 1, datas.InstanceIDList, false, true)
    this:BanCrowdNpc(3721, 29, datas.InstanceIDList_2, false, true)
end

function Quest77241:ActorDestroy(arg1, arg2)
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

function Quest77241:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77241:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77241:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77241:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77241:OnSubStart7724101(arg1)
    print("OnSubStart7724101")
    actorMgr:CreateActorWithPos("Q7724101Trigger", "Actor/Gadget/Q7724101Trigger", 70900002, 0, points._Q7724101TriggerPoint_.pos, points._Q7724101TriggerPoint_.rot, true, false, 1164, nil, 0, 77241)
end

function Quest77241:OnSubFinish7724101(arg1)
    print("OnSubFinish7724101")
    this:SetNavigationByMainId(77241, true)
end

function Quest77241:OnSubStart7724119(arg1)
    print("OnSubStart7724119")
    this:NpcCreateWithNpcTrigger(npcs.Npc1338.id, 0, 60, 7724119)
end

function Quest77241:OnSubFinish7724119(arg1)
    print("OnSubFinish7724119")
    this:NpcDestroyImmediately(1164, npcs.Npc1338.alias)
end

function Quest77241:OnSubStart7724113(arg1)
    print("OnSubStart7724113")
    this:NpcCreateWithNpcTrigger(npcs.Npc1338.id, 0, 10, 7724113)
end

function Quest77241:OnSubFinish7724113(arg1)
    print("OnSubFinish7724113")
end

function Quest77241:OnSubStart7724118(arg1)
    print("OnSubStart7724118")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7724118Trigger", "Actor/Gadget/Q7724118Trigger", 70900002, 0, points._Q7724118TriggerPoint_.pos, points._Q7724118TriggerPoint_.rot, true, false, 3, nil, 0, 77241)
end

function Quest77241:OnSubFinish7724118(arg1)
    print("OnSubFinish7724118")
end

function Quest77241:OnSubStart7724102(arg1)
    print("OnSubStart7724102")
end

function Quest77241:OnSubFinish7724102(arg1)
    print("OnSubFinish7724102")
end

function Quest77241:OnSubFailed7724102(arg1)
    print("OnSubFailed7724102")
    this:RecycleAllRes()
end

function Quest77241:OnSubStart7724114(arg1)
    print("OnSubStart7724114")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7724114, 0, 15, 1, npcs.Npc1338.id)
end

function Quest77241:OnSubFinish7724114(arg1)
    print("OnSubFinish7724114")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
end

function Quest77241:OnSubStart7724103(arg1)
    print("OnSubStart7724103")
    actorMgr:CreateActorWithPos("Q7724103Trigger", "Actor/Gadget/Q7724103Trigger", 70900002, 0, points._Q7724103TriggerPoint_.pos, points._Q7724103TriggerPoint_.rot, true, false, 3, nil, 0, 77241)
    this:BanCrowdNpc(3719, 1, datas.InstanceIDList, true, true)
end

function Quest77241:OnSubFinish7724103(arg1)
    print("OnSubFinish7724103")
end

function Quest77241:OnSubStart7724104(arg1)
    print("OnSubStart7724104")
    this:NpcCreateWithNpcTrigger(npcs.Npc17295.id, 0, 10, 7724104)
    this:BanCrowdNpc(3719, 1, datas.InstanceIDList, true, true)
end

function Quest77241:OnSubFinish7724104(arg1)
    print("OnSubFinish7724104")
    this:NpcDestroyImmediately(3, npcs.Npc17295.alias)
end

function Quest77241:OnSubStart7724120(arg1)
    print("OnSubStart7724120")
end

function Quest77241:OnSubFinish7724120(arg1)
    print("OnSubFinish7724120")
end

function Quest77241:OnSubStart7724121(arg1)
    print("OnSubStart7724121")
end

function Quest77241:OnSubFinish7724121(arg1)
    print("OnSubFinish7724121")
end

function Quest77241:OnSubStart7724105(arg1)
    print("OnSubStart7724105")
    this:NpcCreateWithNpcTrigger(npcs.Npc1338.id, 0, 15, 7724105)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77241):DoFreeStyle(1120, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc17575.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17575.alias, 77241):DoFreeStyle(1170, true, nil, true, true, false, false)
    this:BanCrowdNpc(3721, 29, datas.InstanceIDList_2, true, true)
    this:BanCrowdNpc(3719, 1, datas.InstanceIDList, true, true)
end

function Quest77241:OnSubFinish7724105(arg1)
    print("OnSubFinish7724105")
    this:BanCrowdNpc(3721, 29, datas.InstanceIDList_2, false, true)
    this:BanCrowdNpc(3719, 1, datas.InstanceIDList, false, true)
    this:ActionSafeCall(function(arg1)
        this:NpcDestroyImmediately(3, npcs.Npc17575.alias)
    end)
end

function Quest77241:OnSubStart7724106(arg1)
    print("OnSubStart7724106")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7724106Trigger", "Actor/Gadget/Q7724106Trigger", 70900002, 0, points._Q7724106TriggerPoint_.pos, points._Q7724106TriggerPoint_.rot, true, false, 3, nil, 0, 77241)
    this:DeployStoryByQuest(147724101)
end

function Quest77241:OnSubFinish7724106(arg1)
    print("OnSubFinish7724106")
end

function Quest77241:OnSubStart7724117(arg1)
    print("OnSubStart7724117")
end

function Quest77241:OnSubFinish7724117(arg1)
    print("OnSubFinish7724117")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
end

function Quest77241:OnSubFailed7724117(arg1)
    print("OnSubFailed7724117")
    this:RecycleAllRes()
end

function Quest77241:OnSubStart7724107(arg1)
    print("OnSubStart7724107")
    this:NpcCreateWithNpcTrigger(npcs.Npc17295.id, 0, 10, 7724107)
    this:DeployStoryByQuest(147724101)
end

function Quest77241:OnSubFinish7724107(arg1)
    print("OnSubFinish7724107")
    this:NpcDestroyImmediately(3, npcs.Npc17295.alias)
end

function Quest77241:OnSubStart7724122(arg1)
    print("OnSubStart7724122")
    actorMgr:CreateActorWithPos("Q7724122Trigger", "Actor/Gadget/Q7724122Trigger", 70900002, 0, points._Q7724122TriggerPoint_.pos, points._Q7724122TriggerPoint_.rot, true, false, 3, nil, 0, 77241)
    this:DeployStoryByQuest(147724101)
end

function Quest77241:OnSubFinish7724122(arg1)
    print("OnSubFinish7724122")
end

function Quest77241:OnSubStart7724116(arg1)
    print("OnSubStart7724116")
end

function Quest77241:OnSubFinish7724116(arg1)
    print("OnSubFinish7724116")
    this:ActionSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_7724107, nil)
    end)
end

function Quest77241:OnSubStart7724108(arg1)
    print("OnSubStart7724108")
    this:NpcCreateWithNpcTrigger(npcs.Npc1338.id, 0, 10, 7724108)
    this:DeployStoryByQuest(147724101)
end

function Quest77241:OnSubFinish7724108(arg1)
    print("OnSubFinish7724108")
end

function Quest77241:OnSubStart7724109(arg1)
    print("OnSubStart7724109")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7724109Trigger", "Actor/Gadget/Q7724109Trigger", 70900002, 0, points._Q7724109TriggerPoint_.pos, points._Q7724109TriggerPoint_.rot, true, false, 3, nil, 0, 77241)
    this:DeployStoryByQuest(147724101)
end

function Quest77241:OnSubFinish7724109(arg1)
    print("OnSubFinish7724109")
end

function Quest77241:OnSubStart7724110(arg1)
    print("OnSubStart7724110")
end

function Quest77241:OnSubFinish7724110(arg1)
    print("OnSubFinish7724110")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
end

function Quest77241:OnSubFailed7724110(arg1)
    print("OnSubFailed7724110")
    this:RecycleAllRes()
end

function Quest77241:OnSubStart7724111(arg1)
    print("OnSubStart7724111")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1338.id, 0, 7724111, 15, true)
    this:DeployStoryByQuest(147724101)
end

function Quest77241:OnSubFinish7724111(arg1)
    print("OnSubFinish7724111")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
    this:CancelStoryByQuest(147724101)
end

function Quest77241:OnSubStart7724112(arg1)
    print("OnSubStart7724112")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7724112, 0, 15, 1, npcs.Npc1338.id)
end

function Quest77241:OnSubFinish7724112(arg1)
    print("OnSubFinish7724112")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
end

function Quest77241:OnSubStart7724115(arg1)
    print("OnSubStart7724115")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7724115, 0, 60, 1, npcs.Npc1338.id)
end

function Quest77241:OnSubFinish7724115(arg1)
    print("OnSubFinish7724115")
    this:NpcDestroyImmediately(1164, npcs.Npc1338.alias)
end

return Quest77241
