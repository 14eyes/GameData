require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77262 = class("Quest77262", QuestActorProxy)
Quest77262.defaultAlias = "Quest77262"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77262:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77262:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7726201"] = self.OnSubStart7726201,
        ["7726202"] = self.OnSubStart7726202,
        ["7726203"] = self.OnSubStart7726203,
        ["7726204"] = self.OnSubStart7726204,
        ["7726205"] = self.OnSubStart7726205,
        ["7726209"] = self.OnSubStart7726209,
        ["7726206"] = self.OnSubStart7726206,
        ["7726207"] = self.OnSubStart7726207,
        ["7726208"] = self.OnSubStart7726208
    }
end

function Quest77262:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7726201"] = self.OnSubFinish7726201,
        ["7726202"] = self.OnSubFinish7726202,
        ["7726203"] = self.OnSubFinish7726203,
        ["7726204"] = self.OnSubFinish7726204,
        ["7726205"] = self.OnSubFinish7726205,
        ["7726209"] = self.OnSubFinish7726209,
        ["7726206"] = self.OnSubFinish7726206,
        ["7726207"] = self.OnSubFinish7726207,
        ["7726208"] = self.OnSubFinish7726208
    }
end

function Quest77262:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7726205"] = self.OnSubFailed7726205, ["7726206"] = self.OnSubFailed7726206}
end

function Quest77262:Start()
    print("Start")
end

function Quest77262:OnDestroy()
    print("OnDestroy")
end

function Quest77262:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77262:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77262:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77262:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q77262Trigger_5", 77262)
    this:ActorDestroy("Q77262Trigger", 77262)
    this:ActorDestroy("Q77262Trigger_3", 77262)
    this:ActorDestroy("Q77262Trigger_1", 77262)
    this:ActorDestroy("Q77262Trigger_4", 0)
    this:ActorDestroy("Q77262Trigger_2", 77262)
    this:ActorDestroy("Q77262Trigger_2", 77262)
end

function Quest77262:ActorDestroy(arg1, arg2)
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

function Quest77262:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77262:OnSubStart7726201(arg1)
    print("OnSubStart7726201")
    actorUtils.FinishQuestWithParam({false}, {7726201})
end

function Quest77262:OnSubFinish7726201(arg1)
    print("OnSubFinish7726201")
end

function Quest77262:OnSubStart7726202(arg1)
    print("OnSubStart7726202")
end

function Quest77262:OnSubFinish7726202(arg1)
    print("OnSubFinish7726202")
end

function Quest77262:OnSubStart7726203(arg1)
    print("OnSubStart7726203")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77262):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77262):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77262):DoFreeStyle(1170, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77262):DisableInteeHeadCtrl(true)
    this:NotifyTo(npcs.Npc7437.alias, 1, true)
    this:NotifyTo(npcs.Npc7438.alias, 1, true)
    this:NotifyTo(npcs.Npc7439.alias, 1, true)
    actorMgr:CreateActorWithPos("Q77262Trigger_5", "Actor/Gadget/Q77262Trigger_5", 70900002, 0, points._Q77262Trigger_5Point_.pos, points._Q77262Trigger_5Point_.rot, true, false, 3, nil, 0, 77262)
    this:AfterMainPageActiveSafeCall(function(arg1)
        if this:GetQuestVar(7726203, 1) == 0 then
            this:QuestNarratorTask(datas.NarratorWithId_7726201, function(arg1)
                this:SetQuestVarByMainId(1, 1)
                this:SetNavigationByMainId(77262, true)
            end)
        end
    end, true)
end

function Quest77262:OnSubFinish7726203(arg1)
    print("OnSubFinish7726203")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(3, npcs.Npc17532.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2327, dungeonId = 1372, questId = 7726203, questPointCfgId = 1}, datas.__EmbedClientConfig_8, nil, nil)
end

function Quest77262:OnSubStart7726204(arg1)
    print("OnSubStart7726204")
    this:NotifyTo(npcs.Npc7437.alias, 1, true)
    this:NotifyTo(npcs.Npc7438.alias, 1, true)
    this:NotifyTo(npcs.Npc7439.alias, 1, true)
    actorMgr:CreateActorWithPos("Q77262Trigger", "Actor/Gadget/Q77262Trigger", 70900002, 0, points._Q77262TriggerPoint_.pos, points._Q77262TriggerPoint_.rot, true, false, 20405, nil, 0, 77262)
end

function Quest77262:OnSubFinish7726204(arg1)
    print("OnSubFinish7726204")
    this:NpcDestroyImmediately(20405, npcs.Npc14235.alias)
end

function Quest77262:OnSubStart7726205(arg1)
    print("OnSubStart7726205")
    this:NotifyTo(npcs.Npc7437.alias, 1, true)
    this:NotifyTo(npcs.Npc7438.alias, 1, true)
    this:NotifyTo(npcs.Npc7439.alias, 1, true)
    this:DisableMainPageByQuest(true, "DanicaTraining")
    this:BanAvatarFreeStyle()
end

function Quest77262:OnSubFinish7726205(arg1)
    print("OnSubFinish7726205")
    this:DisableMainPageByQuest(false, "DanicaTraining")
    this:ResumeAvatarFreeStyle()
end

function Quest77262:OnSubFailed7726205(arg1)
    print("OnSubFailed7726205")
    this:RecycleAllRes()
    this:DisableMainPageByQuest(false, "DanicaTraining")
    this:ResumeAvatarFreeStyle()
end

function Quest77262:OnSubStart7726209(arg1)
    print("OnSubStart7726209")
    this:NotifyTo(npcs.Npc7437.alias, 1, true)
    this:NotifyTo(npcs.Npc7438.alias, 1, true)
    this:NotifyTo(npcs.Npc7439.alias, 1, true)
    if this:GetQuestVar(7726209, 0) == 0 then
        this:CallDelayByQuest("1", 7, function(arg1)
            actorMgr:CreateActorWithPos("Q77262Trigger_2", "Actor/Gadget/Q77262Trigger_2", 70900002, 0, points._Q77262Trigger_2Point_.pos, points._Q77262Trigger_2Point_.rot, true, false, 20405, nil, 0, 77262)
        end)
    else
        actorMgr:CreateActorWithPos("Q77262Trigger_2", "Actor/Gadget/Q77262Trigger_2", 70900002, 0, points._Q77262Trigger_2Point_.pos, points._Q77262Trigger_2Point_.rot, true, false, 20405, nil, 0, 77262)
    end
end

function Quest77262:OnSubFinish7726209(arg1)
    print("OnSubFinish7726209")
    this:NpcDestroyImmediately(20405, npcs.Npc14235.alias)
end

function Quest77262:OnSubStart7726206(arg1)
    print("OnSubStart7726206")
    this:NotifyTo(npcs.Npc7437.alias, 1, true)
    this:NotifyTo(npcs.Npc7438.alias, 1, true)
    this:NotifyTo(npcs.Npc7439.alias, 1, true)
end

function Quest77262:OnSubFinish7726206(arg1)
    print("OnSubFinish7726206")
end

function Quest77262:OnSubFailed7726206(arg1)
    print("OnSubFailed7726206")
    this:RecycleAllRes()
end

function Quest77262:OnSubStart7726207(arg1)
    print("OnSubStart7726207")
    this:NotifyTo(npcs.Npc7437.alias, 1, true)
    this:NotifyTo(npcs.Npc7438.alias, 1, true)
    this:NotifyTo(npcs.Npc7439.alias, 1, true)
    this:CallDelayByQuest("2", 2, function(arg1)
        actorMgr:CreateActorWithPos("Q77262Trigger_3", "Actor/Gadget/Q77262Trigger_3", 70900002, 0, points._Q77262Trigger_3Point_.pos, points._Q77262Trigger_3Point_.rot, true, false, 20405, nil, 0, 77262)
    end)
end

function Quest77262:OnSubFinish7726207(arg1)
    print("OnSubFinish7726207")
    this:NpcDestroyImmediately(20405, npcs.Npc14235.alias)
end

function Quest77262:OnSubStart7726208(arg1)
    print("OnSubStart7726208")
    if sceneData.currSceneID == 20405 then
        this:TransmitPlayerByData(arg1, 1, datas.TransmitData, nil, nil, nil)
    end

    this:NotifyTo(npcs.Npc7437.alias, 1, true)
    this:NotifyTo(npcs.Npc7438.alias, 1, true)
    this:NotifyTo(npcs.Npc7439.alias, 1, true)
    actorMgr:CreateActorWithPos("Q77262Trigger_1", "Actor/Gadget/Q77262Trigger_1", 70900002, 0, points._Q77262Trigger_1Point_.pos, points._Q77262Trigger_1Point_.rot, true, false, 3, nil, 0, 77262)
end

function Quest77262:OnSubFinish7726208(arg1)
    print("OnSubFinish7726208")
    this:NpcDestroyImmediately(3, npcs.Npc17532.alias)
    this:LightNotifyTo(npcs.Npc7437.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7438.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7439.alias, 0, true)
    this:CreateQuestOrphanNpc(arg1, npcs.Npc1341.id, 0, false, 0.5, datas.QuestOrphanNpcPlaceList_1, 0)
    this:CreateQuestOrphanNpc(arg1, npcs.Npc1338.id, 0, false, 0.5, datas.QuestOrphanNpcPlaceList_1, 0)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 77262):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77262):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 77262):DoFreeStyle(1230, true, nil, true, true, false, true)
    actorMgr:CreateActorWithPos("Q77262Trigger_4", "Actor/Gadget/Q77262Trigger_4", 70900002, 0, points._Q77262Trigger_4Point_.pos, points._Q77262Trigger_4Point_.rot, true, false, 3, nil, 0, 0)
end

return Quest77262
