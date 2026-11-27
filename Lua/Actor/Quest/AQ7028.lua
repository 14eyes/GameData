require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7028 = class("Quest7028", QuestActorProxy)
Quest7028.defaultAlias = "Quest7028"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7028:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7028:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["702801"] = self.OnSubStart702801,
        ["702802"] = self.OnSubStart702802,
        ["702803"] = self.OnSubStart702803,
        ["702804"] = self.OnSubStart702804
    }
end

function Quest7028:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["702801"] = self.OnSubFinish702801,
        ["702802"] = self.OnSubFinish702802,
        ["702803"] = self.OnSubFinish702803,
        ["702804"] = self.OnSubFinish702804
    }
end

function Quest7028:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["702803"] = self.OnSubFailed702803}
end

function Quest7028:Start()
    print("Start")
end

function Quest7028:OnDestroy()
    print("OnDestroy")
end

function Quest7028:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7028:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7028:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7028:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q702801_TriggerInReturn", 7028)
    this:ActorDestroy("Q702801_TriggerInReturn", 7028)
    this:ActorDestroy("Q702801_TriggerInReturn", 7028)
end

function Quest7028:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 702802 then
        this:PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374005, dungeonId = 1357, questId = 702802, questPointCfgId = 1}, datas.__EmbedClientConfig_1, nil, nil)
    end
end

function Quest7028:ActorDestroy(arg1, arg2)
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

function Quest7028:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7028:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7028:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
    local n = 0.5
    if not arg6 then
        if not needLightUp then
            goto lbl_8
        end
    end

    n = 0
    ::lbl_8::
    this:CreateQuestNpcWithTriggerBlackEx("Q" .. arg4 .. "N" .. arg2 .. "Trigger", arg4, arg2, arg3, arg5, n, arg1, 0.5, 2)
end

function Quest7028:OnSubStart702801(arg1)
    print("OnSubStart702801")
    this:NpcCreateWithNpcTrigger(npcs.Npc17200.id, 0, 30, 702801)
    this:CreateLocalGadget(73210002, "1", {x = 1623.685, y = 418.505, z = 2918.956}, {x = 0, y = -154.531, z = 0}, 20374, nil, nil, false, 0, true, nil)
    actorMgr:CreateActorWithPos("Q702801_TriggerInReturn", "Actor/Gadget/Q702801_TriggerInReturn", 70900002, 0, points._Q702801_TriggerInReturnPoint_.pos, points._Q702801_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7028)
end

function Quest7028:OnSubFinish702801(arg1)
    print("OnSubFinish702801")
    this:NpcDestroyImmediately(20374, npcs.Npc17200.alias)
end

function Quest7028:OnSubStart702802(arg1)
    print("OnSubStart702802")
    this:NpcCreateWithNpcTrigger(npcs.Npc17200.id, 0, 10, 702802)
    this:CreateLocalGadget(73210002, "1", {x = 1623.685, y = 418.505, z = 2918.956}, {x = 0, y = -154.531, z = 0}, 20374, nil, nil, false, 0, true, nil)
    actorMgr:CreateActorWithPos("Q702801_TriggerInReturn", "Actor/Gadget/Q702801_TriggerInReturn", 70900002, 0, points._Q702801_TriggerInReturnPoint_.pos, points._Q702801_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7028)
end

function Quest7028:OnSubFinish702802(arg1)
    print("OnSubFinish702802")
    this:NpcDestroyImmediately(20374, npcs.Npc17200.alias)
    this:ActorDestroy("Q702801_TriggerInReturn", 7028)
end

function Quest7028:OnSubStart702803(arg1)
    print("OnSubStart702803")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17340.id, 0, 702803, 100, true)
end

function Quest7028:OnSubFinish702803(arg1)
    print("OnSubFinish702803")
    this:NpcDestroyImmediately(20390, npcs.Npc17340.alias)
end

function Quest7028:OnSubFailed702803(arg1)
    print("OnSubFailed702803")
    this:RecycleAllRes()
end

function Quest7028:OnSubStart702804(arg1)
    print("OnSubStart702804")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17200.id, 0, 702804, 30, true)
    this:RemoveLocalGadget(73210002, "1")
    if sceneData.currSceneID == 20390 then
        this:PlayerEnterDungeonByData({entrySceneId = 20390, pointId = 1, dungeonId = 1345, questId = 702804, questPointCfgId = 1}, datas.__EmbedClientConfig_5, nil, nil)
    end

    actorMgr:CreateActorWithPos("Q702801_TriggerInReturn", "Actor/Gadget/Q702801_TriggerInReturn", 70900002, 0, points._Q702801_TriggerInReturnPoint_.pos, points._Q702801_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7028)
end

function Quest7028:OnSubFinish702804(arg1)
    print("OnSubFinish702804")
    this:NpcDestroyImmediately(20374, npcs.Npc17200.alias)
    this:ActorDestroy("Q702801_TriggerInReturn", 7028)
end

return Quest7028
