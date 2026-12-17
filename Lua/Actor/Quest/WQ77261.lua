require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77261 = class("Quest77261", QuestActorProxy)
Quest77261.defaultAlias = "Quest77261"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77261:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77261:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7726101"] = self.OnSubStart7726101,
        ["7726102"] = self.OnSubStart7726102,
        ["7726103"] = self.OnSubStart7726103,
        ["7726104"] = self.OnSubStart7726104,
        ["7726105"] = self.OnSubStart7726105
    }
end

function Quest77261:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7726101"] = self.OnSubFinish7726101,
        ["7726102"] = self.OnSubFinish7726102,
        ["7726103"] = self.OnSubFinish7726103,
        ["7726104"] = self.OnSubFinish7726104,
        ["7726105"] = self.OnSubFinish7726105
    }
end

function Quest77261:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77261:Start()
    print("Start")
end

function Quest77261:OnDestroy()
    print("OnDestroy")
end

function Quest77261:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77261:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77261:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77261:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q77261Trigger", 77261)
    this:ActorDestroy("Q77261Trigger_1", 0)
    this:ActorDestroy("Q77261Trigger_2", 77261)
    this:BanCrowdNpc(1164, 1, datas.InstanceIDList, false, true)
end

function Quest77261:ActorDestroy(arg1, arg2)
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

function Quest77261:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77261:OnSubStart7726101(arg1)
    print("OnSubStart7726101")
    actorUtils.FinishQuestWithParam({false}, {7726101})
end

function Quest77261:OnSubFinish7726101(arg1)
    print("OnSubFinish7726101")
end

function Quest77261:OnSubStart7726102(arg1)
    print("OnSubStart7726102")
end

function Quest77261:OnSubFinish7726102(arg1)
    print("OnSubFinish7726102")
end

function Quest77261:OnSubStart7726103(arg1)
    print("OnSubStart7726103")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77261):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77261):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1033.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1033.alias, 77261):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1033.alias, 77261):SitOnChair(0, true)
    this:CreateQuestNpc(arg1, npcs.Npc1090.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1090.alias, 77261):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1090.alias, 77261):SitOnChair(0, true)
    this:NotifyTo(npcs.Npc3719.alias, 1, true)
    this:BanCrowdNpc(1164, 1, datas.InstanceIDList, true, true)
    this:CreateLocalGadget(74047005, "1", {x = 113.5, y = 10.517, z = 108.27}, {x = 0, y = 0, z = 0}, 1164, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047013, "1", {x = 113.023, y = 11.316, z = 107.937}, {x = 0, y = 100.288, z = 0}, 1164, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "1", {x = 113.154, y = 11.314, z = 108.872}, {x = 0, y = 1.811, z = 0}, 1164, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "2", {x = 113.834, y = 11.312, z = 108.639}, {x = 0, y = 1.811, z = 0}, 1164, nil, nil, true, 0, true, nil)
    this:AfterMainPageActiveSafeCall(function(arg1)
        if this:GetQuestVar(7726103, 1) == 0 then
            this:QuestNarratorTask(datas.NarratorWithId_7726101, function(arg1)
                this:SetQuestVarByMainId(1, 1)
                this:SetNavigationByMainId(77261, true)
            end)
        end
    end, true)
end

function Quest77261:OnSubFinish7726103(arg1)
    print("OnSubFinish7726103")
end

function Quest77261:OnSubStart7726104(arg1)
    print("OnSubStart7726104")
    this:GetQuestNpcActor(npcs.Npc1033.alias, 77261):SitOnChair(0, true)
    this:GetQuestNpcActor(npcs.Npc1090.alias, 77261):SitOnChair(0, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77261):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1033.alias, 77261):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1090.alias, 77261):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77261):DisableInteeHeadCtrl(true)
    this:NotifyTo(npcs.Npc3719.alias, 1, true)
    this:BanCrowdNpc(1164, 1, datas.InstanceIDList, true, true)
    this:CreateLocalGadget(74047005, "1", {x = 113.5, y = 10.517, z = 108.27}, {x = 0, y = 0, z = 0}, 1164, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047013, "1", {x = 113.023, y = 11.316, z = 107.937}, {x = 0, y = 100.288, z = 0}, 1164, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "1", {x = 113.154, y = 11.314, z = 108.872}, {x = 0, y = 1.811, z = 0}, 1164, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "2", {x = 113.834, y = 11.312, z = 108.639}, {x = 0, y = 1.811, z = 0}, 1164, nil, nil, true, 0, true, nil)
    actorMgr:CreateActorWithPos("Q77261Trigger", "Actor/Gadget/Q77261Trigger", 70900002, 0, points._Q77261TriggerPoint_.pos, points._Q77261TriggerPoint_.rot, true, false, 1164, nil, 0, 77261)
end

function Quest77261:OnSubFinish7726104(arg1)
    print("OnSubFinish7726104")
    this:NpcDestroyImmediately(1164, npcs.Npc1338.alias)
    this:LightNotifyTo(npcs.Npc3719.alias, 0, true)
    this:NpcDestroyImmediately(1164, npcs.Npc17532.alias)
    this:NpcDestroyImmediately(1164, npcs.Npc1033.alias)
    this:NpcDestroyImmediately(1164, npcs.Npc1090.alias)
    this:BanCrowdNpc(1164, 1, datas.InstanceIDList, false, false)
end

function Quest77261:OnSubStart7726105(arg1)
    print("OnSubStart7726105")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:CreateLocalGadget(74047005, "1", {x = 113.5, y = 10.517, z = 108.27}, {x = 0, y = 0, z = 0}, 1164, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047013, "1", {x = 113.023, y = 11.316, z = 107.937}, {x = 0, y = 100.288, z = 0}, 1164, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "1", {x = 113.154, y = 11.314, z = 108.872}, {x = 0, y = 1.811, z = 0}, 1164, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "2", {x = 113.834, y = 11.312, z = 108.639}, {x = 0, y = 1.811, z = 0}, 1164, nil, nil, true, 0, true, nil)
    actorMgr:CreateActorWithPos("Q77261Trigger_2", "Actor/Gadget/Q77261Trigger_2", 70900002, 0, points._Q77261Trigger_2Point_.pos, points._Q77261Trigger_2Point_.rot, true, false, 1164, nil, 0, 77261)
end

function Quest77261:OnSubFinish7726105(arg1)
    print("OnSubFinish7726105")
    this:NpcDestroyImmediately(1164, npcs.Npc1338.alias)
    this:RemoveLocalGadget(74047005, "1")
    this:RemoveLocalGadget(74047013, "1")
    this:RemoveLocalGadget(74047024, "1")
    this:RemoveLocalGadget(74047024, "2")
    this:CreateQuestOrphanNpc(arg1, npcs.Npc17532.id, 0, false, 0.5, datas.QuestOrphanNpcPlaceList, 0)
    this:CreateQuestOrphanNpc(arg1, npcs.Npc1033.id, 0, false, 0.5, datas.QuestOrphanNpcPlaceList, 0)
    this:CreateQuestOrphanNpc(arg1, npcs.Npc1090.id, 0, false, 0.5, datas.QuestOrphanNpcPlaceList, 0)
    this:CreateQuestOrphanNpc(arg1, npcs.Npc17848.id, 0, false, 0.5, datas.QuestOrphanNpcPlaceList, 0)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77261):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1033.alias, 77261):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1090.alias, 77261):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77261):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1033.alias, 77261):DoFreeStyle(1170, true, nil, true, true, false, true)
    actorMgr:CreateActorWithPos("Q77261Trigger_1", "Actor/Gadget/Q77261Trigger_1", 70900002, 0, points._Q77261Trigger_1Point_.pos, points._Q77261Trigger_1Point_.rot, true, false, 1164, nil, 0, 0)
end

return Quest77261
