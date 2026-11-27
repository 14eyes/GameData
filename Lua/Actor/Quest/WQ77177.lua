require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77177 = class("Quest77177", QuestActorProxy)
Quest77177.defaultAlias = "Quest77177"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77177:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77177:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7717701"] = self.OnSubStart7717701,
        ["7717702"] = self.OnSubStart7717702,
        ["7717703"] = self.OnSubStart7717703,
        ["7717706"] = self.OnSubStart7717706,
        ["7717704"] = self.OnSubStart7717704,
        ["7717705"] = self.OnSubStart7717705,
        ["7717707"] = self.OnSubStart7717707
    }
end

function Quest77177:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7717701"] = self.OnSubFinish7717701,
        ["7717702"] = self.OnSubFinish7717702,
        ["7717703"] = self.OnSubFinish7717703,
        ["7717706"] = self.OnSubFinish7717706,
        ["7717704"] = self.OnSubFinish7717704,
        ["7717705"] = self.OnSubFinish7717705,
        ["7717707"] = self.OnSubFinish7717707
    }
end

function Quest77177:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77177:Start()
    print("Start")
end

function Quest77177:OnDestroy()
    print("OnDestroy")
end

function Quest77177:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77177:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77177:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77177:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7717701Trigger", 77177)
    this:ActorDestroy("Q7717702Trigger", 77177)
end

function Quest77177:ActorDestroy(arg1, arg2)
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

function Quest77177:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77177:NpcDestroyWithBlackscreen(arg1, arg2)
    globalActor:ShowBlackScreen(0.5, 1, 0.5, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end, nil, nil, "", false, true)
end

function Quest77177:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77177:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77177:OnSubStart7717701(arg1)
    print("OnSubStart7717701")
    actorMgr:CreateActorWithPos("Q7717701Trigger", "Actor/Gadget/Q7717701Trigger", 70900002, 0, points._Q7717701TriggerPoint_.pos, points._Q7717701TriggerPoint_.rot, true, false, 3, nil, 0, 77177)
end

function Quest77177:OnSubFinish7717701(arg1)
    print("OnSubFinish7717701")
    this:SetNavigationByMainId(77177, true)
    this:QuestNarratorTask(datas.NarratorWithId_7717701, nil)
end

function Quest77177:OnSubStart7717702(arg1)
    print("OnSubStart7717702")
    actorMgr:CreateActorWithPos("Q7717702Trigger", "Actor/Gadget/Q7717702Trigger", 70900002, 0, points._Q7717702TriggerPoint_.pos, points._Q7717702TriggerPoint_.rot, true, false, 3, nil, 0, 77177)
end

function Quest77177:OnSubFinish7717702(arg1)
    print("OnSubFinish7717702")
end

function Quest77177:OnSubStart7717703(arg1)
    print("OnSubStart7717703")
end

function Quest77177:OnSubFinish7717703(arg1)
    print("OnSubFinish7717703")
end

function Quest77177:OnSubStart7717706(arg1)
    print("OnSubStart7717706")
    this:NpcCreateWithNpcTrigger(npcs.Npc22441.id, 0, 10, 7717706)
end

function Quest77177:OnSubFinish7717706(arg1)
    print("OnSubFinish7717706")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22441.alias)
end

function Quest77177:OnSubStart7717704(arg1)
    print("OnSubStart7717704")
end

function Quest77177:OnSubFinish7717704(arg1)
    print("OnSubFinish7717704")
end

function Quest77177:OnSubStart7717705(arg1)
    print("OnSubStart7717705")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7717705, 0, 15, 1, npcs.Npc22760.id)
    this:CreateQuestNpc(arg1, npcs.Npc22790.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22791.id, 0, false, 0)
end

function Quest77177:OnSubFinish7717705(arg1)
    print("OnSubFinish7717705")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22760.alias)
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22790.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22791.alias)
end

function Quest77177:OnSubStart7717707(arg1)
    print("OnSubStart7717707")
end

function Quest77177:OnSubFinish7717707(arg1)
    print("OnSubFinish7717707")
end

return Quest77177
