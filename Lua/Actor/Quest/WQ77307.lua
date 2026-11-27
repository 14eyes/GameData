require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77307 = class("Quest77307", QuestActorProxy)
Quest77307.defaultAlias = "Quest77307"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77307:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77307:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7730707"] = self.OnSubStart7730707,
        ["7730701"] = self.OnSubStart7730701,
        ["7730705"] = self.OnSubStart7730705,
        ["7730706"] = self.OnSubStart7730706,
        ["7730711"] = self.OnSubStart7730711,
        ["7730712"] = self.OnSubStart7730712,
        ["7730713"] = self.OnSubStart7730713,
        ["7730714"] = self.OnSubStart7730714,
        ["7730704"] = self.OnSubStart7730704,
        ["7730709"] = self.OnSubStart7730709,
        ["7730708"] = self.OnSubStart7730708,
        ["7730702"] = self.OnSubStart7730702,
        ["7730710"] = self.OnSubStart7730710,
        ["7730703"] = self.OnSubStart7730703
    }
end

function Quest77307:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7730707"] = self.OnSubFinish7730707,
        ["7730701"] = self.OnSubFinish7730701,
        ["7730705"] = self.OnSubFinish7730705,
        ["7730706"] = self.OnSubFinish7730706,
        ["7730711"] = self.OnSubFinish7730711,
        ["7730712"] = self.OnSubFinish7730712,
        ["7730713"] = self.OnSubFinish7730713,
        ["7730714"] = self.OnSubFinish7730714,
        ["7730704"] = self.OnSubFinish7730704,
        ["7730709"] = self.OnSubFinish7730709,
        ["7730708"] = self.OnSubFinish7730708,
        ["7730702"] = self.OnSubFinish7730702,
        ["7730710"] = self.OnSubFinish7730710,
        ["7730703"] = self.OnSubFinish7730703
    }
end

function Quest77307:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77307:Start()
    print("Start")
end

function Quest77307:OnDestroy()
    print("OnDestroy")
end

function Quest77307:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77307:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77307:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77307:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77307:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77307:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77307:NpcDestroyWithBlackscreen(arg1, arg2)
    globalActor:ShowBlackScreen(0.5, 1, 0.5, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end, nil, nil, "", false, true)
end

function Quest77307:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77307:OnSubStart7730707(arg1)
    print("OnSubStart7730707")
    actorUtils.FinishQuestWithParam({false}, {7730707})
end

function Quest77307:OnSubFinish7730707(arg1)
    print("OnSubFinish7730707")
end

function Quest77307:OnSubStart7730701(arg1)
    print("OnSubStart7730701")
    this:DeployStoryByQuest(147730701)
end

function Quest77307:OnSubFinish7730701(arg1)
    print("OnSubFinish7730701")
end

function Quest77307:OnSubStart7730705(arg1)
    print("OnSubStart7730705")
    this:CreateQuestNpc(arg1, npcs.Npc22926.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22926.alias, 77307):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:CreateSpeechBubbleTask(npcs.Npc22926.id, 1017229260, 60, true, 20, 30, true, false)
end

function Quest77307:OnSubFinish7730705(arg1)
    print("OnSubFinish7730705")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22926.alias)
end

function Quest77307:OnSubStart7730706(arg1)
    print("OnSubStart7730706")
    this:CreateQuestNpc(arg1, npcs.Npc22925.id, 0, false, 0)
    this:CreateSpeechBubbleTask(npcs.Npc22925.id, 1017229250, 60, true, 20, 30, true, false)
    this:DeployStoryByQuest(147730701)
end

function Quest77307:OnSubFinish7730706(arg1)
    print("OnSubFinish7730706")
end

function Quest77307:OnSubStart7730711(arg1)
    print("OnSubStart7730711")
    this:NpcCreateWithNpcTrigger(npcs.Npc22925.id, 0, 20, 7730711)
end

function Quest77307:OnSubFinish7730711(arg1)
    print("OnSubFinish7730711")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22925.alias)
end

function Quest77307:OnSubStart7730712(arg1)
    print("OnSubStart7730712")
    this:CreateQuestNpc(arg1, npcs.Npc23005.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc23008.id, 0, false, 0)
end

function Quest77307:OnSubFinish7730712(arg1)
    print("OnSubFinish7730712")
    this:NpcDestroyImmediately(3, npcs.Npc23008.alias)
end

function Quest77307:OnSubStart7730713(arg1)
    print("OnSubStart7730713")
    this:CreateQuestNpc(arg1, npcs.Npc23005.id, 0, false, 0)
end

function Quest77307:OnSubFinish7730713(arg1)
    print("OnSubFinish7730713")
end

function Quest77307:OnSubStart7730714(arg1)
    print("OnSubStart7730714")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7730714, 0, 50, 0, npcs.Npc23005.id)
end

function Quest77307:OnSubFinish7730714(arg1)
    print("OnSubFinish7730714")
    this:NpcDestroyImmediately(3, npcs.Npc23005.alias)
end

function Quest77307:OnSubStart7730704(arg1)
    print("OnSubStart7730704")
end

function Quest77307:OnSubFinish7730704(arg1)
    print("OnSubFinish7730704")
end

function Quest77307:OnSubStart7730709(arg1)
    print("OnSubStart7730709")
end

function Quest77307:OnSubFinish7730709(arg1)
    print("OnSubFinish7730709")
end

function Quest77307:OnSubStart7730708(arg1)
    print("OnSubStart7730708")
end

function Quest77307:OnSubFinish7730708(arg1)
    print("OnSubFinish7730708")
    this:NpcDestroyImmediately(3, npcs.Npc22925.alias)
    this:CancelStoryByQuest(147730701)
end

function Quest77307:OnSubStart7730702(arg1)
    print("OnSubStart7730702")
end

function Quest77307:OnSubFinish7730702(arg1)
    print("OnSubFinish7730702")
end

function Quest77307:OnSubStart7730710(arg1)
    print("OnSubStart7730710")
end

function Quest77307:OnSubFinish7730710(arg1)
    print("OnSubFinish7730710")
end

function Quest77307:OnSubStart7730703(arg1)
    print("OnSubStart7730703")
    this:NpcCreateWithNpcTrigger(npcs.Npc3657.id, 0, 50, 7730703)
end

function Quest77307:OnSubFinish7730703(arg1)
    print("OnSubFinish7730703")
    this:NpcDestroyImmediately(3, npcs.Npc3657.alias)
end

return Quest77307
