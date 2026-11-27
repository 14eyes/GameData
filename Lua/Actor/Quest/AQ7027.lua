require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7027 = class("Quest7027", QuestActorProxy)
Quest7027.defaultAlias = "Quest7027"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7027:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7027:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["702705"] = self.OnSubStart702705,
        ["702701"] = self.OnSubStart702701,
        ["702720"] = self.OnSubStart702720,
        ["702702"] = self.OnSubStart702702,
        ["702721"] = self.OnSubStart702721,
        ["702703"] = self.OnSubStart702703,
        ["702722"] = self.OnSubStart702722,
        ["702711"] = self.OnSubStart702711,
        ["702712"] = self.OnSubStart702712,
        ["702713"] = self.OnSubStart702713,
        ["702714"] = self.OnSubStart702714,
        ["702715"] = self.OnSubStart702715,
        ["702716"] = self.OnSubStart702716,
        ["702704"] = self.OnSubStart702704,
        ["702718"] = self.OnSubStart702718,
        ["702719"] = self.OnSubStart702719,
        ["702724"] = self.OnSubStart702724,
        ["702706"] = self.OnSubStart702706,
        ["702707"] = self.OnSubStart702707,
        ["702708"] = self.OnSubStart702708,
        ["702709"] = self.OnSubStart702709,
        ["702710"] = self.OnSubStart702710,
        ["702723"] = self.OnSubStart702723,
        ["702717"] = self.OnSubStart702717
    }
end

function Quest7027:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["702705"] = self.OnSubFinish702705,
        ["702701"] = self.OnSubFinish702701,
        ["702720"] = self.OnSubFinish702720,
        ["702702"] = self.OnSubFinish702702,
        ["702721"] = self.OnSubFinish702721,
        ["702703"] = self.OnSubFinish702703,
        ["702722"] = self.OnSubFinish702722,
        ["702711"] = self.OnSubFinish702711,
        ["702712"] = self.OnSubFinish702712,
        ["702713"] = self.OnSubFinish702713,
        ["702714"] = self.OnSubFinish702714,
        ["702715"] = self.OnSubFinish702715,
        ["702716"] = self.OnSubFinish702716,
        ["702704"] = self.OnSubFinish702704,
        ["702718"] = self.OnSubFinish702718,
        ["702719"] = self.OnSubFinish702719,
        ["702724"] = self.OnSubFinish702724,
        ["702706"] = self.OnSubFinish702706,
        ["702707"] = self.OnSubFinish702707,
        ["702708"] = self.OnSubFinish702708,
        ["702709"] = self.OnSubFinish702709,
        ["702710"] = self.OnSubFinish702710,
        ["702723"] = self.OnSubFinish702723,
        ["702717"] = self.OnSubFinish702717
    }
end

function Quest7027:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["702706"] = self.OnSubFailed702706, ["702709"] = self.OnSubFailed702709}
end

function Quest7027:Start()
    print("Start")
end

function Quest7027:OnDestroy()
    print("OnDestroy")
end

function Quest7027:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7027:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7027:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7027:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q702702_TriggerInRoom", 7027)
    this:ActorDestroy("Q702703_TriggerIn", 7027)
    this:ActorDestroy("Q702704_TriggerHS", 7027)
    this:ActorDestroy("Q702704_TriggerLQ", 7027)
    this:ActorDestroy("Q702704_TriggerXM", 7027)
    this:ActorDestroy("Q702704_TriggerYM", 7027)
    this:ActorDestroy("Q702704_TriggerHY", 7027)
    this:ActorDestroy("Q702704_TriggerWL", 7027)
    this:ActorDestroy("Q702707Trigger", 7027)
    this:ActorDestroy("Q702710_TriggerIn", 7027)
    this:ActorDestroy("Q702706Trigger", 7027)
    this:ActorDestroy("Q702708_TriggerIn", 7027)
    this:ActorDestroy("Q702708Trigger2", 7027)
    this:ActorDestroy("Q702719Trigger", 7027)
    this:ActorDestroy("Q702721_TriggerOutRoom", 7027)
    this:ActorDestroy("Q702722_TriggerIn", 7027)
    this:ActorDestroy("Q702723_TriggerInRoom", 7027)
end

function Quest7027:InvokeOnAbility(arg1)
    print("InvokeOnAbility")
    if arg1.valueInt == 70270601 then
        if this:GetQuestVar(702706, 10) == 0 then
            this:ShowTutorialDialog(2968, nil)
            this:SetQuestVarByMainId(10, 1)
        end
    else
        if arg1.valueInt == 702724 then
            actorUtils.FinishQuestWithParam({true}, {702724})
        end
    end
end

function Quest7027:ActorDestroy(arg1, arg2)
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

function Quest7027:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7027:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7027:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7027:OnSubStart702705(arg1)
    print("OnSubStart702705")
end

function Quest7027:OnSubFinish702705(arg1)
    print("OnSubFinish702705")
end

function Quest7027:OnSubStart702701(arg1)
    print("OnSubStart702701")
    this:NpcCreateWithNpcTrigger(npcs.Npc1073.id, 0, 20, 702701)
    this:CreateQuestNpc(arg1, npcs.Npc1312.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1086.id, 0, false, 0)
end

function Quest7027:OnSubFinish702701(arg1)
    print("OnSubFinish702701")
    this:NpcDestroyImmediately(20374, npcs.Npc1073.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1312.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1086.alias)
end

function Quest7027:OnSubStart702720(arg1)
    print("OnSubStart702720")
end

function Quest7027:OnSubFinish702720(arg1)
    print("OnSubFinish702720")
end

function Quest7027:OnSubStart702702(arg1)
    print("OnSubStart702702")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc1089.id, 0, 702702, 30, true)
    actorMgr:CreateActorWithPos("Q702702_TriggerInRoom", "Actor/Gadget/Q702702_TriggerInRoom", 70900002, 0, points._Q702702_TriggerInRoomPoint_.pos, points._Q702702_TriggerInRoomPoint_.rot, true, false, 20374, nil, 0, 7027)
end

function Quest7027:OnSubFinish702702(arg1)
    print("OnSubFinish702702")
    this:NpcDestroyImmediately(20393, npcs.Npc1089.alias)
    this:ActorDestroy("Q702702_TriggerInRoom", 7027)
end

function Quest7027:OnSubStart702721(arg1)
    print("OnSubStart702721")
    actorMgr:CreateActorWithPos("Q702721_TriggerOutRoom", "Actor/Gadget/Q702721_TriggerOutRoom", 70900002, 0, points._Q702721_TriggerOutRoomPoint_.pos, points._Q702721_TriggerOutRoomPoint_.rot, true, false, 20393, nil, 0, 7027)
end

function Quest7027:OnSubFinish702721(arg1)
    print("OnSubFinish702721")
    this:ActorDestroy("Q702721_TriggerOutRoom", 7027)
end

function Quest7027:OnSubStart702703(arg1)
    print("OnSubStart702703")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc1096.id, 0, 702703, 50, true)
    actorMgr:CreateActorWithPos("Q702703_TriggerIn", "Actor/Gadget/Q702703_TriggerIn", 70900002, 0, points._Q702703_TriggerInPoint_.pos, points._Q702703_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7027)
end

function Quest7027:OnSubFinish702703(arg1)
    print("OnSubFinish702703")
    this:NpcDestroyImmediately(20403, npcs.Npc1096.alias)
    this:ActorDestroy("Q702703_TriggerIn", 7027)
end

function Quest7027:OnSubStart702722(arg1)
    print("OnSubStart702722")
    actorMgr:CreateActorWithPos("Q702722_TriggerIn", "Actor/Gadget/Q702722_TriggerIn", 70900002, 0, points._Q702722_TriggerInPoint_.pos, points._Q702722_TriggerInPoint_.rot, true, false, 20403, nil, 0, 7027)
end

function Quest7027:OnSubFinish702722(arg1)
    print("OnSubFinish702722")
    this:ActorDestroy("Q702722_TriggerIn", 7027)
end

function Quest7027:OnSubStart702711(arg1)
    print("OnSubStart702711")
end

function Quest7027:OnSubFinish702711(arg1)
    print("OnSubFinish702711")
end

function Quest7027:OnSubStart702712(arg1)
    print("OnSubStart702712")
end

function Quest7027:OnSubFinish702712(arg1)
    print("OnSubFinish702712")
end

function Quest7027:OnSubStart702713(arg1)
    print("OnSubStart702713")
end

function Quest7027:OnSubFinish702713(arg1)
    print("OnSubFinish702713")
end

function Quest7027:OnSubStart702714(arg1)
    print("OnSubStart702714")
end

function Quest7027:OnSubFinish702714(arg1)
    print("OnSubFinish702714")
end

function Quest7027:OnSubStart702715(arg1)
    print("OnSubStart702715")
end

function Quest7027:OnSubFinish702715(arg1)
    print("OnSubFinish702715")
end

function Quest7027:OnSubStart702716(arg1)
    print("OnSubStart702716")
end

function Quest7027:OnSubFinish702716(arg1)
    print("OnSubFinish702716")
end

function Quest7027:OnSubStart702704(arg1)
    print("OnSubStart702704")
    this:CreateQuestNpc(arg1, npcs.Npc6092.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1088.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc14221.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1073.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1092.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1096.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1098.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17550.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17551.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17552.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17553.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17554.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17555.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1091.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1094.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1307.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1312.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1086.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1087.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17343.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17768.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17769.id, 0, false, 0)
    if self:GetQuestGlobalVar(702702) == 0 then
        actorMgr:CreateActorWithPos("Q702704_TriggerHS", "Actor/Gadget/Q702704_TriggerHS", 70900002, 0, points._Q702704_TriggerHSPoint_.pos, points._Q702704_TriggerHSPoint_.rot, true, false, 20374, nil, 0, 7027)
    end

    if self:GetQuestGlobalVar(702703) == 0 then
        actorMgr:CreateActorWithPos("Q702704_TriggerLQ", "Actor/Gadget/Q702704_TriggerLQ", 70900002, 0, points._Q702704_TriggerLQPoint_.pos, points._Q702704_TriggerLQPoint_.rot, true, false, 20374, nil, 0, 7027)
    end

    if self:GetQuestGlobalVar(702704) == 0 then
        actorMgr:CreateActorWithPos("Q702704_TriggerXM", "Actor/Gadget/Q702704_TriggerXM", 70900002, 0, points._Q702704_TriggerXMPoint_.pos, points._Q702704_TriggerXMPoint_.rot, true, false, 20374, nil, 0, 7027)
    end

    if self:GetQuestGlobalVar(702705) == 0 then
        actorMgr:CreateActorWithPos("Q702704_TriggerYM", "Actor/Gadget/Q702704_TriggerYM", 70900002, 0, points._Q702704_TriggerYMPoint_.pos, points._Q702704_TriggerYMPoint_.rot, true, false, 20374, nil, 0, 7027)
    end

    if self:GetQuestGlobalVar(702706) == 0 then
        actorMgr:CreateActorWithPos("Q702704_TriggerHY", "Actor/Gadget/Q702704_TriggerHY", 70900002, 0, points._Q702704_TriggerHYPoint_.pos, points._Q702704_TriggerHYPoint_.rot, true, false, 20374, nil, 0, 7027)
    end

    if self:GetQuestGlobalVar(702707) == 0 then
        actorMgr:CreateActorWithPos("Q702704_TriggerWL", "Actor/Gadget/Q702704_TriggerWL", 70900002, 0, points._Q702704_TriggerWLPoint_.pos, points._Q702704_TriggerWLPoint_.rot, true, false, 20374, nil, 0, 7027)
    end

    this:DeployStoryByQuest(110702704)
end

function Quest7027:OnSubFinish702704(arg1)
    print("OnSubFinish702704")
    this:NpcDestroyImmediately(20374, npcs.Npc6092.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1088.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc14221.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1073.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1092.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1096.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1098.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17550.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17551.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17552.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17553.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17554.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17555.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1091.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1094.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1307.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1312.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1086.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc1087.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17343.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17768.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17769.alias)
    this:TransmitPlayerById(arg1, 1, nil, nil, nil)
    this:ActorDestroy("Q702704_TriggerHS", 7027)
    this:ActorDestroy("Q702704_TriggerXM", 7027)
    this:ActorDestroy("Q702704_TriggerLQ", 7027)
    this:ActorDestroy("Q702704_TriggerYM", 7027)
    this:ActorDestroy("Q702704_TriggerHY", 7027)
    this:ActorDestroy("Q702704_TriggerWL", 7027)
    this:CancelStoryByQuest(110702704)
end

function Quest7027:OnSubStart702718(arg1)
    print("OnSubStart702718")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc17523.id, 0, 702718, 20, true)
    this:DeployStoryByQuest(110702700)
end

function Quest7027:OnSubFinish702718(arg1)
    print("OnSubFinish702718")
    this:NpcDestroyImmediately(20374, npcs.Npc17523.alias)
    globalActor:PlayerEnterDungeon(7, 1349, false, nil, 0)
end

function Quest7027:OnSubStart702719(arg1)
    print("OnSubStart702719")
    actorMgr:CreateActorWithPos("Q702719Trigger", "Actor/Gadget/Q702719Trigger", 70900002, 0, points._Q702719TriggerPoint_.pos, points._Q702719TriggerPoint_.rot, true, false, 20374, nil, 0, 7027)
    this:DeployStoryByQuest(110702700)
end

function Quest7027:OnSubFinish702719(arg1)
    print("OnSubFinish702719")
    this:ActorDestroy("Q702719Trigger", 7027)
end

function Quest7027:OnSubStart702724(arg1)
    print("OnSubStart702724")
end

function Quest7027:OnSubFinish702724(arg1)
    print("OnSubFinish702724")
    this:PlayerEnterDungeonByData({entrySceneId = 20381, pointId = 1, dungeonId = 1345, questId = 702724, questPointCfgId = 2}, datas.__EmbedClientConfig_36, nil, nil)
end

function Quest7027:OnSubStart702706(arg1)
    print("OnSubStart702706")
    this:DeployStoryByQuest(110702700)
    actorMgr:CreateActorWithPos("Q702706Trigger", "Actor/Gadget/Q702706Trigger", 70900002, 0, points._Q702706TriggerPoint_.pos, points._Q702706TriggerPoint_.rot, true, false, 20381, nil, 0, 7027)
    this:SetNavigationByMainId(7027, true)
    this:DeployRangeStoryByQuest(110702702, 20381, {x = -2537, y = -646, z = 8458}, 60000, 70000)
end

function Quest7027:OnSubFinish702706(arg1)
    print("OnSubFinish702706")
    this:CancelStoryByQuest(110702700)
end

function Quest7027:OnSubFailed702706(arg1)
    print("OnSubFailed702706")
    this:RecycleAllRes()
end

function Quest7027:OnSubStart702707(arg1)
    print("OnSubStart702707")
    this:NpcCreateWithNpcTrigger(npcs.Npc17204.id, 0, 50, 702707)
    actorMgr:CreateActorWithPos("Q702707Trigger", "Actor/Gadget/Q702707Trigger", 70900002, 0, points._Q702707TriggerPoint_.pos, points._Q702707TriggerPoint_.rot, true, false, 20374, nil, 0, 7027)
    this:DeployRangeStoryByQuest(110702701, 20381, {x = -1967, y = 76, z = 8927}, 15, 20)
end

function Quest7027:OnSubFinish702707(arg1)
    print("OnSubFinish702707")
    this:NpcDestroyImmediately(20381, npcs.Npc17204.alias)
    this:ActorDestroy("Q702707Trigger", 7027)
    this:CancelRangeStoryByQuest(110702701)
    this:CancelRangeStoryByQuest(110702702)
end

function Quest7027:OnSubStart702708(arg1)
    print("OnSubStart702708")
    actorMgr:CreateActorWithPos("Q702708_TriggerIn", "Actor/Gadget/Q702708_TriggerIn", 70900002, 0, points._Q702708_TriggerInPoint_.pos, points._Q702708_TriggerInPoint_.rot, true, false, 20381, nil, 0, 7027)
    actorMgr:CreateActorWithPos("Q702708Trigger2", "Actor/Gadget/Q702708Trigger2", 70900002, 0, points._Q702708Trigger2Point_.pos, points._Q702708Trigger2Point_.rot, true, false, 20374, nil, 0, 7027)
end

function Quest7027:OnSubFinish702708(arg1)
    print("OnSubFinish702708")
    this:ActorDestroy("Q702708_TriggerIn", 7027)
    this:ActorDestroy("Q702708Trigger2", 7027)
end

function Quest7027:OnSubStart702709(arg1)
    print("OnSubStart702709")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc1089.id, 0, 702709, 80, true)
end

function Quest7027:OnSubFinish702709(arg1)
    print("OnSubFinish702709")
    this:NpcDestroyImmediately(20389, npcs.Npc1089.alias)
end

function Quest7027:OnSubFailed702709(arg1)
    print("OnSubFailed702709")
    this:RecycleAllRes()
end

function Quest7027:OnSubStart702710(arg1)
    print("OnSubStart702710")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17204.id, 0, 702710, 20, true)
    actorMgr:CreateActorWithPos("Q702710_TriggerIn", "Actor/Gadget/Q702710_TriggerIn", 70900002, 0, points._Q702710_TriggerInPoint_.pos, points._Q702710_TriggerInPoint_.rot, true, false, 20389, nil, 0, 7027)
end

function Quest7027:OnSubFinish702710(arg1)
    print("OnSubFinish702710")
    this:NpcDestroyImmediately(20374, npcs.Npc17204.alias)
    this:ActorDestroy("Q702710_TriggerIn", 7027)
end

function Quest7027:OnSubStart702723(arg1)
    print("OnSubStart702723")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17204.id, 0, 702723, 50, true)
    actorMgr:CreateActorWithPos("Q702723_TriggerInRoom", "Actor/Gadget/Q702723_TriggerInRoom", 70900002, 0, points._Q702723_TriggerInRoomPoint_.pos, points._Q702723_TriggerInRoomPoint_.rot, true, false, 20374, nil, 0, 7027)
end

function Quest7027:OnSubFinish702723(arg1)
    print("OnSubFinish702723")
    this:NpcDestroyImmediately(20393, npcs.Npc17204.alias)
    this:ActorDestroy("Q702723_TriggerInRoom", 7027)
end

function Quest7027:OnSubStart702717(arg1)
    print("OnSubStart702717")
    if sceneData.currSceneID == 20393 then
        this:PlayerEnterDungeonByData({entrySceneId = 20393, pointId = 1, dungeonId = 1345, questId = 702717, questPointCfgId = 2}, datas.__EmbedClientConfig_44, function(arg1)
            actorUtils.FinishQuestWithParam({false}, {702717})
        end, nil)
    else
        actorUtils.FinishQuestWithParam({false}, {702717})
    end
end

function Quest7027:OnSubFinish702717(arg1)
    print("OnSubFinish702717")
end

return Quest7027
