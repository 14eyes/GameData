require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77329 = class("Quest77329", QuestActorProxy)
Quest77329.defaultAlias = "Quest77329"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77329:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77329:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7732901"] = self.OnSubStart7732901,
        ["7732902"] = self.OnSubStart7732902,
        ["7732903"] = self.OnSubStart7732903
    }
end

function Quest77329:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7732901"] = self.OnSubFinish7732901,
        ["7732902"] = self.OnSubFinish7732902,
        ["7732903"] = self.OnSubFinish7732903
    }
end

function Quest77329:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77329:Start()
    print("Start")
end

function Quest77329:OnDestroy()
    print("OnDestroy")
end

function Quest77329:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77329:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77329:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77329:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77329:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77329:OnSubStart7732901(arg1)
    print("OnSubStart7732901")
    this:CreateQuestNpc(arg1, npcs.Npc22547.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22547.alias, 77329):DoFreeStyle(1172, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22548.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22548.alias, 77329):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:CreateSpeechBubbleTask(npcs.Npc22547.id, 1017225470, 60, true, 1, 2, false, false)
    this:CreateSpeechBubbleTask(npcs.Npc22548.id, 1017225480, 60, true, 1, 2, false, false)
end

function Quest77329:OnSubFinish7732901(arg1)
    print("OnSubFinish7732901")
end

function Quest77329:OnSubStart7732902(arg1)
    print("OnSubStart7732902")
    this:CreateSpeechBubbleTask(npcs.Npc22547.id, 1017225472, 60, true, 1, 2, false, false)
    this:CreateSpeechBubbleTask(npcs.Npc22548.id, 1017225482, 60, true, 1, 2, false, false)
end

function Quest77329:OnSubFinish7732902(arg1)
    print("OnSubFinish7732902")
end

function Quest77329:OnSubStart7732903(arg1)
    print("OnSubStart7732903")
    this:CreateSpeechBubbleTask(npcs.Npc22547.id, 1017225471, 60, true, 1, 2, false, false)
    this:CreateSpeechBubbleTask(npcs.Npc22548.id, 1017225481, 60, true, 1, 2, false, false)
end

function Quest77329:OnSubFinish7732903(arg1)
    print("OnSubFinish7732903")
    this:NpcDestroyImmediately(3, npcs.Npc22547.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22548.alias)
end

return Quest77329
