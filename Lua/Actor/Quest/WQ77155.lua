require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77155 = class("Quest77155", QuestActorProxy)
Quest77155.defaultAlias = "Quest77155"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77155:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77155:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7715501"] = self.OnSubStart7715501,
        ["7715514"] = self.OnSubStart7715514,
        ["7715502"] = self.OnSubStart7715502,
        ["7715512"] = self.OnSubStart7715512,
        ["7715513"] = self.OnSubStart7715513,
        ["7715503"] = self.OnSubStart7715503,
        ["7715504"] = self.OnSubStart7715504,
        ["7715505"] = self.OnSubStart7715505,
        ["7715509"] = self.OnSubStart7715509,
        ["7715510"] = self.OnSubStart7715510,
        ["7715507"] = self.OnSubStart7715507,
        ["7715511"] = self.OnSubStart7715511
    }
end

function Quest77155:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7715501"] = self.OnSubFinish7715501,
        ["7715514"] = self.OnSubFinish7715514,
        ["7715502"] = self.OnSubFinish7715502,
        ["7715512"] = self.OnSubFinish7715512,
        ["7715513"] = self.OnSubFinish7715513,
        ["7715503"] = self.OnSubFinish7715503,
        ["7715504"] = self.OnSubFinish7715504,
        ["7715505"] = self.OnSubFinish7715505,
        ["7715509"] = self.OnSubFinish7715509,
        ["7715510"] = self.OnSubFinish7715510,
        ["7715507"] = self.OnSubFinish7715507,
        ["7715511"] = self.OnSubFinish7715511
    }
end

function Quest77155:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7715514"] = self.OnSubFailed7715514,
        ["7715502"] = self.OnSubFailed7715502,
        ["7715512"] = self.OnSubFailed7715512,
        ["7715513"] = self.OnSubFailed7715513,
        ["7715503"] = self.OnSubFailed7715503,
        ["7715509"] = self.OnSubFailed7715509,
        ["7715510"] = self.OnSubFailed7715510
    }
end

function Quest77155:Start()
    print("Start")
end

function Quest77155:OnDestroy()
    print("OnDestroy")
end

function Quest77155:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77155:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77155:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77155:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7715501Trigger", 77155)
    this:ActorDestroy("Q7715502Trigger", 77155)
    this:ActorDestroy("Q7715504Trigger", 77155)
    this:ActorDestroy("Q7715505Trigger", 77155)
end

function Quest77155:ActorDestroy(arg1, arg2)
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

function Quest77155:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77155:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77155:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77155:NpcDestroyWithDither(arg1, arg2)
    this:GetQuestNpcActor(arg2, 0):DestroyWithDitherEx(1)
    this:CallDelay(1, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end)
end

function Quest77155:OnSubStart7715501(arg1)
    print("OnSubStart7715501")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7715501, 0, 15, 1, npcs.Npc23024.id)
    actorMgr:CreateActorWithPos("Q7715501Trigger", "Actor/Gadget/Q7715501Trigger", 70900002, 0, points._Q7715501TriggerPoint_.pos, points._Q7715501TriggerPoint_.rot, true, false, 3, nil, 0, 77155)
end

function Quest77155:OnSubFinish7715501(arg1)
    print("OnSubFinish7715501")
    this:NpcDestroyImmediately(3, npcs.Npc23024.alias)
end

function Quest77155:OnSubStart7715514(arg1)
    print("OnSubStart7715514")
end

function Quest77155:OnSubFinish7715514(arg1)
    print("OnSubFinish7715514")
end

function Quest77155:OnSubFailed7715514(arg1)
    print("OnSubFailed7715514")
    this:RecycleAllRes()
end

function Quest77155:OnSubStart7715502(arg1)
    print("OnSubStart7715502")
    actorMgr:CreateActorWithPos("Q7715502Trigger", "Actor/Gadget/Q7715502Trigger", 70900002, 0, points._Q7715502TriggerPoint_.pos, points._Q7715502TriggerPoint_.rot, true, false, 3, nil, 0, 77155)
end

function Quest77155:OnSubFinish7715502(arg1)
    print("OnSubFinish7715502")
end

function Quest77155:OnSubFailed7715502(arg1)
    print("OnSubFailed7715502")
    this:RecycleAllRes()
end

function Quest77155:OnSubStart7715512(arg1)
    print("OnSubStart7715512")
end

function Quest77155:OnSubFinish7715512(arg1)
    print("OnSubFinish7715512")
end

function Quest77155:OnSubFailed7715512(arg1)
    print("OnSubFailed7715512")
    this:RecycleAllRes()
end

function Quest77155:OnSubStart7715513(arg1)
    print("OnSubStart7715513")
end

function Quest77155:OnSubFinish7715513(arg1)
    print("OnSubFinish7715513")
end

function Quest77155:OnSubFailed7715513(arg1)
    print("OnSubFailed7715513")
    this:RecycleAllRes()
end

function Quest77155:OnSubStart7715503(arg1)
    print("OnSubStart7715503")
end

function Quest77155:OnSubFinish7715503(arg1)
    print("OnSubFinish7715503")
end

function Quest77155:OnSubFailed7715503(arg1)
    print("OnSubFailed7715503")
    this:RecycleAllRes()
end

function Quest77155:OnSubStart7715504(arg1)
    print("OnSubStart7715504")
    actorMgr:CreateActorWithPos("Q7715504Trigger", "Actor/Gadget/Q7715504Trigger", 70900002, 0, points._Q7715504TriggerPoint_.pos, points._Q7715504TriggerPoint_.rot, true, false, 3, nil, 0, 77155)
end

function Quest77155:OnSubFinish7715504(arg1)
    print("OnSubFinish7715504")
end

function Quest77155:OnSubStart7715505(arg1)
    print("OnSubStart7715505")
    actorMgr:CreateActorWithPos("Q7715505Trigger", "Actor/Gadget/Q7715505Trigger", 70900002, 0, points._Q7715505TriggerPoint_.pos, points._Q7715505TriggerPoint_.rot, true, false, 3, nil, 0, 77155)
end

function Quest77155:OnSubFinish7715505(arg1)
    print("OnSubFinish7715505")
end

function Quest77155:OnSubStart7715509(arg1)
    print("OnSubStart7715509")
end

function Quest77155:OnSubFinish7715509(arg1)
    print("OnSubFinish7715509")
end

function Quest77155:OnSubFailed7715509(arg1)
    print("OnSubFailed7715509")
    this:RecycleAllRes()
end

function Quest77155:OnSubStart7715510(arg1)
    print("OnSubStart7715510")
end

function Quest77155:OnSubFinish7715510(arg1)
    print("OnSubFinish7715510")
end

function Quest77155:OnSubFailed7715510(arg1)
    print("OnSubFailed7715510")
    this:RecycleAllRes()
end

function Quest77155:OnSubStart7715507(arg1)
    print("OnSubStart7715507")
    this:PlayCutsceneIndex(7715506, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7715507})
    end, nil, nil, false)
end

function Quest77155:OnSubFinish7715507(arg1)
    print("OnSubFinish7715507")
    this:TransmitPlayerUseCustomizedTplByQuestId(7715507, 1, 6)
end

function Quest77155:OnSubStart7715511(arg1)
    print("OnSubStart7715511")
    this:NpcCreateWithNpcTrigger(npcs.Npc22441.id, 0, 3, 7715511)
end

function Quest77155:OnSubFinish7715511(arg1)
    print("OnSubFinish7715511")
    this:NpcDestroyWithDither(3, npcs.Npc22441.alias)
    if this:GetQuestGlobalVar(7713601) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7715511, nil)
    end
end

return Quest77155
