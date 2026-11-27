require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77141 = class("Quest77141", QuestActorProxy)
Quest77141.defaultAlias = "Quest77141"
local clientData
local this
local mainID
local actorAlias
local npcs
local points

function Quest77141:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77141:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7714113"] = self.OnSubStart7714113,
        ["7714102"] = self.OnSubStart7714102,
        ["7714108"] = self.OnSubStart7714108,
        ["7714103"] = self.OnSubStart7714103,
        ["7714105"] = self.OnSubStart7714105,
        ["7714106"] = self.OnSubStart7714106,
        ["7714107"] = self.OnSubStart7714107,
        ["7714104"] = self.OnSubStart7714104,
        ["7714109"] = self.OnSubStart7714109,
        ["7714110"] = self.OnSubStart7714110,
        ["7714101"] = self.OnSubStart7714101,
        ["7714114"] = self.OnSubStart7714114,
        ["7714111"] = self.OnSubStart7714111
    }
end

function Quest77141:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7714113"] = self.OnSubFinish7714113,
        ["7714102"] = self.OnSubFinish7714102,
        ["7714108"] = self.OnSubFinish7714108,
        ["7714103"] = self.OnSubFinish7714103,
        ["7714105"] = self.OnSubFinish7714105,
        ["7714106"] = self.OnSubFinish7714106,
        ["7714107"] = self.OnSubFinish7714107,
        ["7714104"] = self.OnSubFinish7714104,
        ["7714109"] = self.OnSubFinish7714109,
        ["7714110"] = self.OnSubFinish7714110,
        ["7714101"] = self.OnSubFinish7714101,
        ["7714114"] = self.OnSubFinish7714114,
        ["7714111"] = self.OnSubFinish7714111
    }
end

function Quest77141:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7714101"] = self.OnSubFailed7714101}
end

function Quest77141:Start()
    print("Start")
end

function Quest77141:OnDestroy()
    print("OnDestroy")
end

function Quest77141:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77141:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77141:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77141:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7714102Trigger", 77141)
    this:ActorDestroy("Q7714104Trigger", 77141)
    this:ActorDestroy("Q7714105Trigger", nil)
    this:ActorDestroy("Q7714106Trigger", nil)
    this:ActorDestroy("Q7714109Trigger", nil)
    this:ActorDestroy("Q7714110Trigger", 77141)
end

function Quest77141:ActorDestroy(arg1, arg2)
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

function Quest77141:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77141:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77141:CallDelayNpcCreateWithNpcTriggerAndBlack(arg1, arg2, arg3, arg4, arg5)
    this:CallDelayByQuest("Q" .. arg1 .. "N" .. arg5 .. "CallDelay", 2, function(arg1_2)
        this:CreateQuestNpcWithTriggerBlackEx("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, 0.5, arg4, 0.5, 2)
    end)
end

function Quest77141:OnSubStart7714113(arg1)
    print("OnSubStart7714113")
end

function Quest77141:OnSubFinish7714113(arg1)
    print("OnSubFinish7714113")
    this:SetNavigationByMainId(77141, true)
end

function Quest77141:OnSubStart7714102(arg1)
    print("OnSubStart7714102")
    actorMgr:CreateActorWithPos("Q7714102Trigger", "Actor/Gadget/Q7714102Trigger", 70900002, 0, points._Q7714102TriggerPoint_.pos, points._Q7714102TriggerPoint_.rot, true, false, 3, nil, 0, 77141)
end

function Quest77141:OnSubFinish7714102(arg1)
    print("OnSubFinish7714102")
end

function Quest77141:OnSubStart7714108(arg1)
    print("OnSubStart7714108")
end

function Quest77141:OnSubFinish7714108(arg1)
    print("OnSubFinish7714108")
end

function Quest77141:OnSubStart7714103(arg1)
    print("OnSubStart7714103")
end

function Quest77141:OnSubFinish7714103(arg1)
    print("OnSubFinish7714103")
end

function Quest77141:OnSubStart7714105(arg1)
    print("OnSubStart7714105")
    actorMgr:CreateActorWithPos("Q7714105Trigger", "Actor/Gadget/Q7714105Trigger", 70900002, 0, points._Q7714105TriggerPoint_.pos, points._Q7714105TriggerPoint_.rot, true, false, 3, nil, 0, 77141)
end

function Quest77141:OnSubFinish7714105(arg1)
    print("OnSubFinish7714105")
end

function Quest77141:OnSubStart7714106(arg1)
    print("OnSubStart7714106")
    actorMgr:CreateActorWithPos("Q7714106Trigger", "Actor/Gadget/Q7714106Trigger", 70900002, 0, points._Q7714106TriggerPoint_.pos, points._Q7714106TriggerPoint_.rot, true, false, 3, nil, 0, 77141)
end

function Quest77141:OnSubFinish7714106(arg1)
    print("OnSubFinish7714106")
end

function Quest77141:OnSubStart7714107(arg1)
    print("OnSubStart7714107")
end

function Quest77141:OnSubFinish7714107(arg1)
    print("OnSubFinish7714107")
end

function Quest77141:OnSubStart7714104(arg1)
    print("OnSubStart7714104")
    actorMgr:CreateActorWithPos("Q7714104Trigger", "Actor/Gadget/Q7714104Trigger", 70900002, 0, points._Q7714104TriggerPoint_.pos, points._Q7714104TriggerPoint_.rot, true, false, 3, nil, 0, 77141)
end

function Quest77141:OnSubFinish7714104(arg1)
    print("OnSubFinish7714104")
end

function Quest77141:OnSubStart7714109(arg1)
    print("OnSubStart7714109")
    actorMgr:CreateActorWithPos("Q7714109Trigger", "Actor/Gadget/Q7714109Trigger", 70900002, 0, points._Q7714109TriggerPoint_.pos, points._Q7714109TriggerPoint_.rot, true, false, 3, nil, 0, 77141)
end

function Quest77141:OnSubFinish7714109(arg1)
    print("OnSubFinish7714109")
end

function Quest77141:OnSubStart7714110(arg1)
    print("OnSubStart7714110")
    actorMgr:CreateActorWithPos("Q7714110Trigger", "Actor/Gadget/Q7714110Trigger", 70900002, 0, points._Q7714110TriggerPoint_.pos, points._Q7714110TriggerPoint_.rot, true, false, 3, nil, 0, 77141)
end

function Quest77141:OnSubFinish7714110(arg1)
    print("OnSubFinish7714110")
end

function Quest77141:OnSubStart7714101(arg1)
    print("OnSubStart7714101")
end

function Quest77141:OnSubFinish7714101(arg1)
    print("OnSubFinish7714101")
end

function Quest77141:OnSubFailed7714101(arg1)
    print("OnSubFailed7714101")
    this:RecycleAllRes()
end

function Quest77141:OnSubStart7714114(arg1)
    print("OnSubStart7714114")
    this:CallDelayNpcCreateWithNpcTriggerAndBlack(7714114, 0, 9, 0, npcs.Npc22453.id)
end

function Quest77141:OnSubFinish7714114(arg1)
    print("OnSubFinish7714114")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
    this:SetNavigationByMainId(77140, true)
end

function Quest77141:OnSubStart7714111(arg1)
    print("OnSubStart7714111")
end

function Quest77141:OnSubFinish7714111(arg1)
    print("OnSubFinish7714111")
    this:SetNavigationByMainId(77135, true)
end

return Quest77141
