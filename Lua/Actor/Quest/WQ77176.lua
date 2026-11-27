require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77176 = class("Quest77176", QuestActorProxy)
Quest77176.defaultAlias = "Quest77176"
local clientData
local this
local mainID
local actorAlias
local npcs
local points

function Quest77176:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77176:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7717601"] = self.OnSubStart7717601,
        ["7717602"] = self.OnSubStart7717602,
        ["7717603"] = self.OnSubStart7717603,
        ["7717604"] = self.OnSubStart7717604,
        ["7717605"] = self.OnSubStart7717605,
        ["7717606"] = self.OnSubStart7717606
    }
end

function Quest77176:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7717601"] = self.OnSubFinish7717601,
        ["7717602"] = self.OnSubFinish7717602,
        ["7717603"] = self.OnSubFinish7717603,
        ["7717604"] = self.OnSubFinish7717604,
        ["7717605"] = self.OnSubFinish7717605,
        ["7717606"] = self.OnSubFinish7717606
    }
end

function Quest77176:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77176:Start()
    print("Start")
end

function Quest77176:OnDestroy()
    print("OnDestroy")
end

function Quest77176:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77176:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77176:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77176:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7717601Trigger", 77176)
    this:ActorDestroy("Q7717602Trigger", 77176)
end

function Quest77176:ActorDestroy(arg1, arg2)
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

function Quest77176:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77176:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77176:NpcDestroyWithDither(arg1, arg2)
    this:GetQuestNpcActor(arg2, 0):DestroyWithDitherEx(1)
    this:CallDelay(1, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end)
end

function Quest77176:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77176:OnSubStart7717601(arg1)
    print("OnSubStart7717601")
    actorMgr:CreateActorWithPos("Q7717601Trigger", "Actor/Gadget/Q7717601Trigger", 70900002, 0, points._Q7717601TriggerPoint_.pos, points._Q7717601TriggerPoint_.rot, true, false, 3, nil, 0, 77176)
end

function Quest77176:OnSubFinish7717601(arg1)
    print("OnSubFinish7717601")
    this:SetNavigationByMainId(77176, true)
end

function Quest77176:OnSubStart7717602(arg1)
    print("OnSubStart7717602")
    this:CreateQuestNpc(arg1, npcs.Npc22752.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22752.alias, 77176):DoFreeStyle(1214, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22753.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22753.alias, 77176):DoFreeStyle(1214, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22754.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22754.alias, 77176):DoFreeStyle(1214, true, nil, true, true, false, false)
    actorMgr:CreateActorWithPos("Q7717602Trigger", "Actor/Gadget/Q7717602Trigger", 70900002, 0, points._Q7717602TriggerPoint_.pos, points._Q7717602TriggerPoint_.rot, true, false, 3, nil, 0, 77176)
end

function Quest77176:OnSubFinish7717602(arg1)
    print("OnSubFinish7717602")
    this:NpcDestroyImmediately(3, npcs.Npc22752.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22753.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22754.alias)
end

function Quest77176:OnSubStart7717603(arg1)
    print("OnSubStart7717603")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7717603, 0, 10, 0.5, npcs.Npc22441.id)
end

function Quest77176:OnSubFinish7717603(arg1)
    print("OnSubFinish7717603")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
end

function Quest77176:OnSubStart7717604(arg1)
    print("OnSubStart7717604")
end

function Quest77176:OnSubFinish7717604(arg1)
    print("OnSubFinish7717604")
end

function Quest77176:OnSubStart7717605(arg1)
    print("OnSubStart7717605")
    this:NpcCreateWithNpcTrigger(npcs.Npc22752.id, 0, 15, 7717605)
    this:GetQuestNpcActor(npcs.Npc22752.alias, 77176):DoFreeStyle(1212, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22753.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22753.alias, 77176):DoFreeStyle(1230, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22754.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22754.alias, 77176):DoFreeStyle(1207, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22441.id, 0, false, 0)
end

function Quest77176:OnSubFinish7717605(arg1)
    print("OnSubFinish7717605")
    this:NpcDestroyWithDither(3, npcs.Npc22752.alias)
    this:NpcDestroyWithDither(3, npcs.Npc22753.alias)
    this:NpcDestroyWithDither(3, npcs.Npc22754.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
end

function Quest77176:OnSubStart7717606(arg1)
    print("OnSubStart7717606")
end

function Quest77176:OnSubFinish7717606(arg1)
    print("OnSubFinish7717606")
end

return Quest77176
