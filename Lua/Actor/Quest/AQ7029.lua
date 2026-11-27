require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7029 = class("Quest7029", QuestActorProxy)
Quest7029.defaultAlias = "Quest7029"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7029:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7029:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["702913"] = self.OnSubStart702913,
        ["702901"] = self.OnSubStart702901,
        ["702915"] = self.OnSubStart702915,
        ["702902"] = self.OnSubStart702902,
        ["702903"] = self.OnSubStart702903,
        ["702904"] = self.OnSubStart702904,
        ["702905"] = self.OnSubStart702905,
        ["702906"] = self.OnSubStart702906,
        ["702916"] = self.OnSubStart702916,
        ["702907"] = self.OnSubStart702907,
        ["702908"] = self.OnSubStart702908,
        ["702909"] = self.OnSubStart702909,
        ["702917"] = self.OnSubStart702917,
        ["702920"] = self.OnSubStart702920,
        ["702918"] = self.OnSubStart702918,
        ["702919"] = self.OnSubStart702919,
        ["702921"] = self.OnSubStart702921,
        ["702910"] = self.OnSubStart702910,
        ["702911"] = self.OnSubStart702911,
        ["702912"] = self.OnSubStart702912,
        ["702914"] = self.OnSubStart702914
    }
end

function Quest7029:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["702913"] = self.OnSubFinish702913,
        ["702901"] = self.OnSubFinish702901,
        ["702915"] = self.OnSubFinish702915,
        ["702902"] = self.OnSubFinish702902,
        ["702903"] = self.OnSubFinish702903,
        ["702904"] = self.OnSubFinish702904,
        ["702905"] = self.OnSubFinish702905,
        ["702906"] = self.OnSubFinish702906,
        ["702916"] = self.OnSubFinish702916,
        ["702907"] = self.OnSubFinish702907,
        ["702908"] = self.OnSubFinish702908,
        ["702909"] = self.OnSubFinish702909,
        ["702917"] = self.OnSubFinish702917,
        ["702920"] = self.OnSubFinish702920,
        ["702918"] = self.OnSubFinish702918,
        ["702919"] = self.OnSubFinish702919,
        ["702921"] = self.OnSubFinish702921,
        ["702910"] = self.OnSubFinish702910,
        ["702911"] = self.OnSubFinish702911,
        ["702912"] = self.OnSubFinish702912,
        ["702914"] = self.OnSubFinish702914
    }
end

function Quest7029:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["702905"] = self.OnSubFailed702905,
        ["702906"] = self.OnSubFailed702906,
        ["702909"] = self.OnSubFailed702909,
        ["702917"] = self.OnSubFailed702917,
        ["702920"] = self.OnSubFailed702920,
        ["702918"] = self.OnSubFailed702918,
        ["702919"] = self.OnSubFailed702919,
        ["702921"] = self.OnSubFailed702921,
        ["702910"] = self.OnSubFailed702910
    }
end

function Quest7029:Start()
    print("Start")
end

function Quest7029:OnDestroy()
    print("OnDestroy")
end

function Quest7029:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7029:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7029:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7029:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q702902_TriggerInRoom", 7029)
    this:ActorDestroy("Q702903_TriggerOutRoom", 7029)
    this:ActorDestroy("Q702903_TriggerIn", 7029)
    this:ActorDestroy("Q702904_TriggerIn01", 7029)
    this:ActorDestroy("Q702904_TriggerIn02", 7029)
    this:ActorDestroy("Q702904_TriggerInTalk", 7029)
    this:ActorDestroy("Q702904_TriggerInTeleport", 7029)
    this:ActorDestroy("Q702904_TriggerInTeleport", 7029)
    this:ActorDestroy("Q702907_TriggerInRoom", 7029)
    this:ActorDestroy("Q702908_TriggerOutRoom", 7029)
    this:ActorDestroy("Q702911_TriggerInTalk", 7029)
    this:ActorDestroy("Q702911_TriggerInAgain", 7029)
    this:ActorDestroy("Q702912_TriggerOutRoom", 7029)
    this:ActorDestroy("Q702905_TriggerIn", 7029)
    this:ActorDestroy("Q702904_TriggerInTeleport", 7029)
    this:ActorDestroy("Q702910_TriggerIn02", 7029)
    this:ActorDestroy("Q702911_TriggerInAgain", 7029)
    this:ActorDestroy("Q702910_TriggerIn", 7029)
    this:ActorDestroy("Q702919_TriggerInReturn", 7029)
    this:ActorDestroy("Q702920_TriggerInReturn", 7029)
    this:ActorDestroy("Q702916_TriggerIn", 7029)
    this:ActorDestroy("Q702918_TriggerInReturn", 7029)
end

function Quest7029:InvokeOnAbility(arg1)
    print("InvokeOnAbility")
    if arg1.valueInt == 702904 then
        this:ActorDestroy("Q702904_TriggerInTeleport", 7029)
    end
end

function Quest7029:ActorDestroy(arg1, arg2)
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

function Quest7029:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7029:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7029:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7029:OnSubStart702913(arg1)
    print("OnSubStart702913")
end

function Quest7029:OnSubFinish702913(arg1)
    print("OnSubFinish702913")
end

function Quest7029:OnSubStart702901(arg1)
    print("OnSubStart702901")
    this:NpcCreateWithNpcTrigger(npcs.Gaia.id, 0, 40, 702901)
    this:CreateQuestNpc(arg1, npcs.Npc17508.id, 0, false, 0)
end

function Quest7029:OnSubFinish702901(arg1)
    print("OnSubFinish702901")
    this:NpcDestroyImmediately(20374, npcs.Gaia.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17508.alias)
end

function Quest7029:OnSubStart702915(arg1)
    print("OnSubStart702915")
end

function Quest7029:OnSubFinish702915(arg1)
    print("OnSubFinish702915")
end

function Quest7029:OnSubStart702902(arg1)
    print("OnSubStart702902")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17201.id, 0, 702902, 50, true)
    actorMgr:CreateActorWithPos("Q702902_TriggerInRoom", "Actor/Gadget/Q702902_TriggerInRoom", 70900002, 0, points._Q702902_TriggerInRoomPoint_.pos, points._Q702902_TriggerInRoomPoint_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702902(arg1)
    print("OnSubFinish702902")
    this:NpcDestroyImmediately(20391, npcs.Npc17201.alias)
    this:ActorDestroy("Q702902_TriggerInRoom", 7029)
end

function Quest7029:OnSubStart702903(arg1)
    print("OnSubStart702903")
    this:CreateQuestNpc(arg1, npcs.Npc17334.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17510.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17511.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q702903_TriggerOutRoom", "Actor/Gadget/Q702903_TriggerOutRoom", 70900002, 0, points._Q702903_TriggerOutRoomPoint_.pos, points._Q702903_TriggerOutRoomPoint_.rot, true, false, 20391, nil, 0, 7029)
    actorMgr:CreateActorWithPos("Q702903_TriggerIn", "Actor/Gadget/Q702903_TriggerIn", 70900002, 0, points._Q702903_TriggerInPoint_.pos, points._Q702903_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702903(arg1)
    print("OnSubFinish702903")
    this:ActorDestroy("Q702903_TriggerOutRoom", 7029)
    this:ActorDestroy("Q702903_TriggerIn", 7029)
end

function Quest7029:OnSubStart702904(arg1)
    print("OnSubStart702904")
    this:CreateQuestNpc(arg1, npcs.Npc17334.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17510.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17511.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q702904_TriggerIn01", "Actor/Gadget/Q702904_TriggerIn01", 70900002, 0, points._Q702904_TriggerIn01Point_.pos, points._Q702904_TriggerIn01Point_.rot, true, false, 20374, nil, 0, 7029)
    actorMgr:CreateActorWithPos("Q702904_TriggerIn02", "Actor/Gadget/Q702904_TriggerIn02", 70900002, 0, points._Q702904_TriggerIn02Point_.pos, points._Q702904_TriggerIn02Point_.rot, true, false, 20374, nil, 0, 7029)
    actorMgr:CreateActorWithPos("Q702904_TriggerInTalk", "Actor/Gadget/Q702904_TriggerInTalk", 70900002, 0, points._Q702904_TriggerInTalkPoint_.pos, points._Q702904_TriggerInTalkPoint_.rot, true, false, 20374, nil, 0, 7029)
    actorMgr:CreateActorWithPos("Q702904_TriggerInTeleport", "Actor/Gadget/Q702904_TriggerInTeleport", 70900002, 0, points._Q702904_TriggerInTeleportPoint_.pos, points._Q702904_TriggerInTeleportPoint_.rot, true, false, 20374, nil, 0, 7029)
    this:DeployStoryByQuest(110702904)
end

function Quest7029:OnSubFinish702904(arg1)
    print("OnSubFinish702904")
    this:NpcDestroyImmediately(20374, npcs.Npc17201.alias)
    this:ActorDestroy("Q702904_TriggerIn01", 7029)
    this:ActorDestroy("Q702904_TriggerIn02", 7029)
    this:ActorDestroy("Q702904_TriggerInTalk", 7029)
end

function Quest7029:OnSubStart702905(arg1)
    print("OnSubStart702905")
    actorMgr:CreateActorWithPos("Q702905_TriggerIn", "Actor/Gadget/Q702905_TriggerIn", 70900002, 0, points._Q702905_TriggerInPoint_.pos, points._Q702905_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7029)
    this:DeployStoryByQuest(110702904)
    actorMgr:CreateActorWithPos("Q702904_TriggerInTeleport", "Actor/Gadget/Q702904_TriggerInTeleport", 70900002, 0, points._Q702904_TriggerInTeleportPoint_.pos, points._Q702904_TriggerInTeleportPoint_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702905(arg1)
    print("OnSubFinish702905")
    this:ActorDestroy("Q702905_TriggerIn", 7029)
end

function Quest7029:OnSubFailed702905(arg1)
    print("OnSubFailed702905")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110702904)
end

function Quest7029:OnSubStart702906(arg1)
    print("OnSubStart702906")
    this:NpcCreateWithNpcTrigger(npcs.Npc17201.id, 0, 30, 702906)
    this:DeployStoryByQuest(110702904)
    actorMgr:CreateActorWithPos("Q702904_TriggerInTeleport", "Actor/Gadget/Q702904_TriggerInTeleport", 70900002, 0, points._Q702904_TriggerInTeleportPoint_.pos, points._Q702904_TriggerInTeleportPoint_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702906(arg1)
    print("OnSubFinish702906")
    this:NpcDestroyImmediately(20374, npcs.Npc17201.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17334.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17510.alias)
    this:NpcDestroyImmediately(20374, npcs.Npc17511.alias)
    this:CancelStoryByQuest(110702904)
    this:ActorDestroy("Q702904_TriggerInTeleport", 7029)
end

function Quest7029:OnSubFailed702906(arg1)
    print("OnSubFailed702906")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110702904)
end

function Quest7029:OnSubStart702916(arg1)
    print("OnSubStart702916")
    actorMgr:CreateActorWithPos("Q702916_TriggerIn", "Actor/Gadget/Q702916_TriggerIn", 70900002, 0, points._Q702916_TriggerInPoint_.pos, points._Q702916_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702916(arg1)
    print("OnSubFinish702916")
    this:ActorDestroy("Q702916_TriggerIn", 7029)
end

function Quest7029:OnSubStart702907(arg1)
    print("OnSubStart702907")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17201.id, 0, 702907, 50, true)
    actorMgr:CreateActorWithPos("Q702907_TriggerInRoom", "Actor/Gadget/Q702907_TriggerInRoom", 70900002, 0, points._Q702907_TriggerInRoomPoint_.pos, points._Q702907_TriggerInRoomPoint_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702907(arg1)
    print("OnSubFinish702907")
    this:NpcDestroyImmediately(20391, npcs.Npc17201.alias)
    this:ActorDestroy("Q702907_TriggerInRoom", 7029)
end

function Quest7029:OnSubStart702908(arg1)
    print("OnSubStart702908")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc17201.id, 0, 702908, 40, true)
    actorMgr:CreateActorWithPos("Q702908_TriggerOutRoom", "Actor/Gadget/Q702908_TriggerOutRoom", 70900002, 0, points._Q702908_TriggerOutRoomPoint_.pos, points._Q702908_TriggerOutRoomPoint_.rot, true, false, 20391, nil, 0, 7029)
end

function Quest7029:OnSubFinish702908(arg1)
    print("OnSubFinish702908")
    this:NpcDestroyImmediately(20374, npcs.Npc17201.alias)
    this:ActorDestroy("Q702908_TriggerOutRoom", 7029)
end

function Quest7029:OnSubStart702909(arg1)
    print("OnSubStart702909")
    this:DeployStoryByQuest(110702918)
end

function Quest7029:OnSubFinish702909(arg1)
    print("OnSubFinish702909")
    this:QuestNarratorTask(datas.NarratorWithId_Q702909, nil)
end

function Quest7029:OnSubFailed702909(arg1)
    print("OnSubFailed702909")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110702918)
end

function Quest7029:OnSubStart702917(arg1)
    print("OnSubStart702917")
    this:DeployStoryByQuest(110702918)
end

function Quest7029:OnSubFinish702917(arg1)
    print("OnSubFinish702917")
end

function Quest7029:OnSubFailed702917(arg1)
    print("OnSubFailed702917")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110702918)
end

function Quest7029:OnSubStart702920(arg1)
    print("OnSubStart702920")
    actorMgr:CreateActorWithPos("Q702920_TriggerInReturn", "Actor/Gadget/Q702920_TriggerInReturn", 70900002, 0, points._Q702920_TriggerInReturnPoint_.pos, points._Q702920_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702920(arg1)
    print("OnSubFinish702920")
    this:ActorDestroy("Q702920_TriggerInReturn", 7029)
end

function Quest7029:OnSubFailed702920(arg1)
    print("OnSubFailed702920")
    this:ActorDestroy("Q702920_TriggerInReturn", 7029)
end

function Quest7029:OnSubStart702918(arg1)
    print("OnSubStart702918")
    this:DeployStoryByQuest(110702918)
    actorMgr:CreateActorWithPos("Q702918_TriggerInReturn", "Actor/Gadget/Q702918_TriggerInReturn", 70900002, 0, points._Q702918_TriggerInReturnPoint_.pos, points._Q702918_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702918(arg1)
    print("OnSubFinish702918")
    this:ActorDestroy("Q702918_TriggerInReturn", 7029)
end

function Quest7029:OnSubFailed702918(arg1)
    print("OnSubFailed702918")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110702918)
    this:ActorDestroy("Q702918_TriggerInReturn", 7029)
end

function Quest7029:OnSubStart702919(arg1)
    print("OnSubStart702919")
    actorMgr:CreateActorWithPos("Q702910_TriggerIn", "Actor/Gadget/Q702910_TriggerIn", 70900002, 0, points._Q702910_TriggerInPoint_.pos, points._Q702910_TriggerInPoint_.rot, true, false, 20374, nil, 0, 7029)
    this:DeployStoryByQuest(110702918)
end

function Quest7029:OnSubFinish702919(arg1)
    print("OnSubFinish702919")
    this:CancelStoryByQuest(110702918)
end

function Quest7029:OnSubFailed702919(arg1)
    print("OnSubFailed702919")
    this:RecycleAllRes()
    this:CancelStoryByQuest(110702918)
end

function Quest7029:OnSubStart702921(arg1)
    print("OnSubStart702921")
    actorMgr:CreateActorWithPos("Q702919_TriggerInReturn", "Actor/Gadget/Q702919_TriggerInReturn", 70900002, 0, points._Q702919_TriggerInReturnPoint_.pos, points._Q702919_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702921(arg1)
    print("OnSubFinish702921")
    this:ActorDestroy("Q702919_TriggerInReturn", 7029)
end

function Quest7029:OnSubFailed702921(arg1)
    print("OnSubFailed702921")
    this:ActorDestroy("Q702919_TriggerInReturn", 7029)
end

function Quest7029:OnSubStart702910(arg1)
    print("OnSubStart702910")
    actorMgr:CreateActorWithPos("Q702911_TriggerInAgain", "Actor/Gadget/Q702911_TriggerInAgain", 70900002, 0, points._Q702911_TriggerInAgainPoint_.pos, points._Q702911_TriggerInAgainPoint_.rot, true, false, 20374, nil, 0, 7029)
    actorMgr:CreateActorWithPos("Q702910_TriggerIn02", "Actor/Gadget/Q702910_TriggerIn02", 70900002, 0, points._Q702910_TriggerIn02Point_.pos, points._Q702910_TriggerIn02Point_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702910(arg1)
    print("OnSubFinish702910")
    this:ActorDestroy("Q702910_TriggerIn02", 7029)
end

function Quest7029:OnSubFailed702910(arg1)
    print("OnSubFailed702910")
    this:RecycleAllRes()
end

function Quest7029:OnSubStart702911(arg1)
    print("OnSubStart702911")
    actorMgr:CreateActorWithPos("Q702911_TriggerInTalk", "Actor/Gadget/Q702911_TriggerInTalk", 70900002, 0, points._Q702911_TriggerInTalkPoint_.pos, points._Q702911_TriggerInTalkPoint_.rot, true, false, 20389, nil, 0, 7029)
    actorMgr:CreateActorWithPos("Q702911_TriggerInAgain", "Actor/Gadget/Q702911_TriggerInAgain", 70900002, 0, points._Q702911_TriggerInAgainPoint_.pos, points._Q702911_TriggerInAgainPoint_.rot, true, false, 20374, nil, 0, 7029)
end

function Quest7029:OnSubFinish702911(arg1)
    print("OnSubFinish702911")
    this:NpcDestroyImmediately(20389, npcs.Npc17352.alias)
    this:ActorDestroy("Q702911_TriggerInTalk", 7029)
    this:ActorDestroy("Q702911_TriggerInAgain", 7029)
end

function Quest7029:OnSubStart702912(arg1)
    print("OnSubStart702912")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0.5, npcs.Npc1310.id, 0, 702912, 20, true)
    actorMgr:CreateActorWithPos("Q702912_TriggerOutRoom", "Actor/Gadget/Q702912_TriggerOutRoom", 70900002, 0, points._Q702912_TriggerOutRoomPoint_.pos, points._Q702912_TriggerOutRoomPoint_.rot, true, false, 20389, nil, 0, 7029)
end

function Quest7029:OnSubFinish702912(arg1)
    print("OnSubFinish702912")
    this:NpcDestroyImmediately(20374, npcs.Npc1310.alias)
    this:ActorDestroy("Q702912_TriggerOutRoom", 7029)
end

function Quest7029:OnSubStart702914(arg1)
    print("OnSubStart702914")
    actorUtils.FinishQuestWithParam({false}, {702914})
end

function Quest7029:OnSubFinish702914(arg1)
    print("OnSubFinish702914")
end

return Quest7029
