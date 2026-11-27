require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77178 = class("Quest77178", QuestActorProxy)
Quest77178.defaultAlias = "Quest77178"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77178:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77178:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7717801"] = self.OnSubStart7717801,
        ["7717803"] = self.OnSubStart7717803,
        ["7717804"] = self.OnSubStart7717804,
        ["7717802"] = self.OnSubStart7717802
    }
end

function Quest77178:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7717801"] = self.OnSubFinish7717801,
        ["7717803"] = self.OnSubFinish7717803,
        ["7717804"] = self.OnSubFinish7717804,
        ["7717802"] = self.OnSubFinish7717802
    }
end

function Quest77178:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77178:Start()
    print("Start")
end

function Quest77178:OnDestroy()
    print("OnDestroy")
end

function Quest77178:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77178:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77178:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77178:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7717801Trigger", 77178)
end

function Quest77178:ActorDestroy(arg1, arg2)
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

function Quest77178:NpcDestroyWithDither(arg1, arg2)
    this:GetQuestNpcActor(arg2, 0):DestroyWithDitherEx(1)
    this:CallDelay(1, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end)
end

function Quest77178:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77178:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77178:OnSubStart7717801(arg1)
    print("OnSubStart7717801")
    this:CreateQuestNpc(arg1, npcs.Npc22756.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22756.alias, 77178):DoFreeStyle(1050, true, nil, true, true, false, false)
    actorMgr:CreateActorWithPos("Q7717801Trigger", "Actor/Gadget/Q7717801Trigger", 70900002, 0, points._Q7717801TriggerPoint_.pos, points._Q7717801TriggerPoint_.rot, true, false, 3, nil, 0, 77178)
end

function Quest77178:OnSubFinish7717801(arg1)
    print("OnSubFinish7717801")
    this:SetNavigationByMainId(77178, true)
    this:QuestNarratorTask(datas.NarratorWithId_7717801, nil)
end

function Quest77178:OnSubStart7717803(arg1)
    print("OnSubStart7717803")
    this:CreateQuestNpc(arg1, npcs.Npc22756.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22756.alias, 77178):DoFreeStyle(1050, true, nil, true, true, false, false)
    this:NpcCreateWithNpcTrigger(npcs.Npc22922.id, 0, 23, 7717803)
end

function Quest77178:OnSubFinish7717803(arg1)
    print("OnSubFinish7717803")
    this:NpcDestroyImmediately(3, npcs.Npc22922.alias)
end

function Quest77178:OnSubStart7717804(arg1)
    print("OnSubStart7717804")
    this:GetQuestNpcActor(npcs.Npc22756.alias, 77178):DoFreeStyle(1050, true, nil, true, true, false, false)
end

function Quest77178:OnSubFinish7717804(arg1)
    print("OnSubFinish7717804")
end

function Quest77178:OnSubStart7717802(arg1)
    print("OnSubStart7717802")
    this:CreateQuestNpc(arg1, npcs.Npc22756.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22756.alias, 77178):DoFreeStyle(1050, true, nil, true, true, false, false)
    this:NpcCreateWithNpcTrigger(npcs.Npc22755.id, 0, 15, 7717802)
    this:GetQuestNpcActor(npcs.Npc22755.alias, 77178):DoFreeStyle(1214, true, nil, true, true, false, false)
end

function Quest77178:OnSubFinish7717802(arg1)
    print("OnSubFinish7717802")
    this:NpcDestroyWithDither(3, npcs.Npc22756.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22755.alias)
end

return Quest77178
