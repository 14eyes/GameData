require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77138 = class("Quest77138", QuestActorProxy)
Quest77138.defaultAlias = "Quest77138"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77138:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77138:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7713801"] = self.OnSubStart7713801,
        ["7713802"] = self.OnSubStart7713802,
        ["7713803"] = self.OnSubStart7713803,
        ["7713804"] = self.OnSubStart7713804
    }
end

function Quest77138:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7713801"] = self.OnSubFinish7713801,
        ["7713802"] = self.OnSubFinish7713802,
        ["7713803"] = self.OnSubFinish7713803,
        ["7713804"] = self.OnSubFinish7713804
    }
end

function Quest77138:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77138:Start()
    print("Start")
end

function Quest77138:OnDestroy()
    print("OnDestroy")
end

function Quest77138:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77138:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77138:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77138:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7713801Trigger", 77138)
    this:ActorDestroy("Q7713802Trigger", 77138)
end

function Quest77138:ActorDestroy(arg1, arg2)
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

function Quest77138:NpcDestroyWithAfterIntercall(arg1, arg2)
    this:AfterInterCall(function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end)
end

function Quest77138:OnSubStart7713801(arg1)
    print("OnSubStart7713801")
    actorMgr:CreateActorWithPos("Q7713801Trigger", "Actor/Gadget/Q7713801Trigger", 70900002, 0, points._Q7713801TriggerPoint_.pos, points._Q7713801TriggerPoint_.rot, true, false, 3, nil, 0, 77138)
end

function Quest77138:OnSubFinish7713801(arg1)
    print("OnSubFinish7713801")
end

function Quest77138:OnSubStart7713802(arg1)
    print("OnSubStart7713802")
    actorMgr:CreateActorWithPos("Q7713802Trigger", "Actor/Gadget/Q7713802Trigger", 70900002, 0, points._Q7713802TriggerPoint_.pos, points._Q7713802TriggerPoint_.rot, true, false, 3, nil, 0, 77138)
end

function Quest77138:OnSubFinish7713802(arg1)
    print("OnSubFinish7713802")
    this:ActorDestroy("Q7713802Trigger", 77138)
end

function Quest77138:OnSubStart7713803(arg1)
    print("OnSubStart7713803")
end

function Quest77138:OnSubFinish7713803(arg1)
    print("OnSubFinish7713803")
end

function Quest77138:OnSubStart7713804(arg1)
    print("OnSubStart7713804")
    this:CreateQuestNpc(arg1, npcs.Npc22442.id, 0, false, 0)
end

function Quest77138:OnSubFinish7713804(arg1)
    print("OnSubFinish7713804")
    this:NpcDestroyWithAfterIntercall(3, npcs.Npc22442.alias)
    this:SetNavigationByMainId(77136, true)
end

return Quest77138
