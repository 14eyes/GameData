require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest40256 = class("Quest40256", QuestActorProxy)
Quest40256.defaultAlias = "Quest40256"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest40256:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest40256:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["4025601"] = self.OnSubStart4025601,
        ["4025615"] = self.OnSubStart4025615,
        ["4025603"] = self.OnSubStart4025603,
        ["4025617"] = self.OnSubStart4025617,
        ["4025602"] = self.OnSubStart4025602,
        ["4025606"] = self.OnSubStart4025606,
        ["4025607"] = self.OnSubStart4025607,
        ["4025608"] = self.OnSubStart4025608,
        ["4025605"] = self.OnSubStart4025605,
        ["4025609"] = self.OnSubStart4025609,
        ["4025618"] = self.OnSubStart4025618,
        ["4025610"] = self.OnSubStart4025610,
        ["4025611"] = self.OnSubStart4025611,
        ["4025619"] = self.OnSubStart4025619,
        ["4025612"] = self.OnSubStart4025612,
        ["4025613"] = self.OnSubStart4025613,
        ["4025614"] = self.OnSubStart4025614,
        ["4025616"] = self.OnSubStart4025616,
        ["4025604"] = self.OnSubStart4025604
    }
end

function Quest40256:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["4025601"] = self.OnSubFinish4025601,
        ["4025615"] = self.OnSubFinish4025615,
        ["4025603"] = self.OnSubFinish4025603,
        ["4025617"] = self.OnSubFinish4025617,
        ["4025602"] = self.OnSubFinish4025602,
        ["4025606"] = self.OnSubFinish4025606,
        ["4025607"] = self.OnSubFinish4025607,
        ["4025608"] = self.OnSubFinish4025608,
        ["4025605"] = self.OnSubFinish4025605,
        ["4025609"] = self.OnSubFinish4025609,
        ["4025618"] = self.OnSubFinish4025618,
        ["4025610"] = self.OnSubFinish4025610,
        ["4025611"] = self.OnSubFinish4025611,
        ["4025619"] = self.OnSubFinish4025619,
        ["4025612"] = self.OnSubFinish4025612,
        ["4025613"] = self.OnSubFinish4025613,
        ["4025614"] = self.OnSubFinish4025614,
        ["4025616"] = self.OnSubFinish4025616,
        ["4025604"] = self.OnSubFinish4025604
    }
end

function Quest40256:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["4025602"] = self.OnSubFailed4025602,
        ["4025606"] = self.OnSubFailed4025606,
        ["4025607"] = self.OnSubFailed4025607,
        ["4025608"] = self.OnSubFailed4025608,
        ["4025605"] = self.OnSubFailed4025605,
        ["4025609"] = self.OnSubFailed4025609,
        ["4025610"] = self.OnSubFailed4025610,
        ["4025611"] = self.OnSubFailed4025611,
        ["4025612"] = self.OnSubFailed4025612,
        ["4025613"] = self.OnSubFailed4025613,
        ["4025604"] = self.OnSubFailed4025604
    }
end

function Quest40256:Start()
    print("Start")
end

function Quest40256:OnDestroy()
    print("OnDestroy")
end

function Quest40256:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest40256:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest40256:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q4025602N17454Trigger")
    this:DestroyNpcTrigger("Q4025609N17455Trigger")
    this:DestroyNpcTrigger("Q4025610N17456Trigger")
    this:DestroyNpcTrigger("Q4025611N17455Trigger")
    this:DestroyNpcTrigger("Q4025612N17454Trigger")
    this:DestroyNpcTrigger("Q4025613N17455Trigger")
    this:DestroyNpcTrigger("Q4025614N1089Trigger")
    this:DestroyNpcTrigger("Q4025615N1062Trigger")
    this:ActorDestroy("Q4025601Trigger_new", 40256)
    this:ActorDestroy("Q4025615Trigger", 40256)
    this:ClearNarratorTask()
    this:SafeDestroyQuestNpc(npcs.Npc1062.alias, 3)
    this:RemoveLocalGadget(73009064, "1")
    this:RemoveLocalGadget(73233004, "1")
    this:SafeDestroyQuestNpc(npcs.Npc1096.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1310.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc1322.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc17454.alias, 20386)
    this:SafeDestroyQuestNpc(npcs.Npc1086.alias, 20386)
    this:SafeDestroyQuestNpc(npcs.Npc1329.alias, 20386)
    this:SafeDestroyQuestNpc(npcs.Npc1095.alias, 20386)
    this:SafeDestroyQuestNpc(npcs.Npc1326.alias, 20386)
    this:SafeDestroyQuestNpc(npcs.Npc17455.alias, 20386)
    this:SafeDestroyQuestNpc(npcs.Npc17456.alias, 20386)
    this:SafeDestroyQuestNpc(npcs.Npc17527.alias, 20386)
    this:CancelStoryByQuest(134025601)
    this:CancelStoryByQuest(134025600)
    this:CancelStoryByQuest(134025605)
    this:CancelStoryByQuest(134025602)
    this:SafeDestroyQuestNpc(npcs.Npc1091.alias, 20386)
    this:SafeDestroyQuestNpc(npcs.Npc1089.alias, 3)
    this:RecycleAllRes()
end

function Quest40256:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q4025601Trigger_new", 40256)
    this:ActorDestroy("Q4025615Trigger", 40256)
end

function Quest40256:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 4025602 then
        this:SetQuestVarByMainId(1, 0)
    end

    if arg1 == 4025601 then
        this:ActionSafeCall(function(arg1)
            this:SetQuestVarByMainId(1, 1)
        end)
    end
end

function Quest40256:ActorDestroy(arg1, arg2)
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

function Quest40256:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest40256:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest40256:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest40256:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest40256:OnSubStart4025601(arg1)
    print("OnSubStart4025601")
    actorMgr:CreateActorWithPos("Q4025601Trigger_new", "Actor/Gadget/Q4025601Trigger_new", 70900002, 0, points.Q4025601Trigger_new.pos, points.Q4025601Trigger_new.rot, true, false, 3, nil, 0, 40256)
end

function Quest40256:OnSubFinish4025601(arg1)
    print("OnSubFinish4025601")
end

function Quest40256:OnSubStart4025615(arg1)
    print("OnSubStart4025615")
    this:NpcCreateWithNpcTrigger(npcs.Npc1062.id, 0, 8, 4025615)
    this:CreateQuestNpc(arg1, npcs.Npc1089.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1280, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1310.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1322.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1322.alias, 40256):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateLocalGadget(73233004, "1", {x = -1674.363, y = 202.915, z = 9899.871}, {x = 0.452, y = 359.979, z = 0.282}, 3, nil, nil, false, 0, true, nil)
    actorMgr:CreateActorWithPos("Q4025615Trigger", "Actor/Gadget/Q4025615Trigger", 70900002, 0, points.Q4025615Trigger.pos, points.Q4025615Trigger.rot, true, false, 3, nil, 0, 40256)
end

function Quest40256:OnSubFinish4025615(arg1)
    print("OnSubFinish4025615")
    this:NpcDestroyImmediately(3, npcs.Npc1062.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1089.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1310.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1322.alias)
    this:ClearNarratorTask()
    this:RemoveLocalGadget(73233004, "1")
end

function Quest40256:OnSubStart4025603(arg1)
    print("OnSubStart4025603")
    this:CreateQuestNpc(arg1, npcs.Npc1096.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1096.alias, 40256):DoFreeStyle(1220, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1089.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1310.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1310.alias, 40256):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1322.id, 0, false, 0)
end

function Quest40256:OnSubFinish4025603(arg1)
    print("OnSubFinish4025603")
    this:NpcDestroyImmediately(3, npcs.Npc1096.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1310.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1322.alias)
end

function Quest40256:OnSubStart4025617(arg1)
    print("OnSubStart4025617")
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, true)
end

function Quest40256:OnSubFinish4025617(arg1)
    print("OnSubFinish4025617")
end

function Quest40256:OnSubStart4025602(arg1)
    print("OnSubStart4025602")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17454.id, 0, 4025602, 30, true)
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, true)
end

function Quest40256:OnSubFinish4025602(arg1)
    print("OnSubFinish4025602")
    this:NpcDestroyImmediately(20386, npcs.Npc17454.alias)
end

function Quest40256:OnSubFailed4025602(arg1)
    print("OnSubFailed4025602")
    this:RecycleAllRes()
end

function Quest40256:OnSubStart4025606(arg1)
    print("OnSubStart4025606")
end

function Quest40256:OnSubFinish4025606(arg1)
    print("OnSubFinish4025606")
end

function Quest40256:OnSubFailed4025606(arg1)
    print("OnSubFailed4025606")
    this:RecycleAllRes()
end

function Quest40256:OnSubStart4025607(arg1)
    print("OnSubStart4025607")
end

function Quest40256:OnSubFinish4025607(arg1)
    print("OnSubFinish4025607")
end

function Quest40256:OnSubFailed4025607(arg1)
    print("OnSubFailed4025607")
    this:RecycleAllRes()
end

function Quest40256:OnSubStart4025608(arg1)
    print("OnSubStart4025608")
end

function Quest40256:OnSubFinish4025608(arg1)
    print("OnSubFinish4025608")
end

function Quest40256:OnSubFailed4025608(arg1)
    print("OnSubFailed4025608")
    this:RecycleAllRes()
end

function Quest40256:OnSubStart4025605(arg1)
    print("OnSubStart4025605")
    this:CreateQuestNpc(arg1, npcs.Npc1086.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1091.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1329.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1095.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1095.alias, 40256):DoFreeStyle(1220, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1326.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40256):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, false)
end

function Quest40256:OnSubFinish4025605(arg1)
    print("OnSubFinish4025605")
end

function Quest40256:OnSubFailed4025605(arg1)
    print("OnSubFailed4025605")
    this:RecycleAllRes()
end

function Quest40256:OnSubStart4025609(arg1)
    print("OnSubStart4025609")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025609, 0, 40, 0.5, npcs.Npc17455.id)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40256):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, false)
end

function Quest40256:OnSubFinish4025609(arg1)
    print("OnSubFinish4025609")
    this:NpcDestroyImmediately(20386, npcs.Npc17455.alias)
end

function Quest40256:OnSubFailed4025609(arg1)
    print("OnSubFailed4025609")
    this:RecycleAllRes()
end

function Quest40256:OnSubStart4025618(arg1)
    print("OnSubStart4025618")
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40256):DoFreeStyle(1120, true, nil, true, true, false, true)
end

function Quest40256:OnSubFinish4025618(arg1)
    print("OnSubFinish4025618")
end

function Quest40256:OnSubStart4025610(arg1)
    print("OnSubStart4025610")
    this:NpcCreateWithNpcTrigger(npcs.Npc17456.id, 0, 8, 4025610)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40256):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:DeployStoryByQuest(134025601)
end

function Quest40256:OnSubFinish4025610(arg1)
    print("OnSubFinish4025610")
    this:NpcDestroyImmediately(20386, npcs.Npc17456.alias)
    this:CancelStoryByQuest(134025601)
end

function Quest40256:OnSubFailed4025610(arg1)
    print("OnSubFailed4025610")
    this:RecycleAllRes()
    this:CancelStoryByQuest(134025601)
end

function Quest40256:OnSubStart4025611(arg1)
    print("OnSubStart4025611")
    this:CreateQuestNpc(arg1, npcs.Npc17527.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc17455.id, 0, 12, 4025611)
    this:GetQuestNpcActor(npcs.Npc1326.alias, 40256):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:DeployStoryByQuest(134025600)
    this:DeployStoryByQuest(134025601)
    this:CreateLocalGadget(73009064, "1", {x = -1484.893, y = 203.674, z = 9867.349}, {x = 0, y = 120.009, z = 0}, 20386, nil, nil, false, 0, true, nil)
end

function Quest40256:OnSubFinish4025611(arg1)
    print("OnSubFinish4025611")
    this:NpcDestroyImmediately(20386, npcs.Npc17527.alias)
    this:NpcDestroyImmediately(20386, npcs.Npc17455.alias)
    this:NpcDestroyImmediately(20386, npcs.Npc1086.alias)
    this:NpcDestroyImmediately(20386, npcs.Npc1091.alias)
    this:NpcDestroyImmediately(20386, npcs.Npc1095.alias)
    this:NpcDestroyImmediately(20386, npcs.Npc1329.alias)
    this:NpcDestroyImmediately(20386, npcs.Npc1326.alias)
    this:CancelStoryByQuest(134025600)
    this:CancelStoryByQuest(134025601)
    this:RemoveLocalGadget(73009064, "1")
end

function Quest40256:OnSubFailed4025611(arg1)
    print("OnSubFailed4025611")
    this:RecycleAllRes()
    this:CancelStoryByQuest(134025601)
end

function Quest40256:OnSubStart4025619(arg1)
    print("OnSubStart4025619")
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, true)
end

function Quest40256:OnSubFinish4025619(arg1)
    print("OnSubFinish4025619")
end

function Quest40256:OnSubStart4025612(arg1)
    print("OnSubStart4025612")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025612, 0, 5, 0.5, npcs.Npc17454.id)
    this:CreateQuestNpc(arg1, npcs.Npc17527.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:DeployStoryByQuest(134025605)
    this:ActionSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_4025603, nil)
    end)
end

function Quest40256:OnSubFinish4025612(arg1)
    print("OnSubFinish4025612")
    this:NpcDestroyImmediately(20386, npcs.Npc17454.alias)
    this:NpcDestroyImmediately(20386, npcs.Npc17527.alias)
    this:ClearNarratorTask()
    this:CancelStoryByQuest(134025605)
end

function Quest40256:OnSubFailed4025612(arg1)
    print("OnSubFailed4025612")
    this:RecycleAllRes()
    this:CancelStoryByQuest(134025605)
end

function Quest40256:OnSubStart4025613(arg1)
    print("OnSubStart4025613")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025613, 0, 40, 0.5, npcs.Npc17455.id)
    this:GetQuestNpcActor(npcs.Npc1089.alias, 40256):DoFreeStyle(1230, true, nil, true, true, false, true)
end

function Quest40256:OnSubFinish4025613(arg1)
    print("OnSubFinish4025613")
    this:NpcDestroyImmediately(20386, npcs.Npc17455.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1089.alias)
    this:TransmitPlayerByData(arg1, 5, datas.TransmitPoint5, nil, nil, nil)
end

function Quest40256:OnSubFailed4025613(arg1)
    print("OnSubFailed4025613")
    this:RecycleAllRes()
end

function Quest40256:OnSubStart4025614(arg1)
    print("OnSubStart4025614")
    this:NpcCreateWithNpcTriggerAndBlackscreen(4025614, 0, 10, 0.5, npcs.Npc1089.id)
end

function Quest40256:OnSubFinish4025614(arg1)
    print("OnSubFinish4025614")
    this:NpcDestroyImmediately(3, npcs.Npc1089.alias)
end

function Quest40256:OnSubStart4025616(arg1)
    print("OnSubStart4025616")
    this:DeployStoryByQuest(134025602)
end

function Quest40256:OnSubFinish4025616(arg1)
    print("OnSubFinish4025616")
    this:CancelStoryByQuest(134025602)
end

function Quest40256:OnSubStart4025604(arg1)
    print("OnSubStart4025604")
end

function Quest40256:OnSubFinish4025604(arg1)
    print("OnSubFinish4025604")
    this:PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2252, dungeonId = 1352, questId = 4025604, questPointCfgId = 1}, datas.__EmbedClientConfig_19, nil, nil)
end

function Quest40256:OnSubFailed4025604(arg1)
    print("OnSubFailed4025604")
    this:RecycleAllRes()
end

return Quest40256
