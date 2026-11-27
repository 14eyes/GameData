require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77226 = class("Quest77226", QuestActorProxy)
Quest77226.defaultAlias = "Quest77226"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77226:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77226:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7722601"] = self.OnSubStart7722601,
        ["7722602"] = self.OnSubStart7722602,
        ["7722617"] = self.OnSubStart7722617,
        ["7722603"] = self.OnSubStart7722603,
        ["7722604"] = self.OnSubStart7722604,
        ["7722613"] = self.OnSubStart7722613,
        ["7722620"] = self.OnSubStart7722620,
        ["7722605"] = self.OnSubStart7722605,
        ["7722616"] = self.OnSubStart7722616,
        ["7722606"] = self.OnSubStart7722606,
        ["7722607"] = self.OnSubStart7722607,
        ["7722608"] = self.OnSubStart7722608,
        ["7722609"] = self.OnSubStart7722609,
        ["7722614"] = self.OnSubStart7722614,
        ["7722615"] = self.OnSubStart7722615,
        ["7722619"] = self.OnSubStart7722619,
        ["7722610"] = self.OnSubStart7722610,
        ["7722611"] = self.OnSubStart7722611,
        ["7722612"] = self.OnSubStart7722612,
        ["7722618"] = self.OnSubStart7722618
    }
end

function Quest77226:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7722601"] = self.OnSubFinish7722601,
        ["7722602"] = self.OnSubFinish7722602,
        ["7722617"] = self.OnSubFinish7722617,
        ["7722603"] = self.OnSubFinish7722603,
        ["7722604"] = self.OnSubFinish7722604,
        ["7722613"] = self.OnSubFinish7722613,
        ["7722620"] = self.OnSubFinish7722620,
        ["7722605"] = self.OnSubFinish7722605,
        ["7722616"] = self.OnSubFinish7722616,
        ["7722606"] = self.OnSubFinish7722606,
        ["7722607"] = self.OnSubFinish7722607,
        ["7722608"] = self.OnSubFinish7722608,
        ["7722609"] = self.OnSubFinish7722609,
        ["7722614"] = self.OnSubFinish7722614,
        ["7722615"] = self.OnSubFinish7722615,
        ["7722619"] = self.OnSubFinish7722619,
        ["7722610"] = self.OnSubFinish7722610,
        ["7722611"] = self.OnSubFinish7722611,
        ["7722612"] = self.OnSubFinish7722612,
        ["7722618"] = self.OnSubFinish7722618
    }
end

function Quest77226:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7722603"] = self.OnSubFailed7722603,
        ["7722605"] = self.OnSubFailed7722605,
        ["7722606"] = self.OnSubFailed7722606,
        ["7722607"] = self.OnSubFailed7722607,
        ["7722609"] = self.OnSubFailed7722609,
        ["7722614"] = self.OnSubFailed7722614,
        ["7722615"] = self.OnSubFailed7722615,
        ["7722610"] = self.OnSubFailed7722610
    }
end

function Quest77226:Start()
    print("Start")
end

function Quest77226:OnDestroy()
    print("OnDestroy")
end

function Quest77226:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77226:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77226:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77226:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7722608Trigger", 77226)
    this:ActorDestroy("Q7722609Trigger", 77226)
    this:ActorDestroy("Q7722614Trigger", 77226)
    this:ActorDestroy("Q7722615Trigger", 77226)
    this:ActorDestroy("Q7722616Trigger", 77226)
    this:ActorDestroy("Q7722617Trigger", 77226)
    this:ActorDestroy("Q7722619Trigger", 77226)
    this:ActorDestroy("Q7722620Trigger", 77226)
end

function Quest77226:ActorDestroy(arg1, arg2)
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

function Quest77226:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77226:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77226:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77226:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77226:OnSubStart7722601(arg1)
    print("OnSubStart7722601")
end

function Quest77226:OnSubFinish7722601(arg1)
    print("OnSubFinish7722601")
    this:QuestNarratorTask(datas.NarratorWithId_7722601, nil)
end

function Quest77226:OnSubStart7722602(arg1)
    print("OnSubStart7722602")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1334.id, 0, 7722602, 15, true)
end

function Quest77226:OnSubFinish7722602(arg1)
    print("OnSubFinish7722602")
    this:NpcDestroyImmediately(1164, npcs.Npc1334.alias)
    this:ClearNarratorTask()
end

function Quest77226:OnSubStart7722617(arg1)
    print("OnSubStart7722617")
    actorMgr:CreateActorWithPos("Q7722617Trigger", "Actor/Gadget/Q7722617Trigger", 70900002, 0, points._Q7722617TriggerPoint_.pos, points._Q7722617TriggerPoint_.rot, true, false, 1164, nil, 0, 77226)
end

function Quest77226:OnSubFinish7722617(arg1)
    print("OnSubFinish7722617")
    this:ActorDestroy("Q7722617Trigger", 77226)
end

function Quest77226:OnSubStart7722603(arg1)
    print("OnSubStart7722603")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:ShowBlackScreenWithDialogText(0, 4, 0, nil, nil, nil, 0, false, true)
    this:DeployRangeStoryByQuest(213372101, 3, {x = 9628.088, y = 220.345, z = 4222.575}, 1500, 1600)
end

function Quest77226:OnSubFinish7722603(arg1)
    print("OnSubFinish7722603")
    this:TransmitPlayerByData(arg1, 1, datas.TransmitData_7722603, nil, nil, nil)
    this:CancelRangeStoryByQuest(213372101)
end

function Quest77226:OnSubFailed7722603(arg1)
    print("OnSubFailed7722603")
    this:RecycleAllRes()
end

function Quest77226:OnSubStart7722604(arg1)
    print("OnSubStart7722604")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1338.id, 0, 7722604, 30, true)
end

function Quest77226:OnSubFinish7722604(arg1)
    print("OnSubFinish7722604")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
end

function Quest77226:OnSubStart7722613(arg1)
    print("OnSubStart7722613")
    this:DeployRangeStoryByQuest(147722600, 3, {x = 8885.342, y = 208.947, z = 3408.238}, 60, 80)
end

function Quest77226:OnSubFinish7722613(arg1)
    print("OnSubFinish7722613")
end

function Quest77226:OnSubStart7722620(arg1)
    print("OnSubStart7722620")
    this:NotifyTo(npcs.Npc3602.alias, 1, true)
    this:NotifyTo(npcs.Npc3605.alias, 1, true)
    actorMgr:CreateActorWithPos("Q7722620Trigger", "Actor/Gadget/Q7722620Trigger", 70900002, 0, points._Q7722620TriggerPoint_.pos, points._Q7722620TriggerPoint_.rot, true, false, 3, nil, 0, 77226)
    this:DeployRangeStoryByQuest(147722600, 3, {x = 8885.342, y = 208.947, z = 3408.238}, 60, 80)
end

function Quest77226:OnSubFinish7722620(arg1)
    print("OnSubFinish7722620")
    this:CancelRangeStoryByQuest(147722600)
end

function Quest77226:OnSubStart7722605(arg1)
    print("OnSubStart7722605")
    this:NpcCreateWithNpcTrigger(npcs.Npc1338.id, 0, 30, 7722605)
    this:NotifyTo(npcs.Npc3602.alias, 1, true)
    this:NotifyTo(npcs.Npc3605.alias, 1, true)
end

function Quest77226:OnSubFinish7722605(arg1)
    print("OnSubFinish7722605")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
end

function Quest77226:OnSubFailed7722605(arg1)
    print("OnSubFailed7722605")
    this:RecycleAllRes()
end

function Quest77226:OnSubStart7722616(arg1)
    print("OnSubStart7722616")
    this:NotifyTo(npcs.Npc3602.alias, 1, true)
    this:NotifyTo(npcs.Npc3605.alias, 1, true)
    actorMgr:CreateActorWithPos("Q7722616Trigger", "Actor/Gadget/Q7722616Trigger", 70900002, 0, points._Q7722616TriggerPoint_.pos, points._Q7722616TriggerPoint_.rot, true, false, 3, nil, 0, 77226)
end

function Quest77226:OnSubFinish7722616(arg1)
    print("OnSubFinish7722616")
end

function Quest77226:OnSubStart7722606(arg1)
    print("OnSubStart7722606")
    this:NotifyTo(npcs.Npc3602.alias, 1, true)
    this:NotifyTo(npcs.Npc3605.alias, 1, true)
end

function Quest77226:OnSubFinish7722606(arg1)
    print("OnSubFinish7722606")
    this:LightNotifyTo(npcs.Npc3602.alias, 0, true)
    this:LightNotifyTo(npcs.Npc3605.alias, 0, true)
    this:TransmitPlayerByData(arg1, 1, datas.TransmitData_7722606, nil, nil, nil)
end

function Quest77226:OnSubFailed7722606(arg1)
    print("OnSubFailed7722606")
    this:RecycleAllRes()
end

function Quest77226:OnSubStart7722607(arg1)
    print("OnSubStart7722607")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc1338.id, 0, 7722607, 20, true)
end

function Quest77226:OnSubFinish7722607(arg1)
    print("OnSubFinish7722607")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
end

function Quest77226:OnSubFailed7722607(arg1)
    print("OnSubFailed7722607")
    this:RecycleAllRes()
end

function Quest77226:OnSubStart7722608(arg1)
    print("OnSubStart7722608")
    actorMgr:CreateActorWithPos("Q7722608Trigger", "Actor/Gadget/Q7722608Trigger", 70900002, 0, points._Q7722608TriggerPoint_.pos, points._Q7722608TriggerPoint_.rot, true, false, 3, nil, 0, 77226)
end

function Quest77226:OnSubFinish7722608(arg1)
    print("OnSubFinish7722608")
end

function Quest77226:OnSubStart7722609(arg1)
    print("OnSubStart7722609")
    this:DeployRangeStoryByQuest(147722601, 3, {x = 8912.312, y = 210.215, z = 3174.741}, 200, 220)
    actorMgr:CreateActorWithPos("Q7722609Trigger", "Actor/Gadget/Q7722609Trigger", 70900002, 0, points._Q7722609TriggerPoint_.pos, points._Q7722609TriggerPoint_.rot, true, false, 3, nil, 0, 77226)
    this:LevelReadySafeCall(function(arg1_2)
        this:ActionSafeCall(nil)
        if this:GetQuestVar(7722609, 0) == 1 then
            this:TransmitPlayerByData(arg1, 1, datas.TransmitData_7722606, nil, nil, nil)
        end
    end)
end

function Quest77226:OnSubFinish7722609(arg1)
    print("OnSubFinish7722609")
    this:ActorDestroy("Q7722609Trigger", 77226)
    this:CancelRangeStoryByQuest(147722601)
end

function Quest77226:OnSubFailed7722609(arg1)
    print("OnSubFailed7722609")
    this:RecycleAllRes()
end

function Quest77226:OnSubStart7722614(arg1)
    print("OnSubStart7722614")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7722614, 0, 40, 1, npcs.Npc22428.id)
    actorMgr:CreateActorWithPos("Q7722614Trigger", "Actor/Gadget/Q7722614Trigger", 70900002, 0, points._Q7722614TriggerPoint_.pos, points._Q7722614TriggerPoint_.rot, true, false, 3, nil, 0, 77226)
end

function Quest77226:OnSubFinish7722614(arg1)
    print("OnSubFinish7722614")
    this:NpcDestroyImmediately(3, npcs.Npc22428.alias)
    this:ActorDestroy("Q7722614Trigger", 77226)
end

function Quest77226:OnSubFailed7722614(arg1)
    print("OnSubFailed7722614")
    this:RecycleAllRes()
end

function Quest77226:OnSubStart7722615(arg1)
    print("OnSubStart7722615")
    actorMgr:CreateActorWithPos("Q7722615Trigger", "Actor/Gadget/Q7722615Trigger", 70900002, 0, points._Q7722615TriggerPoint_.pos, points._Q7722615TriggerPoint_.rot, true, false, 3, nil, 0, 77226)
end

function Quest77226:OnSubFinish7722615(arg1)
    print("OnSubFinish7722615")
    this:ShowBlackScreenWithDialogText(0, 3, 0, nil, nil, nil, 0, false, true)
    this:TransmitPlayerByData(arg1, 1, datas.TransmitData_7722615, nil, nil, nil)
    this:ActorDestroy("Q7722615Trigger", 77226)
end

function Quest77226:OnSubFailed7722615(arg1)
    print("OnSubFailed7722615")
    this:RecycleAllRes()
end

function Quest77226:OnSubStart7722619(arg1)
    print("OnSubStart7722619")
    actorMgr:CreateActorWithPos("Q7722619Trigger", "Actor/Gadget/Q7722619Trigger", 70900002, 0, points._Q7722619TriggerPoint_.pos, points._Q7722619TriggerPoint_.rot, true, false, 3, nil, 0, 77226)
end

function Quest77226:OnSubFinish7722619(arg1)
    print("OnSubFinish7722619")
    this:ActorDestroy("Q7722619Trigger", 77226)
end

function Quest77226:OnSubStart7722610(arg1)
    print("OnSubStart7722610")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1338.id, 0, 7722610, 10, true)
end

function Quest77226:OnSubFinish7722610(arg1)
    print("OnSubFinish7722610")
    this:NpcDestroyImmediately(3, npcs.Npc1338.alias)
end

function Quest77226:OnSubFailed7722610(arg1)
    print("OnSubFailed7722610")
    this:RecycleAllRes()
end

function Quest77226:OnSubStart7722611(arg1)
    print("OnSubStart7722611")
end

function Quest77226:OnSubFinish7722611(arg1)
    print("OnSubFinish7722611")
    this:QuestNarratorTask(datas.NarratorWithId_7722611, nil)
end

function Quest77226:OnSubStart7722612(arg1)
    print("OnSubStart7722612")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1338.id, 0, 7722612, 15, true)
end

function Quest77226:OnSubFinish7722612(arg1)
    print("OnSubFinish7722612")
    this:NpcDestroyImmediately(1164, npcs.Npc1338.alias)
end

function Quest77226:OnSubStart7722618(arg1)
    print("OnSubStart7722618")
    actorUtils.FinishQuestWithParam({false}, {7722618})
end

function Quest77226:OnSubFinish7722618(arg1)
    print("OnSubFinish7722618")
end

return Quest77226
