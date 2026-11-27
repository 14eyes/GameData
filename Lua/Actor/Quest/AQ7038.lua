require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7038 = class("Quest7038", QuestActorProxy)
Quest7038.defaultAlias = "Quest7038"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7038:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7038:OnSubStartHandlerBuild()
    self.subStartHandlers = {["703801"] = self.OnSubStart703801}
end

function Quest7038:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["703801"] = self.OnSubFinish703801}
end

function Quest7038:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest7038:Start()
    print("Start")
end

function Quest7038:OnDestroy()
    print("OnDestroy")
end

function Quest7038:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7038:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7038:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7038:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q703801_TriggerInReturn", 7038)
end

function Quest7038:ActorDestroy(arg1, arg2)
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

function Quest7038:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7038:OnSubStart703801(arg1)
    print("OnSubStart703801")
    this:CreateQuestNpc(arg1, npcs.Npc1056.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1089.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Wendy.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1073.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc10211.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc12076.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q703801_TriggerInReturn", "Actor/Gadget/Q703801_TriggerInReturn", 70900002, 0, points._Q703801_TriggerInReturnPoint_.pos, points._Q703801_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7038)
end

function Quest7038:OnSubFinish703801(arg1)
    print("OnSubFinish703801")
    this:NpcDestroyImmediately(20374, npcs.Npc1056.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1089.alias)
    this:NpcDestroyImmediately(20374, npcs.Wendy.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1073.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc10211.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc12076.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1339.alias)
    this:ActorDestroy("Q703801_TriggerInReturn", 7038)
end

return Quest7038
