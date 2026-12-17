require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77260 = class("Quest77260", QuestActorProxy)
Quest77260.defaultAlias = "Quest77260"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77260:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77260:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7726001"] = self.OnSubStart7726001,
        ["7726002"] = self.OnSubStart7726002,
        ["7726003"] = self.OnSubStart7726003,
        ["7726014"] = self.OnSubStart7726014,
        ["7726004"] = self.OnSubStart7726004,
        ["7726009"] = self.OnSubStart7726009,
        ["7726015"] = self.OnSubStart7726015,
        ["7726005"] = self.OnSubStart7726005,
        ["7726010"] = self.OnSubStart7726010,
        ["7726006"] = self.OnSubStart7726006,
        ["7726011"] = self.OnSubStart7726011,
        ["7726008"] = self.OnSubStart7726008,
        ["7726012"] = self.OnSubStart7726012,
        ["7726013"] = self.OnSubStart7726013,
        ["7726007"] = self.OnSubStart7726007
    }
end

function Quest77260:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7726001"] = self.OnSubFinish7726001,
        ["7726002"] = self.OnSubFinish7726002,
        ["7726003"] = self.OnSubFinish7726003,
        ["7726014"] = self.OnSubFinish7726014,
        ["7726004"] = self.OnSubFinish7726004,
        ["7726009"] = self.OnSubFinish7726009,
        ["7726015"] = self.OnSubFinish7726015,
        ["7726005"] = self.OnSubFinish7726005,
        ["7726010"] = self.OnSubFinish7726010,
        ["7726006"] = self.OnSubFinish7726006,
        ["7726011"] = self.OnSubFinish7726011,
        ["7726008"] = self.OnSubFinish7726008,
        ["7726012"] = self.OnSubFinish7726012,
        ["7726013"] = self.OnSubFinish7726013,
        ["7726007"] = self.OnSubFinish7726007
    }
end

function Quest77260:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7726004"] = self.OnSubFailed7726004,
        ["7726009"] = self.OnSubFailed7726009,
        ["7726015"] = self.OnSubFailed7726015,
        ["7726005"] = self.OnSubFailed7726005,
        ["7726006"] = self.OnSubFailed7726006,
        ["7726008"] = self.OnSubFailed7726008,
        ["7726013"] = self.OnSubFailed7726013
    }
end

function Quest77260:Start()
    print("Start")
end

function Quest77260:OnDestroy()
    print("OnDestroy")
end

function Quest77260:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77260:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77260:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77260:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q77260Trigger_5", 77260)
    this:ActorDestroy("Q77260Trigger_3", 77260)
    this:ActorDestroy("Q77260Trigger_4", 77260)
    this:ActorDestroy("Q77260Trigger_2", 77260)
    this:ActorDestroy("Q77260Trigger", 77260)
    this:ActorDestroy("Q77260Trigger_1", 77260)
end

function Quest77260:ActorDestroy(arg1, arg2)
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

function Quest77260:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77260:OnSubStart7726001(arg1)
    print("OnSubStart7726001")
    actorUtils.FinishQuestWithParam({false}, {7726001})
end

function Quest77260:OnSubFinish7726001(arg1)
    print("OnSubFinish7726001")
end

function Quest77260:OnSubStart7726002(arg1)
    print("OnSubStart7726002")
end

function Quest77260:OnSubFinish7726002(arg1)
    print("OnSubFinish7726002")
end

function Quest77260:OnSubStart7726003(arg1)
    print("OnSubStart7726003")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77260):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77260):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DoFreeStyle(1170, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DisableInteeHeadCtrl(true)
    actorMgr:CreateActorWithPos("Q77260Trigger_5", "Actor/Gadget/Q77260Trigger_5", 70900002, 0, points._Q77260Trigger_5Point_.pos, points._Q77260Trigger_5Point_.rot, true, false, 1162, nil, 0, 77260)
    this:AfterMainPageActiveSafeCall(function(arg1)
        if this:GetQuestVar(7726003, 1) == 0 then
            this:QuestNarratorTask(datas.NarratorWithId_7726001, function(arg1)
                this:SetQuestVarByMainId(1, 1)
                this:SetNavigationByMainId(77260, true)
            end)
        end
    end, true)
end

function Quest77260:OnSubFinish7726003(arg1)
    print("OnSubFinish7726003")
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
end

function Quest77260:OnSubStart7726014(arg1)
    print("OnSubStart7726014")
    this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1060.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1060.alias, 77260):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1062.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DisableInteeHeadCtrl(true)
    actorMgr:CreateActorWithPos("Q77260Trigger", "Actor/Gadget/Q77260Trigger", 70900002, 0, points._Q77260TriggerPoint_.pos, points._Q77260TriggerPoint_.rot, true, false, 1162, nil, 0, 77260)
end

function Quest77260:OnSubFinish7726014(arg1)
    print("OnSubFinish7726014")
end

function Quest77260:OnSubStart7726004(arg1)
    print("OnSubStart7726004")
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1060.alias, 77260):DisableInteeHeadCtrl(true)
    this:DeployStoryByQuest(147726000)
end

function Quest77260:OnSubFinish7726004(arg1)
    print("OnSubFinish7726004")
    this:CancelStoryByQuest(147726000)
end

function Quest77260:OnSubFailed7726004(arg1)
    print("OnSubFailed7726004")
    this:RecycleAllRes()
    this:CancelStoryByQuest(147726000)
end

function Quest77260:OnSubStart7726009(arg1)
    print("OnSubStart7726009")
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1060.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DisableInteeHeadCtrl(true)
    actorMgr:CreateActorWithPos("Q77260Trigger_2", "Actor/Gadget/Q77260Trigger_2", 70900002, 0, points._Q77260Trigger_2Point_.pos, points._Q77260Trigger_2Point_.rot, true, false, 1162, nil, 0, 77260)
end

function Quest77260:OnSubFinish7726009(arg1)
    print("OnSubFinish7726009")
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
end

function Quest77260:OnSubFailed7726009(arg1)
    print("OnSubFailed7726009")
    this:RecycleAllRes()
end

function Quest77260:OnSubStart7726015(arg1)
    print("OnSubStart7726015")
    this:GetQuestNpcActor(npcs.Npc1060.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DisableInteeHeadCtrl(true)
    actorMgr:CreateActorWithPos("Q77260Trigger_1", "Actor/Gadget/Q77260Trigger_1", 70900002, 0, points._Q77260Trigger_1Point_.pos, points._Q77260Trigger_1Point_.rot, true, false, 1162, nil, 0, 77260)
end

function Quest77260:OnSubFinish7726015(arg1)
    print("OnSubFinish7726015")
end

function Quest77260:OnSubFailed7726015(arg1)
    print("OnSubFailed7726015")
    this:RecycleAllRes()
end

function Quest77260:OnSubStart7726005(arg1)
    print("OnSubStart7726005")
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1060.alias, 77260):DisableInteeHeadCtrl(true)
    this:DeployStoryByQuest(147726001)
end

function Quest77260:OnSubFinish7726005(arg1)
    print("OnSubFinish7726005")
end

function Quest77260:OnSubFailed7726005(arg1)
    print("OnSubFailed7726005")
    this:RecycleAllRes()
end

function Quest77260:OnSubStart7726010(arg1)
    print("OnSubStart7726010")
end

function Quest77260:OnSubFinish7726010(arg1)
    print("OnSubFinish7726010")
    this:QuestNarratorTask(datas.NarratorWithId_7726002, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7726005})
    end)
end

function Quest77260:OnSubStart7726006(arg1)
    print("OnSubStart7726006")
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1060.alias, 77260):DisableInteeHeadCtrl(true)
    this:DeployStoryByQuest(147726001)
end

function Quest77260:OnSubFinish7726006(arg1)
    print("OnSubFinish7726006")
end

function Quest77260:OnSubFailed7726006(arg1)
    print("OnSubFailed7726006")
    this:RecycleAllRes()
end

function Quest77260:OnSubStart7726011(arg1)
    print("OnSubStart7726011")
end

function Quest77260:OnSubFinish7726011(arg1)
    print("OnSubFinish7726011")
    this:QuestNarratorTask(datas.NarratorWithId_7726003, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7726006})
    end)
end

function Quest77260:OnSubStart7726008(arg1)
    print("OnSubStart7726008")
    this:GetQuestNpcActor(npcs.Npc1060.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DisableInteeHeadCtrl(true)
    this:DeployStoryByQuest(147726001)
    actorMgr:CreateActorWithPos("Q77260Trigger_4", "Actor/Gadget/Q77260Trigger_4", 70900002, 0, points._Q77260Trigger_4Point_.pos, points._Q77260Trigger_4Point_.rot, true, false, 1162, nil, 0, 77260)
end

function Quest77260:OnSubFinish7726008(arg1)
    print("OnSubFinish7726008")
end

function Quest77260:OnSubFailed7726008(arg1)
    print("OnSubFailed7726008")
    this:RecycleAllRes()
end

function Quest77260:OnSubStart7726012(arg1)
    print("OnSubStart7726012")
end

function Quest77260:OnSubFinish7726012(arg1)
    print("OnSubFinish7726012")
end

function Quest77260:OnSubStart7726013(arg1)
    print("OnSubStart7726013")
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DisableInteeHeadCtrl(true)
    this:QuestNarratorTask(datas.NarratorWithId_7726005, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7726013})
    end)
end

function Quest77260:OnSubFinish7726013(arg1)
    print("OnSubFinish7726013")
    this:CancelStoryByQuest(147726001)
end

function Quest77260:OnSubFailed7726013(arg1)
    print("OnSubFailed7726013")
    this:RecycleAllRes()
end

function Quest77260:OnSubStart7726007(arg1)
    print("OnSubStart7726007")
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77260):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1060.alias, 77260):DisableInteeHeadCtrl(true)
    actorMgr:CreateActorWithPos("Q77260Trigger_3", "Actor/Gadget/Q77260Trigger_3", 70900002, 0, points._Q77260Trigger_3Point_.pos, points._Q77260Trigger_3Point_.rot, true, false, 1162, nil, 0, 77260)
end

function Quest77260:OnSubFinish7726007(arg1)
    print("OnSubFinish7726007")
    this:NpcDestroyImmediately(1162, npcs.Npc17532.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1062.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1060.alias)
end

return Quest77260
