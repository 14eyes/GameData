require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77257 = class("Quest77257", QuestActorProxy)
Quest77257.defaultAlias = "Quest77257"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77257:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77257:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7725701"] = self.OnSubStart7725701,
        ["7725702"] = self.OnSubStart7725702,
        ["7725703"] = self.OnSubStart7725703
    }
end

function Quest77257:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7725701"] = self.OnSubFinish7725701,
        ["7725702"] = self.OnSubFinish7725702,
        ["7725703"] = self.OnSubFinish7725703
    }
end

function Quest77257:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7725702"] = self.OnSubFailed7725702}
end

function Quest77257:Start()
    print("Start")
end

function Quest77257:OnDestroy()
    print("OnDestroy")
end

function Quest77257:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77257:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77257:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77257:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77257:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77257:NpcDestroyWithBlackscreen(arg1, arg2)
    globalActor:ShowBlackScreen(0.5, 1, 0.5, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end, nil, nil, "", false, true)
end

function Quest77257:OnSubStart7725701(arg1)
    print("OnSubStart7725701")
    this:CreateQuestNpc(arg1, npcs.Npc22893.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22893.alias, 77257):DoFreeStyle(1190, true, nil, true, true, false, false)
end

function Quest77257:OnSubFinish7725701(arg1)
    print("OnSubFinish7725701")
end

function Quest77257:OnSubStart7725702(arg1)
    print("OnSubStart7725702")
end

function Quest77257:OnSubFinish7725702(arg1)
    print("OnSubFinish7725702")
end

function Quest77257:OnSubFailed7725702(arg1)
    print("OnSubFailed7725702")
    this:RecycleAllRes()
end

function Quest77257:OnSubStart7725703(arg1)
    print("OnSubStart7725703")
    this:NpcCreateWithNpcTrigger(npcs.Npc22893.id, 0, 10, 7725703)
    this:GetQuestNpcActor(npcs.Npc22893.alias, 77257):DoFreeStyle(1190, true, nil, true, true, false, false)
end

function Quest77257:OnSubFinish7725703(arg1)
    print("OnSubFinish7725703")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22893.alias)
end

return Quest77257
