require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77140 = class("Quest77140", QuestActorProxy)
Quest77140.defaultAlias = "Quest77140"
local clientData
local this
local mainID
local actorAlias
local npcs
local points

function Quest77140:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77140:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7714001"] = self.OnSubStart7714001,
        ["7714007"] = self.OnSubStart7714007,
        ["7714002"] = self.OnSubStart7714002,
        ["7714003"] = self.OnSubStart7714003,
        ["7714008"] = self.OnSubStart7714008,
        ["7714009"] = self.OnSubStart7714009,
        ["7714005"] = self.OnSubStart7714005,
        ["7714006"] = self.OnSubStart7714006,
        ["7714004"] = self.OnSubStart7714004
    }
end

function Quest77140:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7714001"] = self.OnSubFinish7714001,
        ["7714007"] = self.OnSubFinish7714007,
        ["7714002"] = self.OnSubFinish7714002,
        ["7714003"] = self.OnSubFinish7714003,
        ["7714008"] = self.OnSubFinish7714008,
        ["7714009"] = self.OnSubFinish7714009,
        ["7714005"] = self.OnSubFinish7714005,
        ["7714006"] = self.OnSubFinish7714006,
        ["7714004"] = self.OnSubFinish7714004
    }
end

function Quest77140:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7714001"] = self.OnSubFailed7714001, ["7714005"] = self.OnSubFailed7714005}
end

function Quest77140:Start()
    print("Start")
end

function Quest77140:OnDestroy()
    print("OnDestroy")
end

function Quest77140:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77140:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77140:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77140:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7714001Trigger", 0)
    this:ActorDestroy("Q7714007Trigger", 77140)
    this:ActorDestroy("Q7714008Trigger", 77140)
    this:ActorDestroy("Q7714009Trigger", 77140)
end

function Quest77140:ActorDestroy(arg1, arg2)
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

function Quest77140:CallDelayNpcCreateWithNpcTriggerAndBlack(arg1, arg2, arg3, arg4, arg5)
    this:CallDelayByQuest("Q" .. arg1 .. "N" .. arg5 .. "CallDelay", 2, function(arg1_2)
        this:CreateQuestNpcWithTriggerBlackEx("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, 0.5, arg4, 0.5, 2)
    end)
end

function Quest77140:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77140:OnSubStart7714001(arg1)
    print("OnSubStart7714001")
    actorMgr:CreateActorWithPos("Q7714001Trigger", "Actor/Gadget/Q7714001Trigger", 70900002, 0, points._Q7714001TriggerPoint_.pos, points._Q7714001TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77140:OnSubFinish7714001(arg1)
    print("OnSubFinish7714001")
    this:SetNavigationByMainId(77140, true)
end

function Quest77140:OnSubFailed7714001(arg1)
    print("OnSubFailed7714001")
    this:RecycleAllRes()
end

function Quest77140:OnSubStart7714007(arg1)
    print("OnSubStart7714007")
    actorMgr:CreateActorWithPos("Q7714007Trigger", "Actor/Gadget/Q7714007Trigger", 70900002, 0, points._Q7714007TriggerPoint_.pos, points._Q7714007TriggerPoint_.rot, true, false, 3, nil, 0, 77140)
end

function Quest77140:OnSubFinish7714007(arg1)
    print("OnSubFinish7714007")
end

function Quest77140:OnSubStart7714002(arg1)
    print("OnSubStart7714002")
end

function Quest77140:OnSubFinish7714002(arg1)
    print("OnSubFinish7714002")
end

function Quest77140:OnSubStart7714003(arg1)
    print("OnSubStart7714003")
end

function Quest77140:OnSubFinish7714003(arg1)
    print("OnSubFinish7714003")
end

function Quest77140:OnSubStart7714008(arg1)
    print("OnSubStart7714008")
    actorMgr:CreateActorWithPos("Q7714008Trigger", "Actor/Gadget/Q7714008Trigger", 70900002, 0, points._Q7714008TriggerPoint_.pos, points._Q7714008TriggerPoint_.rot, true, false, 3, nil, 0, 77140)
end

function Quest77140:OnSubFinish7714008(arg1)
    print("OnSubFinish7714008")
end

function Quest77140:OnSubStart7714009(arg1)
    print("OnSubStart7714009")
    actorMgr:CreateActorWithPos("Q7714009Trigger", "Actor/Gadget/Q7714009Trigger", 70900002, 0, points._Q7714009TriggerPoint_.pos, points._Q7714009TriggerPoint_.rot, true, false, 3, nil, 0, 77140)
end

function Quest77140:OnSubFinish7714009(arg1)
    print("OnSubFinish7714009")
end

function Quest77140:OnSubStart7714005(arg1)
    print("OnSubStart7714005")
end

function Quest77140:OnSubFinish7714005(arg1)
    print("OnSubFinish7714005")
end

function Quest77140:OnSubFailed7714005(arg1)
    print("OnSubFailed7714005")
    this:RecycleAllRes()
end

function Quest77140:OnSubStart7714006(arg1)
    print("OnSubStart7714006")
    this:CallDelayNpcCreateWithNpcTriggerAndBlack(7714006, 0, 5, 0, npcs.Npc22453.id)
end

function Quest77140:OnSubFinish7714006(arg1)
    print("OnSubFinish7714006")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
    this:SetNavigationByMainId(77141, true)
end

function Quest77140:OnSubStart7714004(arg1)
    print("OnSubStart7714004")
end

function Quest77140:OnSubFinish7714004(arg1)
    print("OnSubFinish7714004")
    this:SetNavigationByMainId(77135, true)
end

return Quest77140
