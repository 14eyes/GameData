require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77259 = class("Quest77259", QuestActorProxy)
Quest77259.defaultAlias = "Quest77259"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77259:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77259:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7725901"] = self.OnSubStart7725901,
        ["7725902"] = self.OnSubStart7725902,
        ["7725903"] = self.OnSubStart7725903,
        ["7725904"] = self.OnSubStart7725904,
        ["7725905"] = self.OnSubStart7725905
    }
end

function Quest77259:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7725901"] = self.OnSubFinish7725901,
        ["7725902"] = self.OnSubFinish7725902,
        ["7725903"] = self.OnSubFinish7725903,
        ["7725904"] = self.OnSubFinish7725904,
        ["7725905"] = self.OnSubFinish7725905
    }
end

function Quest77259:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77259:Start()
    print("Start")
end

function Quest77259:OnDestroy()
    print("OnDestroy")
end

function Quest77259:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77259:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77259:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77259:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q77259Trigger", 77259)
    this:ActorDestroy("Q77259Trigger_1", 77259)
    this:ActorDestroy("Q77259Trigger_2", 77259)
    this:BanCrowdNpc(3712, 14, datas.InstanceIDList_1, false, true)
end

function Quest77259:ActorDestroy(arg1, arg2)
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

function Quest77259:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77259:OnSubStart7725901(arg1)
    print("OnSubStart7725901")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77259):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77259):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17598.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17598.alias, 77259):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17598.alias, 77259):DisableInteeHeadCtrl(true)
    this:NotifyTo(npcs.Npc3449.alias, 1, true)
    this:BanCrowdNpc(3712, 14, datas.InstanceIDList_1, true, true)
    actorMgr:CreateActorWithPos("Q77259Trigger", "Actor/Gadget/Q77259Trigger", 70900002, 0, points._Q77259TriggerPoint_.pos, points._Q77259TriggerPoint_.rot, true, false, 3, nil, 0, 77259)
end

function Quest77259:OnSubFinish7725901(arg1)
    print("OnSubFinish7725901")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17532.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17598.alias)
end

function Quest77259:OnSubStart7725902(arg1)
    print("OnSubStart7725902")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
    this:NotifyTo(npcs.Npc3449.alias, 1, true)
    this:BanCrowdNpc(3712, 14, datas.InstanceIDList_1, true, true)
    actorMgr:CreateActorWithPos("Q77259Trigger_1", "Actor/Gadget/Q77259Trigger_1", 70900002, 0, points._Q77259Trigger_1Point_.pos, points._Q77259Trigger_1Point_.rot, true, false, 1162, nil, 0, 77259)
    this:AfterMainPageActiveSafeCall(function(arg1)
        if this:GetQuestVar(7725902, 1) == 0 then
            this:QuestNarratorTask(datas.NarratorWithId_7725901, function(arg1)
                this:SetQuestVarByMainId(1, 1)
            end)
        end
    end, true)
end

function Quest77259:OnSubFinish7725902(arg1)
    print("OnSubFinish7725902")
    this:LightNotifyTo(npcs.Npc3449.alias, 0, true)
    this:BanCrowdNpc(3712, 14, datas.InstanceIDList_1, false, true)
    this:ClearNarratorTask()
    this:StopNarrator()
end

function Quest77259:OnSubStart7725903(arg1)
    print("OnSubStart7725903")
    this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77259):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77259):DisableInteeHeadCtrl(true)
end

function Quest77259:OnSubFinish7725903(arg1)
    print("OnSubFinish7725903")
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
end

function Quest77259:OnSubStart7725904(arg1)
    print("OnSubStart7725904")
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77259):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77259):DisableInteeHeadCtrl(true)
end

function Quest77259:OnSubFinish7725904(arg1)
    print("OnSubFinish7725904")
end

function Quest77259:OnSubStart7725905(arg1)
    print("OnSubStart7725905")
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77259):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77259):DisableInteeHeadCtrl(true)
    actorMgr:CreateActorWithPos("Q77259Trigger_2", "Actor/Gadget/Q77259Trigger_2", 70900002, 0, points._Q77259Trigger_2Point_.pos, points._Q77259Trigger_2Point_.rot, true, false, 1162, nil, 0, 77259)
end

function Quest77259:OnSubFinish7725905(arg1)
    print("OnSubFinish7725905")
    this:NpcDestroyImmediately(1162, npcs.Npc17532.alias)
end

return Quest77259
