require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77180 = class("Quest77180", QuestActorProxy)
Quest77180.defaultAlias = "Quest77180"
local clientData
local this
local mainID
local actorAlias
local npcs
local points

function Quest77180:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77180:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7718001"] = self.OnSubStart7718001,
        ["7718003"] = self.OnSubStart7718003,
        ["7718002"] = self.OnSubStart7718002
    }
end

function Quest77180:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7718001"] = self.OnSubFinish7718001,
        ["7718003"] = self.OnSubFinish7718003,
        ["7718002"] = self.OnSubFinish7718002
    }
end

function Quest77180:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77180:Start()
    print("Start")
end

function Quest77180:OnDestroy()
    print("OnDestroy")
end

function Quest77180:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77180:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77180:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77180:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7718001Trigger", 77180)
end

function Quest77180:ActorDestroy(arg1, arg2)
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

function Quest77180:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77180:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77180:OnSubStart7718001(arg1)
    print("OnSubStart7718001")
    actorMgr:CreateActorWithPos("Q7718001Trigger", "Actor/Gadget/Q7718001Trigger", 70900002, 0, points._Q7718001TriggerPoint_.pos, points._Q7718001TriggerPoint_.rot, true, false, 3, nil, 0, 77180)
end

function Quest77180:OnSubFinish7718001(arg1)
    print("OnSubFinish7718001")
    this:SetNavigationByMainId(77180, true)
end

function Quest77180:OnSubStart7718003(arg1)
    print("OnSubStart7718003")
end

function Quest77180:OnSubFinish7718003(arg1)
    print("OnSubFinish7718003")
end

function Quest77180:OnSubStart7718002(arg1)
    print("OnSubStart7718002")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7718002, 0, 7, 1, npcs.Npc22759.id)
end

function Quest77180:OnSubFinish7718002(arg1)
    print("OnSubFinish7718002")
    this:NpcDestroyImmediately(3, npcs.Npc22759.alias)
end

return Quest77180
