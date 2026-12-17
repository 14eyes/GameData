require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77263 = class("Quest77263", QuestActorProxy)
Quest77263.defaultAlias = "Quest77263"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77263:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77263:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7726301"] = self.OnSubStart7726301,
        ["7726302"] = self.OnSubStart7726302,
        ["7726303"] = self.OnSubStart7726303,
        ["7726304"] = self.OnSubStart7726304
    }
end

function Quest77263:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7726301"] = self.OnSubFinish7726301,
        ["7726302"] = self.OnSubFinish7726302,
        ["7726303"] = self.OnSubFinish7726303,
        ["7726304"] = self.OnSubFinish7726304
    }
end

function Quest77263:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77263:Start()
    print("Start")
end

function Quest77263:OnDestroy()
    print("OnDestroy")
end

function Quest77263:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77263:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77263:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77263:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q77263Trigger", 77263)
    this:ActorDestroy("Q77263Trigger_1", 77263)
end

function Quest77263:ActorDestroy(arg1, arg2)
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

function Quest77263:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77263:OnSubStart7726301(arg1)
    print("OnSubStart7726301")
    actorUtils.FinishQuestWithParam({false}, {7726301})
end

function Quest77263:OnSubFinish7726301(arg1)
    print("OnSubFinish7726301")
end

function Quest77263:OnSubStart7726302(arg1)
    print("OnSubStart7726302")
end

function Quest77263:OnSubFinish7726302(arg1)
    print("OnSubFinish7726302")
end

function Quest77263:OnSubStart7726303(arg1)
    print("OnSubStart7726303")
    actorMgr:CreateActorWithPos("Q77263Trigger", "Actor/Gadget/Q77263Trigger", 70900002, 0, points._Q77263TriggerPoint_.pos, points._Q77263TriggerPoint_.rot, true, false, 1162, nil, 0, 77263)
    this:AfterMainPageActiveSafeCall(function(arg1)
        if this:GetQuestVar(7726303, 1) == 0 then
            this:QuestNarratorTask(datas.NarratorWithId_7726301, function(arg1)
                this:SetQuestVarByMainId(1, 1)
                this:SetNavigationByMainId(77263, true)
            end)
        end
    end, true)
end

function Quest77263:OnSubFinish7726303(arg1)
    print("OnSubFinish7726303")
    this:NpcDestroyImmediately(1162, npcs.Paimon.alias)
    this:ClearNarratorTask()
    this:StopNarrator()
end

function Quest77263:OnSubStart7726304(arg1)
    print("OnSubStart7726304")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77263):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77263):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77263):DoFreeStyle(1170, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77263):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1312.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1312.alias, 77263):DisableInteeHeadCtrl(true)
    this:NotifyTo(npcs.Npc3533.alias, 1, true)
    actorMgr:CreateActorWithPos("Q77263Trigger_1", "Actor/Gadget/Q77263Trigger_1", 70900002, 0, points._Q77263Trigger_1Point_.pos, points._Q77263Trigger_1Point_.rot, true, false, 1158, nil, 0, 77263)
end

function Quest77263:OnSubFinish7726304(arg1)
    print("OnSubFinish7726304")
    this:NpcDestroyImmediately(1158, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(1158, npcs.Npc17532.alias)
    this:NpcDestroyImmediately(1158, npcs.Npc1312.alias)
    this:LightNotifyTo(npcs.Npc3533.alias, 0, true)
end

return Quest77263
