require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77118 = class("Quest77118", QuestActorProxy)
Quest77118.defaultAlias = "Quest77118"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77118:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77118:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7711801"] = self.OnSubStart7711801,
        ["7711802"] = self.OnSubStart7711802,
        ["7711803"] = self.OnSubStart7711803,
        ["7711804"] = self.OnSubStart7711804,
        ["7711805"] = self.OnSubStart7711805,
        ["7711806"] = self.OnSubStart7711806,
        ["7711807"] = self.OnSubStart7711807,
        ["7711808"] = self.OnSubStart7711808,
        ["7711809"] = self.OnSubStart7711809,
        ["7711811"] = self.OnSubStart7711811,
        ["7711820"] = self.OnSubStart7711820,
        ["7711813"] = self.OnSubStart7711813,
        ["7711812"] = self.OnSubStart7711812,
        ["7711810"] = self.OnSubStart7711810,
        ["7711814"] = self.OnSubStart7711814,
        ["7711815"] = self.OnSubStart7711815,
        ["7711816"] = self.OnSubStart7711816,
        ["7711817"] = self.OnSubStart7711817,
        ["7711818"] = self.OnSubStart7711818,
        ["7711819"] = self.OnSubStart7711819
    }
end

function Quest77118:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7711801"] = self.OnSubFinish7711801,
        ["7711802"] = self.OnSubFinish7711802,
        ["7711803"] = self.OnSubFinish7711803,
        ["7711804"] = self.OnSubFinish7711804,
        ["7711805"] = self.OnSubFinish7711805,
        ["7711806"] = self.OnSubFinish7711806,
        ["7711807"] = self.OnSubFinish7711807,
        ["7711808"] = self.OnSubFinish7711808,
        ["7711809"] = self.OnSubFinish7711809,
        ["7711811"] = self.OnSubFinish7711811,
        ["7711820"] = self.OnSubFinish7711820,
        ["7711813"] = self.OnSubFinish7711813,
        ["7711812"] = self.OnSubFinish7711812,
        ["7711810"] = self.OnSubFinish7711810,
        ["7711814"] = self.OnSubFinish7711814,
        ["7711815"] = self.OnSubFinish7711815,
        ["7711816"] = self.OnSubFinish7711816,
        ["7711817"] = self.OnSubFinish7711817,
        ["7711818"] = self.OnSubFinish7711818,
        ["7711819"] = self.OnSubFinish7711819
    }
end

function Quest77118:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7711803"] = self.OnSubFailed7711803,
        ["7711805"] = self.OnSubFailed7711805,
        ["7711807"] = self.OnSubFailed7711807,
        ["7711808"] = self.OnSubFailed7711808,
        ["7711809"] = self.OnSubFailed7711809,
        ["7711811"] = self.OnSubFailed7711811,
        ["7711810"] = self.OnSubFailed7711810,
        ["7711815"] = self.OnSubFailed7711815,
        ["7711817"] = self.OnSubFailed7711817,
        ["7711818"] = self.OnSubFailed7711818
    }
end

function Quest77118:Start()
    print("Start")
end

function Quest77118:OnDestroy()
    print("OnDestroy")
end

function Quest77118:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77118:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77118:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77118:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7711801Trigger", nil)
    this:ActorDestroy("Q7711802Trigger", 77118)
    this:ActorDestroy("Q7711803Trigger", nil)
    this:ActorDestroy("Q7711803_TaskFinish", 77118)
    this:ActorDestroy("Q7711803_Fail", 77118)
    this:ActorDestroy("Q7711803_TaskFinish", 77118)
    this:ActorDestroy("Q7711808Trigger", 77118)
    this:ActorDestroy("Q7711815Trigger", nil)
    this:ActorDestroy("Q7711818Trigger", 77118)
    this:ActorDestroy("Q7711805_1_Trigger", 77118)
    this:ActorDestroy("Q7711805EnterTrigger", 77118)
    this:ActorDestroy("Q7711807_Fail", 77118)
    this:ActorDestroy("Q7711809_Hint_Trigger", 77118)
    this:ActorDestroy("Q7711810Trigger", 77118)
    this:ActorDestroy("Q7711811Trigger", 77118)
    this:ActorDestroy("Q7711817_Fail", 77118)
    this:ActorDestroy("Q7711819Trigger", 77118)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList_1, false, true)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList, false, true)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList_2, false, true)
end

function Quest77118:ActorDestroy(arg1, arg2)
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

function Quest77118:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77118:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77118:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77118:DailyNpcSafeHideSelf(arg1, arg2, arg3)
    this:ActionSafeCall(function(arg1_2)
        this:NotifyTo(arg1, arg3, arg2)
    end)
end

function Quest77118:OnSubStart7711801(arg1)
    print("OnSubStart7711801")
    this:CreateQuestNpc(arg1, npcs.Npc22427.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22880.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22881.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7711801Trigger", "Actor/Gadget/Q7711801Trigger", 70900002, 0, points._Q7711801TriggerPoint_.pos, points._Q7711801TriggerPoint_.rot, true, false, 3, nil, 0, 77118)
end

function Quest77118:OnSubFinish7711801(arg1)
    print("OnSubFinish7711801")
    this:QuestNarratorTask(datas.Narrator_1, nil)
end

function Quest77118:OnSubStart7711802(arg1)
    print("OnSubStart7711802")
    this:CreateQuestNpc(arg1, npcs.Npc22427.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22880.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22881.id, 0, false, 0)
end

function Quest77118:OnSubFinish7711802(arg1)
    print("OnSubFinish7711802")
    this:NpcDestroyImmediately(3, npcs.Npc22880.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22881.alias)
end

function Quest77118:OnSubStart7711803(arg1)
    print("OnSubStart7711803")
    this:CreateQuestNpc(arg1, npcs.Npc22427.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3600.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3601.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3602.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3603.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3609.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3611.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3617.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList_1, true, true)
    actorMgr:CreateActorWithPos("Q7711803Trigger", "Actor/Gadget/Q7711803Trigger", 70900002, 0, points._Q7711803TriggerPoint_.pos, points._Q7711803TriggerPoint_.rot, true, false, 3, nil, 0, 77118)
    this:CallDelay(1, function(arg1)
        local questNpcActor = this:GetQuestNpcActor(npcs.Npc22427.alias, 77118)
        this:NpcBeFollowTaskByRoutePointsWithDiffLen(questNpcActor, datas.RoutePointsData7711803, 7, 4, -1, function(arg1)
            actorMgr:CreateActorWithPos("Q7711803_TaskFinish", "Actor/Gadget/Q7711803_TaskFinish", 70900002, 0, points._Q7711803_TaskFinishPoint_.pos, points._Q7711803_TaskFinishPoint_.rot, true, false, 3, nil, 0, 77118)
        end, nil, nil, nil, nil, nil, true)
    end)

    actorMgr:CreateActorWithPos("Q7711803_Fail", "Actor/Gadget/Q7711803_Fail", 70900002, 0, points._Q7711803_FailPoint_.pos, points._Q7711803_FailPoint_.rot, true, false, 3, nil, 0, 77118)
end

function Quest77118:OnSubFinish7711803(arg1)
    print("OnSubFinish7711803")
    this:ActorDestroy("Q7711803Trigger", 77118)
    this:ActorDestroy("Q7711803_Fail", 77118)
    this:ActorDestroy("Q7711803_TaskFinish", 77118)
    this:GetQuestNpcActor(npcs.Npc22427.alias, 0):ClearFollowTask()
end

function Quest77118:OnSubFailed7711803(arg1)
    print("OnSubFailed7711803")
    this:ActorDestroy("Q7711803Trigger", 77118)
    this:ActorDestroy("Q7711803_Fail", 77118)
    this:ActorDestroy("Q7711803_TaskFinish", 77118)
    this:RecycleAllRes()
end

function Quest77118:OnSubStart7711804(arg1)
    print("OnSubStart7711804")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7711804, 0, 15, 0, npcs.Npc22427.id)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList_1, true, true)
    this:DisableMainPageByQuest(false, "DisablenangangUI")
end

function Quest77118:OnSubFinish7711804(arg1)
    print("OnSubFinish7711804")
    this:NpcDestroyImmediately(3, npcs.Npc3600.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3601.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3602.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3603.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3609.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3611.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3617.alias)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList_1, false, true)
    this:QuestNarratorTask(datas.Narrator_3, nil)
    this:SetNavigationByMainId(77118, true)
end

function Quest77118:OnSubStart7711805(arg1)
    print("OnSubStart7711805")
    this:CreateQuestNpc(arg1, npcs.Npc22494.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22427.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22882.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22883.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22884.id, 0, false, 0)
    this:DeployStoryByQuest(147711800)
    this:DisableMainPageByQuest(true, "DisablenangangUI")
    actorMgr:CreateActorWithPos("Q7711805EnterTrigger", "Actor/Gadget/Q7711805EnterTrigger", 70900002, 0, points._Q7711805EnterTriggerPoint_.pos, points._Q7711805EnterTriggerPoint_.rot, true, false, 3, nil, 0, 77118)
end

function Quest77118:OnSubFinish7711805(arg1)
    print("OnSubFinish7711805")
    this:ActorDestroy("Q7711805_1_Trigger", 77118)
    this:ActorDestroy("Q7711805_2_Trigger", 77118)
    this:CancelStoryByQuest(147711800)
    this:ActorDestroy("Q7711805EnterTrigger", 77118)
    this:DisableMainPageByQuest(false, "DisablenangangUI")
end

function Quest77118:OnSubFailed7711805(arg1)
    print("OnSubFailed7711805")
    this:RecycleAllRes()
    this:ActorDestroy("Q7711805_1_Trigger", 77118)
    this:ActorDestroy("Q7711805_2_Trigger", 77118)
    this:CancelStoryByQuest(147711800)
    this:ActorDestroy("Q7711805EnterTrigger", 77118)
    this:DisableMainPageByQuest(false, "DisablenangangUI")
end

function Quest77118:OnSubStart7711806(arg1)
    print("OnSubStart7711806")
    this:CreateQuestNpc(arg1, npcs.Npc22427.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc22494.id, 0, 20, 7711806)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22882.id, 0, false, 0)
end

function Quest77118:OnSubFinish7711806(arg1)
    print("OnSubFinish7711806")
    this:NpcDestroyImmediately(3, npcs.Npc22427.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22494.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22681.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22882.alias)
    this:QuestNarratorTask(datas.Narrator_4, nil)
end

function Quest77118:OnSubStart7711807(arg1)
    print("OnSubStart7711807")
    actorMgr:CreateActorWithPos("Q7711807_Fail", "Actor/Gadget/Q7711807_Fail", 70900002, 0, points._Q7711807_FailPoint_.pos, points._Q7711807_FailPoint_.rot, true, false, 3, nil, 0, 77118)
end

function Quest77118:OnSubFinish7711807(arg1)
    print("OnSubFinish7711807")
    this:ActorDestroy("Q7711807_Fail", 77118)
end

function Quest77118:OnSubFailed7711807(arg1)
    print("OnSubFailed7711807")
    this:RecycleAllRes()
    this:ActorDestroy("Q7711807_Fail", 77118)
end

function Quest77118:OnSubStart7711808(arg1)
    print("OnSubStart7711808")
    this:CreateQuestNpc(arg1, npcs.Npc22427.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7711808Trigger", "Actor/Gadget/Q7711808Trigger", 70900002, 0, points._Q7711808TriggerPoint_.pos, points._Q7711808TriggerPoint_.rot, true, false, 3, nil, 0, 77118)
end

function Quest77118:OnSubFinish7711808(arg1)
    print("OnSubFinish7711808")
    this:NpcDestroyImmediately(3, npcs.Npc22427.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22681.alias)
    this:ActorDestroy("Q7711808Trigger", 77118)
end

function Quest77118:OnSubFailed7711808(arg1)
    print("OnSubFailed7711808")
    this:ActorDestroy("Q7711808Trigger", 77118)
end

function Quest77118:OnSubStart7711809(arg1)
    print("OnSubStart7711809")
    actorMgr:CreateActorWithPos("Q7711809_Hint_Trigger", "Actor/Gadget/Q7711809_Hint_Trigger", 70900002, 0, points._Q7711809_Hint_TriggerPoint_.pos, points._Q7711809_Hint_TriggerPoint_.rot, true, false, 3, nil, 0, 77118)
end

function Quest77118:OnSubFinish7711809(arg1)
    print("OnSubFinish7711809")
    this:ActorDestroy("Q7711809_Hint_Trigger", 77118)
end

function Quest77118:OnSubFailed7711809(arg1)
    print("OnSubFailed7711809")
    this:ActorDestroy("Q7711809_Hint_Trigger", 77118)
end

function Quest77118:OnSubStart7711811(arg1)
    print("OnSubStart7711811")
    actorMgr:CreateActorWithPos("Q7711811Trigger", "Actor/Gadget/Q7711811Trigger", 70900002, 0, points._Q7711811TriggerPoint_.pos, points._Q7711811TriggerPoint_.rot, true, false, 3, nil, 0, 77118)
end

function Quest77118:OnSubFinish7711811(arg1)
    print("OnSubFinish7711811")
    this:ActorDestroy("Q7711811Trigger", 77118)
end

function Quest77118:OnSubFailed7711811(arg1)
    print("OnSubFailed7711811")
    this:ActorDestroy("Q7711811Trigger", 77118)
end

function Quest77118:OnSubStart7711820(arg1)
    print("OnSubStart7711820")
end

function Quest77118:OnSubFinish7711820(arg1)
    print("OnSubFinish7711820")
    this:QuestNarratorTask(datas.RecycleOneDevice, nil)
end

function Quest77118:OnSubStart7711813(arg1)
    print("OnSubStart7711813")
end

function Quest77118:OnSubFinish7711813(arg1)
    print("OnSubFinish7711813")
    this:QuestNarratorTask(datas.RecycleTwoDevices, nil)
end

function Quest77118:OnSubStart7711812(arg1)
    print("OnSubStart7711812")
    this:NpcCreateWithNpcTrigger(npcs.Npc22427.id, 0, 5, 7711812)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList_2, true, true)
end

function Quest77118:OnSubFinish7711812(arg1)
    print("OnSubFinish7711812")
end

function Quest77118:OnSubStart7711810(arg1)
    print("OnSubStart7711810")
    this:CreateQuestNpc(arg1, npcs.Npc22427.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    this:DeployStoryByQuest(147711802)
    actorMgr:CreateActorWithPos("Q7711810Trigger", "Actor/Gadget/Q7711810Trigger", 70900002, 0, points._Q7711810TriggerPoint_.pos, points._Q7711810TriggerPoint_.rot, true, false, 3, nil, 0, 77118)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList_2, true, true)
end

function Quest77118:OnSubFinish7711810(arg1)
    print("OnSubFinish7711810")
    this:CancelStoryByQuest(147711802)
    this:ActorDestroy("Q7711810Trigger", 77118)
end

function Quest77118:OnSubFailed7711810(arg1)
    print("OnSubFailed7711810")
    this:ActorDestroy("Q7711810Trigger", 77118)
end

function Quest77118:OnSubStart7711814(arg1)
    print("OnSubStart7711814")
    this:NpcCreateWithNpcTrigger(npcs.Npc22427.id, 0, 5, 7711814)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList_2, true, true)
end

function Quest77118:OnSubFinish7711814(arg1)
    print("OnSubFinish7711814")
    this:NpcDestroyImmediately(3, npcs.Npc22427.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22681.alias)
    this:QuestNarratorTask(datas.Narrator_8, nil)
end

function Quest77118:OnSubStart7711815(arg1)
    print("OnSubStart7711815")
    this:CreateQuestNpc(arg1, npcs.Npc22494.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22882.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22883.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22884.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7711815Trigger", "Actor/Gadget/Q7711815Trigger", 70900002, 0, points._Q7711815TriggerPoint_.pos, points._Q7711815TriggerPoint_.rot, true, false, 3, nil, 0, 77118)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList, true, true)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList_2, true, true)
end

function Quest77118:OnSubFinish7711815(arg1)
    print("OnSubFinish7711815")
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList_2, false, true)
    this:ActorDestroy("Q7711815Trigger", 77118)
end

function Quest77118:OnSubFailed7711815(arg1)
    print("OnSubFailed7711815")
    this:ActorDestroy("Q7711815Trigger", 77118)
end

function Quest77118:OnSubStart7711816(arg1)
    print("OnSubStart7711816")
    this:NpcCreateWithNpcTrigger(npcs.Npc22427.id, 0, 4, 7711816)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList, true, true)
end

function Quest77118:OnSubFinish7711816(arg1)
    print("OnSubFinish7711816")
    this:NpcDestroyImmediately(3, npcs.Npc22427.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22494.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22681.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22882.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22883.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22884.alias)
    this:QuestNarratorTask(datas.Narrator_9, nil)
end

function Quest77118:OnSubStart7711817(arg1)
    print("OnSubStart7711817")
    actorMgr:CreateActorWithPos("Q7711817_Fail", "Actor/Gadget/Q7711817_Fail", 70900002, 0, points._Q7711817_FailPoint_.pos, points._Q7711817_FailPoint_.rot, true, false, 3, nil, 0, 77118)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList, true, true)
end

function Quest77118:OnSubFinish7711817(arg1)
    print("OnSubFinish7711817")
    this:ActorDestroy("Q7711817_Fail", 77118)
end

function Quest77118:OnSubFailed7711817(arg1)
    print("OnSubFailed7711817")
    this:RecycleAllRes()
    this:ActorDestroy("Q7711817_Fail", 77118)
end

function Quest77118:OnSubStart7711818(arg1)
    print("OnSubStart7711818")
    this:CreateQuestNpc(arg1, npcs.Npc22427.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22494.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7711818Trigger", "Actor/Gadget/Q7711818Trigger", 70900002, 0, points._Q7711818TriggerPoint_.pos, points._Q7711818TriggerPoint_.rot, true, false, 3, nil, 0, 77118)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList, true, true)
end

function Quest77118:OnSubFinish7711818(arg1)
    print("OnSubFinish7711818")
    this:NpcDestroyImmediately(3, npcs.Npc22427.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22681.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22494.alias)
    this:BanCrowdNpc(3719, 3, datas.InstanceIDList, false, true)
    this:ActorDestroy("Q7711818Trigger", 77118)
end

function Quest77118:OnSubFailed7711818(arg1)
    print("OnSubFailed7711818")
    this:ActorDestroy("Q7711818Trigger", 77118)
end

function Quest77118:OnSubStart7711819(arg1)
    print("OnSubStart7711819")
    this:CreateQuestNpc(arg1, npcs.Npc22427.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22681.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22494.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22882.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22883.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22884.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7711819Trigger", "Actor/Gadget/Q7711819Trigger", 70900002, 0, points._Q7711819TriggerPoint_.pos, points._Q7711819TriggerPoint_.rot, true, false, 3, nil, 0, 77118)
    this:DeployStoryByQuest(147711800)
end

function Quest77118:OnSubFinish7711819(arg1)
    print("OnSubFinish7711819")
    this:NpcDestroyImmediately(3, npcs.Npc22883.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22884.alias)
    this:CancelStoryByQuest(147711800)
    this:DisableMainPageByQuest(false, "DisablenangangUI")
end

return Quest77118
