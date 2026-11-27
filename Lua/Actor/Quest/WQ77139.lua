require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77139 = class("Quest77139", QuestActorProxy)
Quest77139.defaultAlias = "Quest77139"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77139:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77139:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7713901"] = self.OnSubStart7713901,
        ["7713902"] = self.OnSubStart7713902,
        ["7713903"] = self.OnSubStart7713903,
        ["7713904"] = self.OnSubStart7713904
    }
end

function Quest77139:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7713901"] = self.OnSubFinish7713901,
        ["7713902"] = self.OnSubFinish7713902,
        ["7713903"] = self.OnSubFinish7713903,
        ["7713904"] = self.OnSubFinish7713904
    }
end

function Quest77139:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77139:Start()
    print("Start")
end

function Quest77139:OnDestroy()
    print("OnDestroy")
end

function Quest77139:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77139:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77139:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77139:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7713901Trigger", 77139)
    this:ActorDestroy("Q7713902Trigger", 77139)
end

function Quest77139:ActorDestroy(arg1, arg2)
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

function Quest77139:NpcDestroyWithAfterIntercall(arg1, arg2)
    this:AfterInterCall(function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end)
end

function Quest77139:OnSubStart7713901(arg1)
    print("OnSubStart7713901")
    actorMgr:CreateActorWithPos("Q7713901Trigger", "Actor/Gadget/Q7713901Trigger", 70900002, 0, points._Q7713901TriggerPoint_.pos, points._Q7713901TriggerPoint_.rot, true, false, 3, nil, 0, 77139)
end

function Quest77139:OnSubFinish7713901(arg1)
    print("OnSubFinish7713901")
end

function Quest77139:OnSubStart7713902(arg1)
    print("OnSubStart7713902")
    actorMgr:CreateActorWithPos("Q7713902Trigger", "Actor/Gadget/Q7713902Trigger", 70900002, 0, points._Q7713902TriggerPoint_.pos, points._Q7713902TriggerPoint_.rot, true, false, 3, nil, 0, 77139)
end

function Quest77139:OnSubFinish7713902(arg1)
    print("OnSubFinish7713902")
    this:ActorDestroy("Q7713902Trigger", 77139)
end

function Quest77139:OnSubStart7713903(arg1)
    print("OnSubStart7713903")
end

function Quest77139:OnSubFinish7713903(arg1)
    print("OnSubFinish7713903")
end

function Quest77139:OnSubStart7713904(arg1)
    print("OnSubStart7713904")
    this:CreateQuestNpc(arg1, npcs.Npc22442.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Paimon.id, 0, false, 0)
end

function Quest77139:OnSubFinish7713904(arg1)
    print("OnSubFinish7713904")
    this:NpcDestroyWithAfterIntercall(3, npcs.Npc22442.alias)
    this:NpcDestroyWithAfterIntercall(3, npcs.Paimon.alias)
    this:SetNavigationByMainId(77136, true)
end

return Quest77139
