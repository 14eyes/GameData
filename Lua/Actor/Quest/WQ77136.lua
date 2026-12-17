require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77136 = class("Quest77136", QuestActorProxy)
Quest77136.defaultAlias = "Quest77136"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77136:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77136:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7713601"] = self.OnSubStart7713601,
        ["7713602"] = self.OnSubStart7713602,
        ["7713603"] = self.OnSubStart7713603,
        ["7713604"] = self.OnSubStart7713604,
        ["7713605"] = self.OnSubStart7713605,
        ["7713606"] = self.OnSubStart7713606,
        ["7713608"] = self.OnSubStart7713608,
        ["7713609"] = self.OnSubStart7713609,
        ["7713610"] = self.OnSubStart7713610,
        ["7713611"] = self.OnSubStart7713611,
        ["7713657"] = self.OnSubStart7713657,
        ["7713658"] = self.OnSubStart7713658,
        ["7713612"] = self.OnSubStart7713612,
        ["7713613"] = self.OnSubStart7713613,
        ["7713659"] = self.OnSubStart7713659,
        ["7713615"] = self.OnSubStart7713615,
        ["7713616"] = self.OnSubStart7713616,
        ["7713660"] = self.OnSubStart7713660,
        ["7713620"] = self.OnSubStart7713620,
        ["7713617"] = self.OnSubStart7713617,
        ["7713618"] = self.OnSubStart7713618,
        ["7713619"] = self.OnSubStart7713619,
        ["7713621"] = self.OnSubStart7713621,
        ["7713622"] = self.OnSubStart7713622,
        ["7713623"] = self.OnSubStart7713623,
        ["7713624"] = self.OnSubStart7713624,
        ["7713607"] = self.OnSubStart7713607,
        ["7713629"] = self.OnSubStart7713629,
        ["7713630"] = self.OnSubStart7713630,
        ["7713634"] = self.OnSubStart7713634,
        ["7713635"] = self.OnSubStart7713635,
        ["7713654"] = self.OnSubStart7713654,
        ["7713627"] = self.OnSubStart7713627,
        ["7713637"] = self.OnSubStart7713637,
        ["7713638"] = self.OnSubStart7713638,
        ["7713636"] = self.OnSubStart7713636,
        ["7713633"] = self.OnSubStart7713633,
        ["7713639"] = self.OnSubStart7713639,
        ["7713625"] = self.OnSubStart7713625,
        ["7713632"] = self.OnSubStart7713632,
        ["7713640"] = self.OnSubStart7713640,
        ["7713641"] = self.OnSubStart7713641,
        ["7713643"] = self.OnSubStart7713643,
        ["7713644"] = self.OnSubStart7713644,
        ["7713645"] = self.OnSubStart7713645,
        ["7713646"] = self.OnSubStart7713646,
        ["7713647"] = self.OnSubStart7713647,
        ["7713648"] = self.OnSubStart7713648,
        ["7713649"] = self.OnSubStart7713649,
        ["7713626"] = self.OnSubStart7713626
    }
end

function Quest77136:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7713601"] = self.OnSubFinish7713601,
        ["7713602"] = self.OnSubFinish7713602,
        ["7713603"] = self.OnSubFinish7713603,
        ["7713604"] = self.OnSubFinish7713604,
        ["7713605"] = self.OnSubFinish7713605,
        ["7713606"] = self.OnSubFinish7713606,
        ["7713608"] = self.OnSubFinish7713608,
        ["7713609"] = self.OnSubFinish7713609,
        ["7713610"] = self.OnSubFinish7713610,
        ["7713611"] = self.OnSubFinish7713611,
        ["7713657"] = self.OnSubFinish7713657,
        ["7713658"] = self.OnSubFinish7713658,
        ["7713612"] = self.OnSubFinish7713612,
        ["7713613"] = self.OnSubFinish7713613,
        ["7713659"] = self.OnSubFinish7713659,
        ["7713615"] = self.OnSubFinish7713615,
        ["7713616"] = self.OnSubFinish7713616,
        ["7713660"] = self.OnSubFinish7713660,
        ["7713620"] = self.OnSubFinish7713620,
        ["7713617"] = self.OnSubFinish7713617,
        ["7713618"] = self.OnSubFinish7713618,
        ["7713619"] = self.OnSubFinish7713619,
        ["7713621"] = self.OnSubFinish7713621,
        ["7713622"] = self.OnSubFinish7713622,
        ["7713623"] = self.OnSubFinish7713623,
        ["7713624"] = self.OnSubFinish7713624,
        ["7713607"] = self.OnSubFinish7713607,
        ["7713629"] = self.OnSubFinish7713629,
        ["7713630"] = self.OnSubFinish7713630,
        ["7713634"] = self.OnSubFinish7713634,
        ["7713635"] = self.OnSubFinish7713635,
        ["7713654"] = self.OnSubFinish7713654,
        ["7713627"] = self.OnSubFinish7713627,
        ["7713637"] = self.OnSubFinish7713637,
        ["7713638"] = self.OnSubFinish7713638,
        ["7713636"] = self.OnSubFinish7713636,
        ["7713633"] = self.OnSubFinish7713633,
        ["7713639"] = self.OnSubFinish7713639,
        ["7713625"] = self.OnSubFinish7713625,
        ["7713632"] = self.OnSubFinish7713632,
        ["7713640"] = self.OnSubFinish7713640,
        ["7713641"] = self.OnSubFinish7713641,
        ["7713643"] = self.OnSubFinish7713643,
        ["7713644"] = self.OnSubFinish7713644,
        ["7713645"] = self.OnSubFinish7713645,
        ["7713646"] = self.OnSubFinish7713646,
        ["7713647"] = self.OnSubFinish7713647,
        ["7713648"] = self.OnSubFinish7713648,
        ["7713649"] = self.OnSubFinish7713649,
        ["7713626"] = self.OnSubFinish7713626
    }
end

function Quest77136:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7713603"] = self.OnSubFailed7713603, ["7713604"] = self.OnSubFailed7713604}
end

function Quest77136:Start()
    print("Start")
end

function Quest77136:OnDestroy()
    print("OnDestroy")
end

function Quest77136:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77136:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77136:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77136:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7713602Trigger", 0)
    this:ActorDestroy("Q7713603Trigger", 77136)
    this:ActorDestroy("Q7713608Trigger", 0)
    this:ActorDestroy("Q7713610Trigger", 0)
    this:ActorDestroy("Q7713611Trigger", 77136)
    this:ActorDestroy("Q7713617Trigger", 0)
    this:ActorDestroy("Q7713621Trigger", 77136)
    this:ActorDestroy("Q7713622Trigger", 77136)
    this:ActorDestroy("Q7713629Trigger", 77136)
    this:ActorDestroy("Q7713630Trigger", 0)
    this:ActorDestroy("Q7713640Trigger", 0)
    this:ActorDestroy("Q7713643Trigger", 0)
    this:ActorDestroy("Q7713648Trigger", 0)
    this:ActorDestroy("Q7713647Trigger", 0)
    this:ActorDestroy("Q7713649Trigger", 0)
    this:ActorDestroy("Q7713606Trigger", 77136)
    this:ActorDestroy("Q7713615Trigger", 77136)
    this:ActorDestroy("Q7713634Trigger", 77136)
    this:ActorDestroy("Q7713635Trigger", 77136)
    this:ActorDestroy("Q7713637Trigger", 77136)
    this:ActorDestroy("Q7713641Trigger", 77136)
    this:ActorDestroy("Q7713644Trigger", 77136)
    this:ActorDestroy("Q7713657Trigger_1", 77136)
    this:ActorDestroy("Q7713658Trigger", 77136)
    this:ActorDestroy("Q7713660Trigger", 77136)
    this:ActorDestroy("Q7713618Trigger", 77136)
    this:ActorDestroy("Q7713604Trigger", 77136)
    this:BanCrowdNpc(3721, 31, datas.InstanceIDList, false, true)
end

function Quest77136:ActorDestroy(arg1, arg2)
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

function Quest77136:NpcDestroyWithDither(arg1, arg2)
    this:GetQuestNpcActor(arg2, 0):DestroyWithDitherEx(1)
    this:CallDelay(1, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end)
end

function Quest77136:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77136:NpcDestroyWithAfterIntercall(arg1, arg2)
    this:AfterInterCall(function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end)
end

function Quest77136:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77136:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77136:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77136:CallDelayNpcCreateWithNpcTriggerAndBlack(arg1, arg2, arg3, arg4, arg5)
    this:CallDelayByQuest("Q" .. arg1 .. "N" .. arg5 .. "CallDelay", 2, function(arg1_2)
        this:CreateQuestNpcWithTriggerBlackEx("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, 0.5, arg4, 0.5, 2)
    end)
end

function Quest77136:OnSubStart7713601(arg1)
    print("OnSubStart7713601")
    this:CreateQuestNpc(arg1, npcs.Npc22442.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22424.id, 0, false, 0)
end

function Quest77136:OnSubFinish7713601(arg1)
    print("OnSubFinish7713601")
    this:NpcDestroyWithDither(3, npcs.Npc22442.alias)
    this:NpcDestroyWithDither(3, npcs.Npc22424.alias)
    this:QuestNarratorTask(datas.NarratorWithId_7713602, nil)
    this:EnterSceneLookCamera({x = 10107.97, y = -314.867, z = 4445.72}, 0, 3, true, true)
end

function Quest77136:OnSubStart7713602(arg1)
    print("OnSubStart7713602")
    actorMgr:CreateActorWithPos("Q7713602Trigger", "Actor/Gadget/Q7713602Trigger", 70900002, 0, points._Q7713602TriggerPoint_.pos, points._Q7713602TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77136:OnSubFinish7713602(arg1)
    print("OnSubFinish7713602")
end

function Quest77136:OnSubStart7713603(arg1)
    print("OnSubStart7713603")
    actorMgr:CreateActorWithPos("Q7713603Trigger", "Actor/Gadget/Q7713603Trigger", 70900002, 0, points._Q7713603TriggerPoint_.pos, points._Q7713603TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
    this:BanCrowdNpc(3721, 31, datas.InstanceIDList, true, true)
end

function Quest77136:OnSubFinish7713603(arg1)
    print("OnSubFinish7713603")
end

function Quest77136:OnSubFailed7713603(arg1)
    print("OnSubFailed7713603")
    this:RecycleAllRes()
end

function Quest77136:OnSubStart7713604(arg1)
    print("OnSubStart7713604")
    actorMgr:CreateActorWithPos("Q7713604Trigger", "Actor/Gadget/Q7713604Trigger", 70900002, 0, points._Q7713604TriggerPoint_.pos, points._Q7713604TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713604(arg1)
    print("OnSubFinish7713604")
end

function Quest77136:OnSubFailed7713604(arg1)
    print("OnSubFailed7713604")
    this:RecycleAllRes()
end

function Quest77136:OnSubStart7713605(arg1)
    print("OnSubStart7713605")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc22442.id, 0, 7713605, 5, true)
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc22424.id, 0, 7713605, 0, true)
end

function Quest77136:OnSubFinish7713605(arg1)
    print("OnSubFinish7713605")
    this:NpcDestroyWithAfterIntercall(3, npcs.Npc22442.alias)
    this:NpcDestroyWithAfterIntercall(3, npcs.Npc22424.alias)
end

function Quest77136:OnSubStart7713606(arg1)
    print("OnSubStart7713606")
    this:NpcCreateWithNpcTrigger(npcs.Npc22801.id, 0, 15, 7713606)
    actorMgr:CreateActorWithPos("Q7713606Trigger", "Actor/Gadget/Q7713606Trigger", 70900002, 0, points._Q7713606TriggerPoint_.pos, points._Q7713606TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713606(arg1)
    print("OnSubFinish7713606")
end

function Quest77136:OnSubStart7713608(arg1)
    print("OnSubStart7713608")
    actorMgr:CreateActorWithPos("Q7713608Trigger", "Actor/Gadget/Q7713608Trigger", 70900002, 0, points._Q7713608TriggerPoint_.pos, points._Q7713608TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77136:OnSubFinish7713608(arg1)
    print("OnSubFinish7713608")
    this:NpcDestroyWithAfterIntercall(3, npcs.Npc22801.alias)
end

function Quest77136:OnSubStart7713609(arg1)
    print("OnSubStart7713609")
end

function Quest77136:OnSubFinish7713609(arg1)
    print("OnSubFinish7713609")
end

function Quest77136:OnSubStart7713610(arg1)
    print("OnSubStart7713610")
    actorMgr:CreateActorWithPos("Q7713610Trigger", "Actor/Gadget/Q7713610Trigger", 70900002, 0, points._Q7713610TriggerPoint_.pos, points._Q7713610TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77136:OnSubFinish7713610(arg1)
    print("OnSubFinish7713610")
end

function Quest77136:OnSubStart7713611(arg1)
    print("OnSubStart7713611")
    actorMgr:CreateActorWithPos("Q7713611Trigger", "Actor/Gadget/Q7713611Trigger", 70900002, 0, points.Q7713611Trigger.pos, points.Q7713611Trigger.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713611(arg1)
    print("OnSubFinish7713611")
end

function Quest77136:OnSubStart7713657(arg1)
    print("OnSubStart7713657")
    actorMgr:CreateActorWithPos("Q7713657Trigger_1", "Actor/Gadget/Q7713657Trigger_1", 70900002, 0, points._Q7713657Trigger_1Point_.pos, points._Q7713657Trigger_1Point_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713657(arg1)
    print("OnSubFinish7713657")
    this:ActorDestroy("Q7713657Trigger_1", 77136)
end

function Quest77136:OnSubStart7713658(arg1)
    print("OnSubStart7713658")
    actorMgr:CreateActorWithPos("Q7713658Trigger", "Actor/Gadget/Q7713658Trigger", 70900002, 0, points._Q7713658TriggerPoint_.pos, points._Q7713658TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713658(arg1)
    print("OnSubFinish7713658")
end

function Quest77136:OnSubStart7713612(arg1)
    print("OnSubStart7713612")
end

function Quest77136:OnSubFinish7713612(arg1)
    print("OnSubFinish7713612")
    this:QuestNarratorTask(datas.NarratorWithId_7713613, nil)
    this:CallDelayByQuest("", 4, function(arg1)
        this:EnterSceneLookCamera({x = 10450.63, y = -25.005, z = 3804.948}, 0, 4, true, false)
    end)
end

function Quest77136:OnSubStart7713613(arg1)
    print("OnSubStart7713613")
end

function Quest77136:OnSubFinish7713613(arg1)
    print("OnSubFinish7713613")
end

function Quest77136:OnSubStart7713659(arg1)
    print("OnSubStart7713659")
    this:NpcCreateWithNpcTrigger(npcs.Npc22442.id, 0, 10, 7713659)
end

function Quest77136:OnSubFinish7713659(arg1)
    print("OnSubFinish7713659")
    this:NpcDestroyWithDither(3, npcs.Npc22442.alias)
end

function Quest77136:OnSubStart7713615(arg1)
    print("OnSubStart7713615")
    actorMgr:CreateActorWithPos("Q7713615Trigger", "Actor/Gadget/Q7713615Trigger", 70900002, 0, points._Q7713615TriggerPoint_.pos, points._Q7713615TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713615(arg1)
    print("OnSubFinish7713615")
    this:ActorDestroy("Q7713615Trigger", 77136)
    this:QuestNarratorTask(datas.NarratorWithId_7713615, nil)
end

function Quest77136:OnSubStart7713616(arg1)
    print("OnSubStart7713616")
end

function Quest77136:OnSubFinish7713616(arg1)
    print("OnSubFinish7713616")
    this:CallDelayByQuest("", 5, function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_77136601, nil)
    end)
end

function Quest77136:OnSubStart7713660(arg1)
    print("OnSubStart7713660")
    actorMgr:CreateActorWithPos("Q7713660Trigger", "Actor/Gadget/Q7713660Trigger", 70900002, 0, points._Q7713660TriggerPoint_.pos, points._Q7713660TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713660(arg1)
    print("OnSubFinish7713660")
end

function Quest77136:OnSubStart7713620(arg1)
    print("OnSubStart7713620")
    this:CreateQuestNpc(arg1, npcs.Npc22442.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22424.id, 0, false, 0)
end

function Quest77136:OnSubFinish7713620(arg1)
    print("OnSubFinish7713620")
    this:NpcDestroyWithDither(3, npcs.Npc22442.alias)
    this:NpcDestroyWithDither(3, npcs.Npc22424.alias)
end

function Quest77136:OnSubStart7713617(arg1)
    print("OnSubStart7713617")
    actorMgr:CreateActorWithPos("Q7713617Trigger", "Actor/Gadget/Q7713617Trigger", 70900002, 0, points._Q7713617TriggerPoint_.pos, points._Q7713617TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77136:OnSubFinish7713617(arg1)
    print("OnSubFinish7713617")
end

function Quest77136:OnSubStart7713618(arg1)
    print("OnSubStart7713618")
    actorMgr:CreateActorWithPos("Q7713618Trigger", "Actor/Gadget/Q7713618Trigger", 70900002, 0, points._Q7713618TriggerPoint_.pos, points._Q7713618TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713618(arg1)
    print("OnSubFinish7713618")
end

function Quest77136:OnSubStart7713619(arg1)
    print("OnSubStart7713619")
end

function Quest77136:OnSubFinish7713619(arg1)
    print("OnSubFinish7713619")
    this:QuestNarratorTask(datas.NarratorWithId_7713619, nil)
end

function Quest77136:OnSubStart7713621(arg1)
    print("OnSubStart7713621")
    actorMgr:CreateActorWithPos("Q7713621Trigger", "Actor/Gadget/Q7713621Trigger", 70900002, 0, points._Q7713621TriggerPoint_.pos, points._Q7713621TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713621(arg1)
    print("OnSubFinish7713621")
end

function Quest77136:OnSubStart7713622(arg1)
    print("OnSubStart7713622")
    actorMgr:CreateActorWithPos("Q7713622Trigger", "Actor/Gadget/Q7713622Trigger", 70900002, 0, points._Q7713622TriggerPoint_.pos, points._Q7713622TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713622(arg1)
    print("OnSubFinish7713622")
    this:ActorDestroy("Q7713622Trigger", 77136)
end

function Quest77136:OnSubStart7713623(arg1)
    print("OnSubStart7713623")
    this:CreateQuestNpc(arg1, npcs.Npc22442.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22424.id, 0, false, 0)
end

function Quest77136:OnSubFinish7713623(arg1)
    print("OnSubFinish7713623")
    this:NpcDestroyWithDither(3, npcs.Npc22442.alias)
    this:NpcDestroyWithDither(3, npcs.Npc22424.alias)
    this:CallDelayByQuest("", 0.5, function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_7713624, nil)
    end)
end

function Quest77136:OnSubStart7713624(arg1)
    print("OnSubStart7713624")
end

function Quest77136:OnSubFinish7713624(arg1)
    print("OnSubFinish7713624")
end

function Quest77136:OnSubStart7713607(arg1)
    print("OnSubStart7713607")
end

function Quest77136:OnSubFinish7713607(arg1)
    print("OnSubFinish7713607")
end

function Quest77136:OnSubStart7713629(arg1)
    print("OnSubStart7713629")
    actorMgr:CreateActorWithPos("Q7713629Trigger", "Actor/Gadget/Q7713629Trigger", 70900002, 0, points._Q7713629TriggerPoint_.pos, points._Q7713629TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713629(arg1)
    print("OnSubFinish7713629")
end

function Quest77136:OnSubStart7713630(arg1)
    print("OnSubStart7713630")
    actorMgr:CreateActorWithPos("Q7713630Trigger", "Actor/Gadget/Q7713630Trigger", 70900002, 0, points._Q7713630TriggerPoint_.pos, points._Q7713630TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77136:OnSubFinish7713630(arg1)
    print("OnSubFinish7713630")
end

function Quest77136:OnSubStart7713634(arg1)
    print("OnSubStart7713634")
    actorMgr:CreateActorWithPos("Q7713634Trigger", "Actor/Gadget/Q7713634Trigger", 70900002, 0, points._Q7713634TriggerPoint_.pos, points._Q7713634TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713634(arg1)
    print("OnSubFinish7713634")
end

function Quest77136:OnSubStart7713635(arg1)
    print("OnSubStart7713635")
    actorMgr:CreateActorWithPos("Q7713635Trigger", "Actor/Gadget/Q7713635Trigger", 70900002, 0, points._Q7713635TriggerPoint_.pos, points._Q7713635TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713635(arg1)
    print("OnSubFinish7713635")
end

function Quest77136:OnSubStart7713654(arg1)
    print("OnSubStart7713654")
end

function Quest77136:OnSubFinish7713654(arg1)
    print("OnSubFinish7713654")
end

function Quest77136:OnSubStart7713627(arg1)
    print("OnSubStart7713627")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc22442.id, 0, 7713627, 7, true)
end

function Quest77136:OnSubFinish7713627(arg1)
    print("OnSubFinish7713627")
    this:NpcDestroyWithDither(3, npcs.Npc22442.alias)
end

function Quest77136:OnSubStart7713637(arg1)
    print("OnSubStart7713637")
    actorMgr:CreateActorWithPos("Q7713637Trigger", "Actor/Gadget/Q7713637Trigger", 70900002, 0, points._Q7713637TriggerPoint_.pos, points._Q7713637TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713637(arg1)
    print("OnSubFinish7713637")
    this:QuestNarratorTask(datas.NarratorWithId_771363701, nil)
end

function Quest77136:OnSubStart7713638(arg1)
    print("OnSubStart7713638")
end

function Quest77136:OnSubFinish7713638(arg1)
    print("OnSubFinish7713638")
    this:CallDelayByQuest("", 1, function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_7713636, nil)
    end)
end

function Quest77136:OnSubStart7713636(arg1)
    print("OnSubStart7713636")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7713636, 0, 10, 0.5, npcs.Npc22442.id)
end

function Quest77136:OnSubFinish7713636(arg1)
    print("OnSubFinish7713636")
    this:NpcDestroyImmediately(3, npcs.Npc22442.alias)
end

function Quest77136:OnSubStart7713633(arg1)
    print("OnSubStart7713633")
end

function Quest77136:OnSubFinish7713633(arg1)
    print("OnSubFinish7713633")
end

function Quest77136:OnSubStart7713639(arg1)
    print("OnSubStart7713639")
end

function Quest77136:OnSubFinish7713639(arg1)
    print("OnSubFinish7713639")
end

function Quest77136:OnSubStart7713625(arg1)
    print("OnSubStart7713625")
    this:CallDelayNpcCreateWithNpcTriggerAndBlack(7713625, 0, 10, 0.5, npcs.Npc22442.id)
    this:CallDelayNpcCreateWithNpcTriggerAndBlack(7713625, 0, 0, 0, npcs.Npc22424.id)
end

function Quest77136:OnSubFinish7713625(arg1)
    print("OnSubFinish7713625")
    this:NpcDestroyWithDither(3, npcs.Npc22442.alias)
    this:NpcDestroyWithDither(3, npcs.Npc22424.alias)
end

function Quest77136:OnSubStart7713632(arg1)
    print("OnSubStart7713632")
end

function Quest77136:OnSubFinish7713632(arg1)
    print("OnSubFinish7713632")
end

function Quest77136:OnSubStart7713640(arg1)
    print("OnSubStart7713640")
    actorMgr:CreateActorWithPos("Q7713640Trigger", "Actor/Gadget/Q7713640Trigger", 70900002, 0, points._Q7713640TriggerPoint_.pos, points._Q7713640TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77136:OnSubFinish7713640(arg1)
    print("OnSubFinish7713640")
end

function Quest77136:OnSubStart7713641(arg1)
    print("OnSubStart7713641")
    actorMgr:CreateActorWithPos("Q7713641Trigger", "Actor/Gadget/Q7713641Trigger", 70900002, 0, points._Q7713641TriggerPoint_.pos, points._Q7713641TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713641(arg1)
    print("OnSubFinish7713641")
    this:QuestNarratorTask(datas.NarratorWithId_7713641, nil)
end

function Quest77136:OnSubStart7713643(arg1)
    print("OnSubStart7713643")
    actorMgr:CreateActorWithPos("Q7713643Trigger", "Actor/Gadget/Q7713643Trigger", 70900002, 0, points._Q7713643TriggerPoint_.pos, points._Q7713643TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77136:OnSubFinish7713643(arg1)
    print("OnSubFinish7713643")
end

function Quest77136:OnSubStart7713644(arg1)
    print("OnSubStart7713644")
    actorMgr:CreateActorWithPos("Q7713644Trigger", "Actor/Gadget/Q7713644Trigger", 70900002, 0, points._Q7713644TriggerPoint_.pos, points._Q7713644TriggerPoint_.rot, true, false, 3, nil, 0, 77136)
end

function Quest77136:OnSubFinish7713644(arg1)
    print("OnSubFinish7713644")
end

function Quest77136:OnSubStart7713645(arg1)
    print("OnSubStart7713645")
    this:PlayCutsceneIndex(7713601, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7713645})
    end, nil, nil, false)
end

function Quest77136:OnSubFinish7713645(arg1)
    print("OnSubFinish7713645")
end

function Quest77136:OnSubStart7713646(arg1)
    print("OnSubStart7713646")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc22442.id, 0, 7713646, 10, true)
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc22424.id, 0, 7713646, 0, true)
end

function Quest77136:OnSubFinish7713646(arg1)
    print("OnSubFinish7713646")
    this:NpcDestroyImmediately(3, npcs.Npc22442.alias)
    this:NpcDestroyWithDither(3, npcs.Npc22424.alias)
end

function Quest77136:OnSubStart7713647(arg1)
    print("OnSubStart7713647")
    actorMgr:CreateActorWithPos("Q7713647Trigger", "Actor/Gadget/Q7713647Trigger", 70900002, 0, points._Q7713647TriggerPoint_.pos, points._Q7713647TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77136:OnSubFinish7713647(arg1)
    print("OnSubFinish7713647")
end

function Quest77136:OnSubStart7713648(arg1)
    print("OnSubStart7713648")
    actorMgr:CreateActorWithPos("Q7713648Trigger", "Actor/Gadget/Q7713648Trigger", 70900002, 0, points._Q7713648TriggerPoint_.pos, points._Q7713648TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77136:OnSubFinish7713648(arg1)
    print("OnSubFinish7713648")
end

function Quest77136:OnSubStart7713649(arg1)
    print("OnSubStart7713649")
    actorMgr:CreateActorWithPos("Q7713649Trigger", "Actor/Gadget/Q7713649Trigger", 70900002, 0, points._Q7713649TriggerPoint_.pos, points._Q7713649TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77136:OnSubFinish7713649(arg1)
    print("OnSubFinish7713649")
end

function Quest77136:OnSubStart7713626(arg1)
    print("OnSubStart7713626")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc22442.id, 0, 7713626, 15, true)
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc22424.id, 0, 7713626, 0, true)
    this:CreateQuestNpc(arg1, npcs.Npc22895.id, 0, false, 0)
end

function Quest77136:OnSubFinish7713626(arg1)
    print("OnSubFinish7713626")
    this:NpcDestroyWithDither(3, npcs.Npc22442.alias)
    this:NpcDestroyWithDither(3, npcs.Npc22424.alias)
    this:NpcDestroyWithDither(3, npcs.Npc22895.alias)
end

return Quest77136
