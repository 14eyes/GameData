require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77227 = class("Quest77227", QuestActorProxy)
Quest77227.defaultAlias = "Quest77227"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77227:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77227:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7722701"] = self.OnSubStart7722701,
        ["7722702"] = self.OnSubStart7722702,
        ["7722703"] = self.OnSubStart7722703,
        ["7722704"] = self.OnSubStart7722704,
        ["7722705"] = self.OnSubStart7722705,
        ["7722708"] = self.OnSubStart7722708,
        ["7722709"] = self.OnSubStart7722709,
        ["7722710"] = self.OnSubStart7722710,
        ["7722724"] = self.OnSubStart7722724,
        ["7722725"] = self.OnSubStart7722725,
        ["7722711"] = self.OnSubStart7722711,
        ["7722712"] = self.OnSubStart7722712,
        ["7722713"] = self.OnSubStart7722713,
        ["7722714"] = self.OnSubStart7722714,
        ["7722715"] = self.OnSubStart7722715,
        ["7722706"] = self.OnSubStart7722706,
        ["7722716"] = self.OnSubStart7722716,
        ["7722707"] = self.OnSubStart7722707,
        ["7722717"] = self.OnSubStart7722717,
        ["7722718"] = self.OnSubStart7722718,
        ["7722719"] = self.OnSubStart7722719,
        ["7722720"] = self.OnSubStart7722720,
        ["7722721"] = self.OnSubStart7722721,
        ["7722723"] = self.OnSubStart7722723
    }
end

function Quest77227:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7722701"] = self.OnSubFinish7722701,
        ["7722702"] = self.OnSubFinish7722702,
        ["7722703"] = self.OnSubFinish7722703,
        ["7722704"] = self.OnSubFinish7722704,
        ["7722705"] = self.OnSubFinish7722705,
        ["7722708"] = self.OnSubFinish7722708,
        ["7722709"] = self.OnSubFinish7722709,
        ["7722710"] = self.OnSubFinish7722710,
        ["7722724"] = self.OnSubFinish7722724,
        ["7722725"] = self.OnSubFinish7722725,
        ["7722711"] = self.OnSubFinish7722711,
        ["7722712"] = self.OnSubFinish7722712,
        ["7722713"] = self.OnSubFinish7722713,
        ["7722714"] = self.OnSubFinish7722714,
        ["7722715"] = self.OnSubFinish7722715,
        ["7722706"] = self.OnSubFinish7722706,
        ["7722716"] = self.OnSubFinish7722716,
        ["7722707"] = self.OnSubFinish7722707,
        ["7722717"] = self.OnSubFinish7722717,
        ["7722718"] = self.OnSubFinish7722718,
        ["7722719"] = self.OnSubFinish7722719,
        ["7722720"] = self.OnSubFinish7722720,
        ["7722721"] = self.OnSubFinish7722721,
        ["7722723"] = self.OnSubFinish7722723
    }
end

function Quest77227:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7722716"] = self.OnSubFailed7722716,
        ["7722717"] = self.OnSubFailed7722717,
        ["7722718"] = self.OnSubFailed7722718,
        ["7722719"] = self.OnSubFailed7722719,
        ["7722720"] = self.OnSubFailed7722720
    }
end

function Quest77227:Start()
    print("Start")
end

function Quest77227:OnDestroy()
    print("OnDestroy")
end

function Quest77227:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77227:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77227:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77227:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q77227TriggerSneakBegin", 77227)
    this:ActorDestroy("Q77227TriggerEnterCave", 77227)
    this:BanCrowdNpc(3721, 9, nil, false, true)
    this:BanCrowdNpc(3721, 4, datas.InstanceIDList, false, true)
end

function Quest77227:ActorDestroy(arg1, arg2)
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

function Quest77227:NpcDestroyWithBlackscreen(arg1, arg2)
    globalActor:ShowBlackScreen(0.5, 1, 0.5, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end, nil, nil, "", false, true)
end

function Quest77227:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77227:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77227:CallDelayNpcCreateWithNpcTriggerAndBlack(arg1, arg2, arg3, arg4, arg5)
    this:CallDelayByQuest("Q" .. arg1 .. "N" .. arg5 .. "CallDelay", 2, function(arg1_2)
        this:CreateQuestNpcWithTriggerBlackEx("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, 0.5, arg4, 0.5, 2)
    end)
end

function Quest77227:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77227:OnSubStart7722701(arg1)
    print("OnSubStart7722701")
    this:CreateQuestNpc(arg1, npcs.Npc1333.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1333.alias, 77227):DoFreeStyle(1190, true, nil, true, true, false, false)
end

function Quest77227:OnSubFinish7722701(arg1)
    print("OnSubFinish7722701")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc1333.alias)
    this:SetNavigationByMainId(77227, true)
end

function Quest77227:OnSubStart7722702(arg1)
    print("OnSubStart7722702")
    this:CreateQuestNpc(arg1, npcs.Npc22768.id, 0, false, 0)
end

function Quest77227:OnSubFinish7722702(arg1)
    print("OnSubFinish7722702")
    this:NpcDestroyImmediately(3, npcs.Npc22768.alias)
end

function Quest77227:OnSubStart7722703(arg1)
    print("OnSubStart7722703")
    this:NpcCreateWithNpcTrigger(npcs.Npc3405.id, 0, 10, 7722703)
    this:NotifyTo(npcs.Npc3401.alias, 1, true)
end

function Quest77227:OnSubFinish7722703(arg1)
    print("OnSubFinish7722703")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc3405.alias)
    this:LightNotifyTo(npcs.Npc3401.alias, 0, true)
end

function Quest77227:OnSubStart7722704(arg1)
    print("OnSubStart7722704")
    this:NpcCreateWithNpcTrigger(npcs.Npc22426.id, 0, 20, 7722704)
    this:GetQuestNpcActor(npcs.Npc22426.alias, 77227):DoFreeStyle(1280, true, nil, true, true, false, false)
end

function Quest77227:OnSubFinish7722704(arg1)
    print("OnSubFinish7722704")
end

function Quest77227:OnSubStart7722705(arg1)
    print("OnSubStart7722705")
    this:NpcCreateWithNpcTrigger(npcs.Npc22426.id, 0, 20, 7722705)
    this:CreateQuestNpc(arg1, npcs.Npc22849.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22850.id, 0, false, 0)
    this:BanCrowdNpc(3721, 9, nil, true, true)
end

function Quest77227:OnSubFinish7722705(arg1)
    print("OnSubFinish7722705")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22426.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22849.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22850.alias)
    this:BanCrowdNpc(3721, 9, nil, false, true)
end

function Quest77227:OnSubStart7722708(arg1)
    print("OnSubStart7722708")
    this:CreateQuestNpc(arg1, npcs.Npc22783.id, 0, false, 0)
end

function Quest77227:OnSubFinish7722708(arg1)
    print("OnSubFinish7722708")
    this:NpcDestroyImmediately(3, npcs.Npc22783.alias)
end

function Quest77227:OnSubStart7722709(arg1)
    print("OnSubStart7722709")
    this:NpcCreateWithNpcTrigger(npcs.Npc1335.id, 0, 10, 7722709)
    this:CreateQuestNpc(arg1, npcs.Npc1332.id, 0, false, 0)
    this:BanCrowdNpc(3721, 4, datas.InstanceIDList, true, true)
end

function Quest77227:OnSubFinish7722709(arg1)
    print("OnSubFinish7722709")
end

function Quest77227:OnSubStart7722710(arg1)
    print("OnSubStart7722710")
end

function Quest77227:OnSubFinish7722710(arg1)
    print("OnSubFinish7722710")
end

function Quest77227:OnSubStart7722724(arg1)
    print("OnSubStart7722724")
end

function Quest77227:OnSubFinish7722724(arg1)
    print("OnSubFinish7722724")
end

function Quest77227:OnSubStart7722725(arg1)
    print("OnSubStart7722725")
end

function Quest77227:OnSubFinish7722725(arg1)
    print("OnSubFinish7722725")
end

function Quest77227:OnSubStart7722711(arg1)
    print("OnSubStart7722711")
    this:CreateQuestNpc(arg1, npcs.Npc1332.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1332.alias, 77227):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc1333.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1334.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22777.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22778.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1335.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1335.alias, 77227):DoFreeStyle(1230, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22852.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc3655.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc3655.alias, 77227):DoFreeStyle(1230, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc3656.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc3656.alias, 77227):DoFreeStyle(1061, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc1333.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1335.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1332.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1334.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc22777.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc22778.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc3656.alias, 77227):DisableInteeHeadCtrl(true)
    this:BanCrowdNpc(3721, 4, datas.InstanceIDList, true, true)
end

function Quest77227:OnSubFinish7722711(arg1)
    print("OnSubFinish7722711")
    this:NpcDestroyImmediately(3, npcs.Npc22852.alias)
    this:QuestNarratorTask(datas.NarratorWithId7722711PartyEnd, nil)
end

function Quest77227:OnSubStart7722712(arg1)
    print("OnSubStart7722712")
    this:CreateQuestNpc(arg1, npcs.Npc22779.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc3655.alias, 77227):DoFreeStyle(1230, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc3656.alias, 77227):DoFreeStyle(1061, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc1333.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1335.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1332.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1334.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc22777.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc22778.alias, 77227):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc3656.alias, 77227):DisableInteeHeadCtrl(true)
    this:BanCrowdNpc(3721, 4, datas.InstanceIDList, true, true)
end

function Quest77227:OnSubFinish7722712(arg1)
    print("OnSubFinish7722712")
    this:NpcDestroyImmediately(3, npcs.Npc22779.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1332.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1333.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1334.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1335.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22777.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22778.alias)
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22426.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3655.alias)
    this:NpcDestroyImmediately(3, npcs.Npc3656.alias)
    this:BanCrowdNpc(3721, 4, datas.InstanceIDList, false, true)
    this:GetQuestNpcActor(npcs.Npc1333.alias, 77227):DisableInteeHeadCtrl(false)
    this:GetQuestNpcActor(npcs.Npc1335.alias, 77227):DisableInteeHeadCtrl(false)
    this:GetQuestNpcActor(npcs.Npc1332.alias, 77227):DisableInteeHeadCtrl(false)
    this:GetQuestNpcActor(npcs.Npc1334.alias, 77227):SetDynamicBone(false)
    this:GetQuestNpcActor(npcs.Npc22777.alias, 77227):DisableInteeHeadCtrl(false)
    this:GetQuestNpcActor(npcs.Npc22778.alias, 77227):DisableInteeHeadCtrl(false)
    this:GetQuestNpcActor(npcs.Npc3656.alias, 77227):DisableInteeHeadCtrl(false)
end

function Quest77227:OnSubStart7722713(arg1)
    print("OnSubStart7722713")
    this:CreateQuestNpc(arg1, npcs.Npc22780.id, 0, false, 0)
end

function Quest77227:OnSubFinish7722713(arg1)
    print("OnSubFinish7722713")
    this:NpcDestroyImmediately(3, npcs.Npc22780.alias)
end

function Quest77227:OnSubStart7722714(arg1)
    print("OnSubStart7722714")
end

function Quest77227:OnSubFinish7722714(arg1)
    print("OnSubFinish7722714")
end

function Quest77227:OnSubStart7722715(arg1)
    print("OnSubStart7722715")
    this:NpcCreateWithNpcTrigger(npcs.Npc1333.id, 0, 10, 7722715)
    this:GetQuestNpcActor(npcs.Npc1333.alias, 77227):DoFreeStyle(1060, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc1334.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1334.alias, 77227):DoFreeStyle(1110, true, nil, true, true, false, false)
end

function Quest77227:OnSubFinish7722715(arg1)
    print("OnSubFinish7722715")
    this:NpcDestroyImmediately(3, npcs.Npc1333.alias)
    this:NpcDestroyImmediately(3, npcs.Npc1334.alias)
end

function Quest77227:OnSubStart7722706(arg1)
    print("OnSubStart7722706")
    actorMgr:CreateActorWithPos("Q77227TriggerSneakBegin", "Actor/Gadget/Q77227TriggerSneakBegin", 70900002, 0, points._Q77227TriggerSneakBeginPoint_.pos, points._Q77227TriggerSneakBeginPoint_.rot, true, false, 3, nil, 0, 77227)
    this:CancelStoryByQuest(147722701)
    this:ExitTailMode()
end

function Quest77227:OnSubFinish7722706(arg1)
    print("OnSubFinish7722706")
    this:ShowBlackScreenWithDialogText(0.5, 1, 0.5, function(arg1)
        globalActor:ChangeDay24Time(22, false)
    end, nil, nil, 0, false, true)

    this:SetNavigationByMainId(77227, true)
end

function Quest77227:OnSubStart7722716(arg1)
    print("OnSubStart7722716")
    this:NpcCreateWithNpcTrigger(npcs.Npc22780.id, 0, 20, 7722716)
    this:DeployStoryByQuest(147722701)
    this:EnterTailMode(30)
end

function Quest77227:OnSubFinish7722716(arg1)
    print("OnSubFinish7722716")
    this:NpcDestroyImmediately(3, npcs.Npc22780.alias)
    this:CancelStoryByQuest(147722701)
    this:ExitTailMode()
end

function Quest77227:OnSubFailed7722716(arg1)
    print("OnSubFailed7722716")
    this:RecycleAllRes()
    this:ExitTailMode()
end

function Quest77227:OnSubStart7722707(arg1)
    print("OnSubStart7722707")
    actorMgr:CreateActorWithPos("Q77227TriggerEnterCave", "Actor/Gadget/Q77227TriggerEnterCave", 70900002, 0, points._Q77227TriggerEnterCavePoint_.pos, points._Q77227TriggerEnterCavePoint_.rot, true, false, 3, nil, 0, 77227)
end

function Quest77227:OnSubFinish7722707(arg1)
    print("OnSubFinish7722707")
    this:ShowBlackScreenWithDialogText(0.5, 1, 0.5, function(arg1)
        globalActor:ChangeDay24Time(23, false)
    end, nil, nil, 0, false, true)
end

function Quest77227:OnSubStart7722717(arg1)
    print("OnSubStart7722717")
end

function Quest77227:OnSubFinish7722717(arg1)
    print("OnSubFinish7722717")
end

function Quest77227:OnSubFailed7722717(arg1)
    print("OnSubFailed7722717")
    this:RecycleAllRes()
end

function Quest77227:OnSubStart7722718(arg1)
    print("OnSubStart7722718")
end

function Quest77227:OnSubFinish7722718(arg1)
    print("OnSubFinish7722718")
    this:QuestNarratorTask(datas.NarratorWithId7722718EnterCave, nil)
end

function Quest77227:OnSubFailed7722718(arg1)
    print("OnSubFailed7722718")
    this:RecycleAllRes()
end

function Quest77227:OnSubStart7722719(arg1)
    print("OnSubStart7722719")
    this:CreateQuestNpc(arg1, npcs.Npc22783.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc22782.id, 0, 50, 7722719)
end

function Quest77227:OnSubFinish7722719(arg1)
    print("OnSubFinish7722719")
    this:NpcDestroyImmediately(3, npcs.Npc22783.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22782.alias)
end

function Quest77227:OnSubFailed7722719(arg1)
    print("OnSubFailed7722719")
    this:RecycleAllRes()
end

function Quest77227:OnSubStart7722720(arg1)
    print("OnSubStart7722720")
end

function Quest77227:OnSubFinish7722720(arg1)
    print("OnSubFinish7722720")
end

function Quest77227:OnSubFailed7722720(arg1)
    print("OnSubFailed7722720")
    this:RecycleAllRes()
end

function Quest77227:OnSubStart7722721(arg1)
    print("OnSubStart7722721")
    this:CallDelayNpcCreateWithNpcTriggerAndBlack(7722721, 0, 25, 0, npcs.Npc1333.id)
end

function Quest77227:OnSubFinish7722721(arg1)
    print("OnSubFinish7722721")
    this:TransmitPlayerByQuestId(7722721, 1, nil, nil, nil)
end

function Quest77227:OnSubStart7722723(arg1)
    print("OnSubStart7722723")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc1333.id, 0, 7722723, 25, true)
end

function Quest77227:OnSubFinish7722723(arg1)
    print("OnSubFinish7722723")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc1333.alias)
end

return Quest77227
