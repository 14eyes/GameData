require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77205 = class("Quest77205", QuestActorProxy)
Quest77205.defaultAlias = "Quest77205"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77205:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77205:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7720501"] = self.OnSubStart7720501,
        ["7720505"] = self.OnSubStart7720505,
        ["7720506"] = self.OnSubStart7720506,
        ["7720507"] = self.OnSubStart7720507,
        ["7720509"] = self.OnSubStart7720509,
        ["7720508"] = self.OnSubStart7720508,
        ["7720502"] = self.OnSubStart7720502,
        ["7720503"] = self.OnSubStart7720503,
        ["7720504"] = self.OnSubStart7720504,
        ["7720510"] = self.OnSubStart7720510
    }
end

function Quest77205:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7720501"] = self.OnSubFinish7720501,
        ["7720505"] = self.OnSubFinish7720505,
        ["7720506"] = self.OnSubFinish7720506,
        ["7720507"] = self.OnSubFinish7720507,
        ["7720509"] = self.OnSubFinish7720509,
        ["7720508"] = self.OnSubFinish7720508,
        ["7720502"] = self.OnSubFinish7720502,
        ["7720503"] = self.OnSubFinish7720503,
        ["7720504"] = self.OnSubFinish7720504,
        ["7720510"] = self.OnSubFinish7720510
    }
end

function Quest77205:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77205:Start()
    print("Start")
end

function Quest77205:OnDestroy()
    print("OnDestroy")
end

function Quest77205:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77205:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77205:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77205:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7720505Trigger", 77205)
    this:ActorDestroy("Q7720505Trigger_1", 77205)
    this:ActorDestroy("Q7720506Trigger", 77205)
    this:ActorDestroy("Q7720507Trigger", 77205)
    this:ActorDestroy("Q7720508Trigger", 77205)
    this:ActorDestroy("Q7720509Trigger", 77205)
end

function Quest77205:ActorDestroy(arg1, arg2)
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

function Quest77205:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77205:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77205:OnSubStart7720501(arg1)
    print("OnSubStart7720501")
    this:NpcCreateWithNpcTrigger(npcs.Npc22787.id, 0, 5, 7720501)
end

function Quest77205:OnSubFinish7720501(arg1)
    print("OnSubFinish7720501")
    this:NpcDestroyImmediately(3, npcs.Npc22787.alias)
    this:SetNavigationByMainId(77205, true)
end

function Quest77205:OnSubStart7720505(arg1)
    print("OnSubStart7720505")
    this:CreateQuestNpc(arg1, npcs.Npc22787.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7720505Trigger", "Actor/Gadget/Q7720505Trigger", 70900002, 0, points._Q7720505TriggerPoint_.pos, points._Q7720505TriggerPoint_.rot, true, false, 3, nil, 0, 77205)
    actorMgr:CreateActorWithPos("Q7720505Trigger_1", "Actor/Gadget/Q7720505Trigger_1", 70900002, 0, points._Q7720505Trigger_1Point_.pos, points._Q7720505Trigger_1Point_.rot, true, false, 3, nil, 0, 77205)
end

function Quest77205:OnSubFinish7720505(arg1)
    print("OnSubFinish7720505")
    this:QuestNarratorTask(datas.NarratorWithId7720502_1, nil)
    this:ActorDestroy("Q7720505Trigger", 77205)
    this:ActorDestroy("Q7720505Trigger_1", 77205)
end

function Quest77205:OnSubStart7720506(arg1)
    print("OnSubStart7720506")
    actorMgr:CreateActorWithPos("Q7720506Trigger", "Actor/Gadget/Q7720506Trigger", 70900002, 0, points._Q7720506TriggerPoint_.pos, points._Q7720506TriggerPoint_.rot, true, false, 3, nil, 0, 77205)
end

function Quest77205:OnSubFinish7720506(arg1)
    print("OnSubFinish7720506")
    this:QuestNarratorTask(datas.NarratorWithId7720506, nil)
end

function Quest77205:OnSubStart7720507(arg1)
    print("OnSubStart7720507")
    actorMgr:CreateActorWithPos("Q7720507Trigger", "Actor/Gadget/Q7720507Trigger", 70900002, 0, points._Q7720507TriggerPoint_.pos, points._Q7720507TriggerPoint_.rot, true, false, 3, nil, 0, 77205)
end

function Quest77205:OnSubFinish7720507(arg1)
    print("OnSubFinish7720507")
end

function Quest77205:OnSubStart7720509(arg1)
    print("OnSubStart7720509")
    actorMgr:CreateActorWithPos("Q7720509Trigger", "Actor/Gadget/Q7720509Trigger", 70900002, 0, points._Q7720509TriggerPoint_.pos, points._Q7720509TriggerPoint_.rot, true, false, 3, nil, 0, 77205)
end

function Quest77205:OnSubFinish7720509(arg1)
    print("OnSubFinish7720509")
end

function Quest77205:OnSubStart7720508(arg1)
    print("OnSubStart7720508")
    actorMgr:CreateActorWithPos("Q7720508Trigger", "Actor/Gadget/Q7720508Trigger", 70900002, 0, points._Q7720508TriggerPoint_.pos, points._Q7720508TriggerPoint_.rot, true, false, 3, nil, 0, 77205)
end

function Quest77205:OnSubFinish7720508(arg1)
    print("OnSubFinish7720508")
end

function Quest77205:OnSubStart7720502(arg1)
    print("OnSubStart7720502")
end

function Quest77205:OnSubFinish7720502(arg1)
    print("OnSubFinish7720502")
end

function Quest77205:OnSubStart7720503(arg1)
    print("OnSubStart7720503")
end

function Quest77205:OnSubFinish7720503(arg1)
    print("OnSubFinish7720503")
end

function Quest77205:OnSubStart7720504(arg1)
    print("OnSubStart7720504")
end

function Quest77205:OnSubFinish7720504(arg1)
    print("OnSubFinish7720504")
    this:NpcDestroyImmediately(3, npcs.Npc22787.alias)
end

function Quest77205:OnSubStart7720510(arg1)
    print("OnSubStart7720510")
    this:PlayCutsceneIndex(7720507, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7720510})
    end, nil, nil, false)
end

function Quest77205:OnSubFinish7720510(arg1)
    print("OnSubFinish7720510")
end

return Quest77205
