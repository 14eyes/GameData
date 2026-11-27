require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77677 = class("Quest77677", QuestActorProxy)
Quest77677.defaultAlias = "Quest77677"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77677:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77677:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7767701"] = self.OnSubStart7767701,
        ["7767702"] = self.OnSubStart7767702,
        ["7767703"] = self.OnSubStart7767703,
        ["7767711"] = self.OnSubStart7767711,
        ["7767704"] = self.OnSubStart7767704,
        ["7767705"] = self.OnSubStart7767705,
        ["7767706"] = self.OnSubStart7767706,
        ["7767709"] = self.OnSubStart7767709,
        ["7767710"] = self.OnSubStart7767710,
        ["7767707"] = self.OnSubStart7767707,
        ["7767708"] = self.OnSubStart7767708
    }
end

function Quest77677:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7767701"] = self.OnSubFinish7767701,
        ["7767702"] = self.OnSubFinish7767702,
        ["7767703"] = self.OnSubFinish7767703,
        ["7767711"] = self.OnSubFinish7767711,
        ["7767704"] = self.OnSubFinish7767704,
        ["7767705"] = self.OnSubFinish7767705,
        ["7767706"] = self.OnSubFinish7767706,
        ["7767709"] = self.OnSubFinish7767709,
        ["7767710"] = self.OnSubFinish7767710,
        ["7767707"] = self.OnSubFinish7767707,
        ["7767708"] = self.OnSubFinish7767708
    }
end

function Quest77677:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7767704"] = self.OnSubFailed7767704}
end

function Quest77677:Start()
    print("Start")
end

function Quest77677:OnDestroy()
    print("OnDestroy")
end

function Quest77677:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77677:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77677:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77677:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7767701Trigger", 77677)
    this:ActorDestroy("Q7767711Trigger", 77677)
end

function Quest77677:ActorDestroy(arg1, arg2)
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

function Quest77677:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77677:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77677:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77677:OnSubStart7767701(arg1)
    print("OnSubStart7767701")
    actorMgr:CreateActorWithPos("Q7767701Trigger", "Actor/Gadget/Q7767701Trigger", 70900002, 0, points._Q7767701TriggerPoint_.pos, points._Q7767701TriggerPoint_.rot, true, false, 3, nil, 0, 77677)
end

function Quest77677:OnSubFinish7767701(arg1)
    print("OnSubFinish7767701")
    this:QuestNarratorTask(datas.NarratorWithId_7767701, nil)
    this:SetNavigationByMainId(77677, true)
end

function Quest77677:OnSubStart7767702(arg1)
    print("OnSubStart7767702")
    this:NpcCreateWithNpcTrigger(npcs.Npc1333.id, 0, 10, 7767702)
    this:GetQuestNpcActor(npcs.Npc1333.alias, 77677):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1333.alias, 77677):DisableInteeHeadCtrl(true)
    this:DeployRangeStoryByQuest(147767700, 3, {x = 10089.38, y = 163.432, z = 3969.032}, 30, 40)
end

function Quest77677:OnSubFinish7767702(arg1)
    print("OnSubFinish7767702")
    this:NpcDestroyImmediately(3, npcs.Npc1333.alias)
    this:QuestNarratorTask(datas.NarratorWithId_7767702, nil)
    this:CancelRangeStoryByQuest(147767700)
end

function Quest77677:OnSubStart7767703(arg1)
    print("OnSubStart7767703")
    this:NpcCreateWithNpcTrigger(npcs.Npc7892.id, 0, 12, 7767703)
    this:CreateQuestNpc(arg1, npcs.Npc3405.id, 0, false, 0)
end

function Quest77677:OnSubFinish7767703(arg1)
    print("OnSubFinish7767703")
    this:NpcDestroyImmediately(3, npcs.Npc7892.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3405.alias)
    this:ClearNarratorTask()
end

function Quest77677:OnSubStart7767711(arg1)
    print("OnSubStart7767711")
    actorMgr:CreateActorWithPos("Q7767711Trigger", "Actor/Gadget/Q7767711Trigger", 70900002, 0, points._Q7767711TriggerPoint_.pos, points._Q7767711TriggerPoint_.rot, true, false, 3, nil, 0, 77677)
end

function Quest77677:OnSubFinish7767711(arg1)
    print("OnSubFinish7767711")
    this:ActorDestroy("Q7767711Trigger", 77677)
    this:AfterMainPageActiveSafeCall(function(arg1)
        this:ShowTutorialDialog(2935, nil)
    end, true)
end

function Quest77677:OnSubStart7767704(arg1)
    print("OnSubStart7767704")
end

function Quest77677:OnSubFinish7767704(arg1)
    print("OnSubFinish7767704")
end

function Quest77677:OnSubFailed7767704(arg1)
    print("OnSubFailed7767704")
    this:RecycleAllRes()
end

function Quest77677:OnSubStart7767705(arg1)
    print("OnSubStart7767705")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7767705, 0, 40, 1, npcs.Npc1333.id)
end

function Quest77677:OnSubFinish7767705(arg1)
    print("OnSubFinish7767705")
    this:NpcDestroyImmediately(3, npcs.Npc1333.alias)
end

function Quest77677:OnSubStart7767706(arg1)
    print("OnSubStart7767706")
    this:NpcCreateWithNpcTrigger(npcs.Npc1333.id, 0, 10, 7767706)
end

function Quest77677:OnSubFinish7767706(arg1)
    print("OnSubFinish7767706")
    this:NpcDestroyImmediately(3, npcs.Npc1333.alias)
    this:ActionSafeCall(function(arg1)
        this:ShowTutorialDialog(2934, nil)
    end)
end

function Quest77677:OnSubStart7767709(arg1)
    print("OnSubStart7767709")
end

function Quest77677:OnSubFinish7767709(arg1)
    print("OnSubFinish7767709")
    this:QuestNarratorTask(datas.NarratorWithId_7767709, nil)
end

function Quest77677:OnSubStart7767710(arg1)
    print("OnSubStart7767710")
end

function Quest77677:OnSubFinish7767710(arg1)
    print("OnSubFinish7767710")
    this:QuestNarratorTask(datas.NarratorWithId_7767710, nil)
end

function Quest77677:OnSubStart7767707(arg1)
    print("OnSubStart7767707")
    this:CreateQuestNpc(arg1, npcs.Npc1333.id, 0, false, 0)
end

function Quest77677:OnSubFinish7767707(arg1)
    print("OnSubFinish7767707")
end

function Quest77677:OnSubStart7767708(arg1)
    print("OnSubStart7767708")
    this:NpcCreateWithNpcTrigger(npcs.Npc1333.id, 0, 10, 7767708)
end

function Quest77677:OnSubFinish7767708(arg1)
    print("OnSubFinish7767708")
    this:NpcDestroyImmediately(3, npcs.Npc1333.alias)
end

return Quest77677
