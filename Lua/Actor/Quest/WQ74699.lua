require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest74699 = class("Quest74699", QuestActorProxy)
Quest74699.defaultAlias = "Quest74699"
local clientData
local this
local mainID
local actorAlias
local npcs
local points

function Quest74699:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest74699:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7469901"] = self.OnSubStart7469901}
end

function Quest74699:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7469901"] = self.OnSubFinish7469901}
end

function Quest74699:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest74699:Start()
    print("Start")
end

function Quest74699:OnDestroy()
    print("OnDestroy")
end

function Quest74699:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest74699:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest74699:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:ActorDestroy("Q74699Trigger", 74699)
    this:SafeDestroyQuestNpc(npcs.Npc31726.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc31727.alias, 3)
    this:RecycleAllRes()
end

function Quest74699:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q74699Trigger", 74699)
end

function Quest74699:ActorDestroy(arg1, arg2)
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

function Quest74699:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest74699:OnSubStart7469901(arg1)
    print("OnSubStart7469901")
    this:CreateQuestNpc(arg1, npcs.Npc31726.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc31726.alias, 74699):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc31727.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc31727.alias, 74699):DoFreeStyle(1170, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc31726.alias, 74699):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc31727.alias, 74699):DisableInteeHeadCtrl(true)
    actorMgr:CreateActorWithPos("Q74699Trigger", "Actor/Gadget/Q74699Trigger", 70900002, 0, points._Q74699TriggerPoint_.pos, points._Q74699TriggerPoint_.rot, true, false, 3, nil, 0, 74699)
end

function Quest74699:OnSubFinish7469901(arg1)
    print("OnSubFinish7469901")
    this:NpcDestroyImmediately(3, npcs.Npc31726.alias)
    this:NpcDestroyImmediately(3, npcs.Npc31727.alias)
    this:ActionSafeCall(function(arg1)
        this:ShowTutorialDialog(2915, nil)
    end)
end

return Quest74699
