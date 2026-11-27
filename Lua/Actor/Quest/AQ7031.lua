require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7031 = class("Quest7031", QuestActorProxy)
Quest7031.defaultAlias = "Quest7031"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest7031:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest7031:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["703101"] = self.OnSubStart703101,
        ["703102"] = self.OnSubStart703102,
        ["703136"] = self.OnSubStart703136,
        ["703104"] = self.OnSubStart703104,
        ["703128"] = self.OnSubStart703128,
        ["703103"] = self.OnSubStart703103,
        ["703121"] = self.OnSubStart703121,
        ["703122"] = self.OnSubStart703122,
        ["703123"] = self.OnSubStart703123,
        ["703124"] = self.OnSubStart703124,
        ["703125"] = self.OnSubStart703125,
        ["703126"] = self.OnSubStart703126,
        ["703129"] = self.OnSubStart703129,
        ["703130"] = self.OnSubStart703130,
        ["703131"] = self.OnSubStart703131,
        ["703132"] = self.OnSubStart703132,
        ["703133"] = self.OnSubStart703133,
        ["703134"] = self.OnSubStart703134,
        ["703135"] = self.OnSubStart703135,
        ["703127"] = self.OnSubStart703127,
        ["703137"] = self.OnSubStart703137,
        ["703105"] = self.OnSubStart703105,
        ["703111"] = self.OnSubStart703111,
        ["703138"] = self.OnSubStart703138,
        ["703112"] = self.OnSubStart703112,
        ["703106"] = self.OnSubStart703106,
        ["703113"] = self.OnSubStart703113,
        ["703114"] = self.OnSubStart703114,
        ["703115"] = self.OnSubStart703115,
        ["703116"] = self.OnSubStart703116,
        ["703117"] = self.OnSubStart703117,
        ["703118"] = self.OnSubStart703118,
        ["703119"] = self.OnSubStart703119,
        ["703120"] = self.OnSubStart703120,
        ["703107"] = self.OnSubStart703107,
        ["703108"] = self.OnSubStart703108,
        ["703109"] = self.OnSubStart703109,
        ["703110"] = self.OnSubStart703110,
        ["703139"] = self.OnSubStart703139
    }
end

function Quest7031:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["703101"] = self.OnSubFinish703101,
        ["703102"] = self.OnSubFinish703102,
        ["703136"] = self.OnSubFinish703136,
        ["703104"] = self.OnSubFinish703104,
        ["703128"] = self.OnSubFinish703128,
        ["703103"] = self.OnSubFinish703103,
        ["703121"] = self.OnSubFinish703121,
        ["703122"] = self.OnSubFinish703122,
        ["703123"] = self.OnSubFinish703123,
        ["703124"] = self.OnSubFinish703124,
        ["703125"] = self.OnSubFinish703125,
        ["703126"] = self.OnSubFinish703126,
        ["703129"] = self.OnSubFinish703129,
        ["703130"] = self.OnSubFinish703130,
        ["703131"] = self.OnSubFinish703131,
        ["703132"] = self.OnSubFinish703132,
        ["703133"] = self.OnSubFinish703133,
        ["703134"] = self.OnSubFinish703134,
        ["703135"] = self.OnSubFinish703135,
        ["703127"] = self.OnSubFinish703127,
        ["703137"] = self.OnSubFinish703137,
        ["703105"] = self.OnSubFinish703105,
        ["703111"] = self.OnSubFinish703111,
        ["703138"] = self.OnSubFinish703138,
        ["703112"] = self.OnSubFinish703112,
        ["703106"] = self.OnSubFinish703106,
        ["703113"] = self.OnSubFinish703113,
        ["703114"] = self.OnSubFinish703114,
        ["703115"] = self.OnSubFinish703115,
        ["703116"] = self.OnSubFinish703116,
        ["703117"] = self.OnSubFinish703117,
        ["703118"] = self.OnSubFinish703118,
        ["703119"] = self.OnSubFinish703119,
        ["703120"] = self.OnSubFinish703120,
        ["703107"] = self.OnSubFinish703107,
        ["703108"] = self.OnSubFinish703108,
        ["703109"] = self.OnSubFinish703109,
        ["703110"] = self.OnSubFinish703110,
        ["703139"] = self.OnSubFinish703139
    }
end

function Quest7031:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest7031:Start()
    print("Start")
end

function Quest7031:OnDestroy()
    print("OnDestroy")
end

function Quest7031:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7031:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7031:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7031:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q703121Trigger", 7031)
    this:ActorDestroy("Q703122Trigger", 7031)
    this:ActorDestroy("Q703109Trigger", 7031)
    this:ActorDestroy("Q703136Trigger", 7031)
    this:ActorDestroy("Q703137Trigger", 7031)
end

function Quest7031:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 70312401 then
        actorUtils.FinishQuestWithParam({false}, {703128})
    end
end

function Quest7031:InvokeOnAbility(arg1)
    print("InvokeOnAbility")
    if arg1.valueInt == 703128 then
        this:SetQuestVarByMainId(2, 1)
        this:QuestNarratorTask(datas.NarratorWithId_703107, nil)
    end
end

function Quest7031:ActorDestroy(arg1, arg2)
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

function Quest7031:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest7031:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest7031:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest7031:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest7031:LoadResource()
    this:QuestNarratorTask(datas.NarratorWithId_703102, nil)
    actorMgr:CreateActorWithPos("Q703121Trigger", "Actor/Gadget/Q703121Trigger", 70900002, 0, points._Q703121TriggerPoint_.pos, points._Q703121TriggerPoint_.rot, true, false, 20378, nil, 0, 7031)
    actorMgr:CreateActorWithPos("Q703122Trigger", "Actor/Gadget/Q703122Trigger", 70900002, 0, points._Q703122TriggerPoint_.pos, points._Q703122TriggerPoint_.rot, true, false, 20378, nil, 0, 7031)
    this:QuestNarratorTask(datas.NarratorWithId_703106, nil)
    this:QuestNarratorTask(datas.NarratorWithId_703107, nil)
end

function Quest7031:Narrator703102()
    local questVar = this:GetQuestVar(703121, 3)
    this:SetQuestVar(703121, 3, questVar + 1)
    if questVar == 3 then
        this:QuestNarratorTask(datas.NarratorWithId_703102, nil)
    end
end

function Quest7031:Notes() end

function Quest7031:OnSubStart703101(arg1)
    print("OnSubStart703101")
end

function Quest7031:OnSubFinish703101(arg1)
    print("OnSubFinish703101")
end

function Quest7031:OnSubStart703102(arg1)
    print("OnSubStart703102")
    this:NpcCreateWithNpcTriggerAndBlackscreen(703102, 0, 15, 0.5, npcs.Npc1322.id)
end

function Quest7031:OnSubFinish703102(arg1)
    print("OnSubFinish703102")
    this:NpcDestroyImmediately(20378, npcs.Npc1322.alias)
    this:QuestNarratorTask(datas.NarratorWithId_703101, nil)
end

function Quest7031:OnSubStart703136(arg1)
    print("OnSubStart703136")
    actorMgr:CreateActorWithPos("Q703136Trigger", "Actor/Gadget/Q703136Trigger", 70900002, 0, points._Q703136TriggerPoint_.pos, points._Q703136TriggerPoint_.rot, true, false, 20378, nil, 0, 7031)
end

function Quest7031:OnSubFinish703136(arg1)
    print("OnSubFinish703136")
end

function Quest7031:OnSubStart703104(arg1)
    print("OnSubStart703104")
    this:NpcCreateWithNpcTrigger(npcs.Npc17352.id, 0, 15, 703104)
end

function Quest7031:OnSubFinish703104(arg1)
    print("OnSubFinish703104")
end

function Quest7031:OnSubStart703128(arg1)
    print("OnSubStart703128")
    this:CreateQuestNpc(arg1, npcs.Npc17763.id, 0, false, 0)
    this:CancelRangeStoryByQuest(110703100)
    actorUtils.FinishQuestWithParam({false}, {703128})
end

function Quest7031:OnSubFinish703128(arg1)
    print("OnSubFinish703128")
    this:NpcDestroyImmediately(20378, npcs.Npc17763.alias)
end

function Quest7031:OnSubStart703103(arg1)
    print("OnSubStart703103")
end

function Quest7031:OnSubFinish703103(arg1)
    print("OnSubFinish703103")
    this:Narrator703102()
end

function Quest7031:OnSubStart703121(arg1)
    print("OnSubStart703121")
    if this:GetSubQuestState(703122) == 2 then
        if this:GetQuestVar(703121, 1) == 0 then
            actorMgr:CreateActorWithPos("Q703121Trigger", "Actor/Gadget/Q703121Trigger", 70900002, 0, points._Q703121TriggerPoint_.pos, points._Q703121TriggerPoint_.rot, true, false, 20378, nil, 0, 7031)
        end
    end
end

function Quest7031:OnSubFinish703121(arg1)
    print("OnSubFinish703121")
    this:Narrator703102()
    this:ActorDestroy("Q703121Trigger", 7031)
    this:ActorDestroy("Q703122Trigger", 7031)
end

function Quest7031:OnSubStart703122(arg1)
    print("OnSubStart703122")
    if this:GetSubQuestState(703121) == 2 then
        if this:GetQuestVar(703121, 1) == 0 then
            actorMgr:CreateActorWithPos("Q703122Trigger", "Actor/Gadget/Q703122Trigger", 70900002, 0, points._Q703122TriggerPoint_.pos, points._Q703122TriggerPoint_.rot, true, false, 20378, nil, 0, 7031)
        end
    end
end

function Quest7031:OnSubFinish703122(arg1)
    print("OnSubFinish703122")
    this:Narrator703102()
    this:ActorDestroy("Q703121Trigger", 7031)
    this:ActorDestroy("Q703122Trigger", 7031)
end

function Quest7031:OnSubStart703123(arg1)
    print("OnSubStart703123")
end

function Quest7031:OnSubFinish703123(arg1)
    print("OnSubFinish703123")
    this:Narrator703102()
end

function Quest7031:OnSubStart703124(arg1)
    print("OnSubStart703124")
end

function Quest7031:OnSubFinish703124(arg1)
    print("OnSubFinish703124")
    this:Narrator703102()
end

function Quest7031:OnSubStart703125(arg1)
    print("OnSubStart703125")
end

function Quest7031:OnSubFinish703125(arg1)
    print("OnSubFinish703125")
    this:Narrator703102()
end

function Quest7031:OnSubStart703126(arg1)
    print("OnSubStart703126")
    if this:GetSubQuestState(703128) == 0 then
        this:DeployRangeStoryByQuest(110703100, 20378, {x = 300, y = 200, z = 400}, 400, 450)
    end
end

function Quest7031:OnSubFinish703126(arg1)
    print("OnSubFinish703126")
    this:CancelRangeStoryByQuest(110703100)
    this:ClearNarratorTask()
    this:QuestNarratorTask(datas.NarratorWithId_703108, nil)
end

function Quest7031:OnSubStart703129(arg1)
    print("OnSubStart703129")
end

function Quest7031:OnSubFinish703129(arg1)
    print("OnSubFinish703129")
end

function Quest7031:OnSubStart703130(arg1)
    print("OnSubStart703130")
end

function Quest7031:OnSubFinish703130(arg1)
    print("OnSubFinish703130")
end

function Quest7031:OnSubStart703131(arg1)
    print("OnSubStart703131")
end

function Quest7031:OnSubFinish703131(arg1)
    print("OnSubFinish703131")
end

function Quest7031:OnSubStart703132(arg1)
    print("OnSubStart703132")
end

function Quest7031:OnSubFinish703132(arg1)
    print("OnSubFinish703132")
end

function Quest7031:OnSubStart703133(arg1)
    print("OnSubStart703133")
end

function Quest7031:OnSubFinish703133(arg1)
    print("OnSubFinish703133")
end

function Quest7031:OnSubStart703134(arg1)
    print("OnSubStart703134")
end

function Quest7031:OnSubFinish703134(arg1)
    print("OnSubFinish703134")
end

function Quest7031:OnSubStart703135(arg1)
    print("OnSubStart703135")
end

function Quest7031:OnSubFinish703135(arg1)
    print("OnSubFinish703135")
    this:QuestNarratorTask(datas.NarratorWithId_703108, nil)
end

function Quest7031:OnSubStart703127(arg1)
    print("OnSubStart703127")
end

function Quest7031:OnSubFinish703127(arg1)
    print("OnSubFinish703127")
end

function Quest7031:OnSubStart703137(arg1)
    print("OnSubStart703137")
    actorMgr:CreateActorWithPos("Q703137Trigger", "Actor/Gadget/Q703137Trigger", 70900002, 0, points._Q703137TriggerPoint_.pos, points._Q703137TriggerPoint_.rot, true, false, 20378, nil, 0, 7031)
end

function Quest7031:OnSubFinish703137(arg1)
    print("OnSubFinish703137")
end

function Quest7031:OnSubStart703105(arg1)
    print("OnSubStart703105")
    this:NpcCreateWithNpcTrigger(npcs.Npc17352.id, 0, 15, 703105)
end

function Quest7031:OnSubFinish703105(arg1)
    print("OnSubFinish703105")
    this:NpcDestroyImmediately(20378, npcs.Npc17352.alias)
    this:TransmitPlayerById(arg1, 1, nil, nil, nil)
end

function Quest7031:OnSubStart703111(arg1)
    print("OnSubStart703111")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1339.id, 0, 703111, 20, true)
end

function Quest7031:OnSubFinish703111(arg1)
    print("OnSubFinish703111")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:TransmitPlayerByData(arg1, 1, datas.TransmitCommonBlack, function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_703103, nil)
    end, nil, nil)
end

function Quest7031:OnSubStart703138(arg1)
    print("OnSubStart703138")
end

function Quest7031:OnSubFinish703138(arg1)
    print("OnSubFinish703138")
end

function Quest7031:OnSubStart703112(arg1)
    print("OnSubStart703112")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc17523.id, 0, 703112, 20, true)
end

function Quest7031:OnSubFinish703112(arg1)
    print("OnSubFinish703112")
    this:NpcDestroyImmediately(20410, npcs.Npc17523.alias)
    this:TransmitPlayerByData(arg1, 1, datas.TransmitCommonBlack, function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_703104, nil)
    end, nil, nil)
end

function Quest7031:OnSubStart703106(arg1)
    print("OnSubStart703106")
    this:NpcCreateWithNpcTrigger(npcs.Npc10200.id, 0, 10, 703106)
    this:CreateQuestNpc(arg1, npcs.Npc1039.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1038.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1309.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1070.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc2613.id, 0, false, 0)
end

function Quest7031:OnSubFinish703106(arg1)
    print("OnSubFinish703106")
    this:NpcDestroyImmediately(3, npcs.Npc10200.alias)
    globalActor:PlayerEnterDungeon(2275, 1346, false, nil, 0)
end

function Quest7031:OnSubStart703113(arg1)
    print("OnSubStart703113")
end

function Quest7031:OnSubFinish703113(arg1)
    print("OnSubFinish703113")
end

function Quest7031:OnSubStart703114(arg1)
    print("OnSubStart703114")
end

function Quest7031:OnSubFinish703114(arg1)
    print("OnSubFinish703114")
end

function Quest7031:OnSubStart703115(arg1)
    print("OnSubStart703115")
end

function Quest7031:OnSubFinish703115(arg1)
    print("OnSubFinish703115")
end

function Quest7031:OnSubStart703116(arg1)
    print("OnSubStart703116")
end

function Quest7031:OnSubFinish703116(arg1)
    print("OnSubFinish703116")
end

function Quest7031:OnSubStart703117(arg1)
    print("OnSubStart703117")
end

function Quest7031:OnSubFinish703117(arg1)
    print("OnSubFinish703117")
end

function Quest7031:OnSubStart703118(arg1)
    print("OnSubStart703118")
end

function Quest7031:OnSubFinish703118(arg1)
    print("OnSubFinish703118")
end

function Quest7031:OnSubStart703119(arg1)
    print("OnSubStart703119")
end

function Quest7031:OnSubFinish703119(arg1)
    print("OnSubFinish703119")
end

function Quest7031:OnSubStart703120(arg1)
    print("OnSubStart703120")
end

function Quest7031:OnSubFinish703120(arg1)
    print("OnSubFinish703120")
end

function Quest7031:OnSubStart703107(arg1)
    print("OnSubStart703107")
    this:CreateQuestNpc(arg1, npcs.Npc1039.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1039.alias, 7031):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1038.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1038.alias, 7031):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1309.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1309.alias, 7031):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1070.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1070.alias, 7031):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc2613.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc2613.alias, 7031):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc2613.alias, 7031):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1092.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1092.alias, 7031):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1087.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1087.alias, 7031):DoFreeStyle(1060, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1087.alias, 7031):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1031.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1031.alias, 7031):DoFreeStyle(1180, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1031.alias, 7031):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1080.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1080.alias, 7031):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1080.alias, 7031):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1079.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1079.alias, 7031):DoFreeStyle(1050, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1079.alias, 7031):DisableInteeHeadCtrl(true)
    this:DeployRangeStoryByQuest(110703101, 20376, {x = 0, y = 0, z = 60}, 100, 120)
end

function Quest7031:OnSubFinish703107(arg1)
    print("OnSubFinish703107")
end

function Quest7031:OnSubStart703108(arg1)
    print("OnSubStart703108")
    this:GetQuestNpcActor(npcs.Npc1039.alias, 7031):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1038.alias, 7031):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1309.alias, 7031):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1070.alias, 7031):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc2613.alias, 7031):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc2613.alias, 7031):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1092.alias, 7031):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1087.alias, 7031):DoFreeStyle(1060, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1087.alias, 7031):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17738.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1031.alias, 7031):DoFreeStyle(1180, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1031.alias, 7031):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1080.alias, 7031):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1080.alias, 7031):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1079.alias, 7031):DoFreeStyle(1050, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1079.alias, 7031):DisableInteeHeadCtrl(true)
    this:DeployRangeStoryByQuest(110703101, 20376, {x = 0, y = 0, z = 60}, 100, 120)
end

function Quest7031:OnSubFinish703108(arg1)
    print("OnSubFinish703108")
    this:NpcDestroyImmediately(20376, npcs.Npc1039.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1038.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1309.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1070.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc2613.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1092.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1087.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc17738.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1031.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1080.alias)
    this:NpcDestroyImmediately(20376, npcs.Npc1079.alias)
    this:NpcDestroyImmediately(20376, npcs.Ambor.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 20376, pointId = 3, dungeonId = 1376, questId = 703108, questPointCfgId = 1}, datas.__EmbedClientConfig_31, nil, nil)
    this:CancelRangeStoryByQuest(110703101)
end

function Quest7031:OnSubStart703109(arg1)
    print("OnSubStart703109")
    actorMgr:CreateActorWithPos("Q703109Trigger", "Actor/Gadget/Q703109Trigger", 70900002, 0, points._Q703109TriggerPoint_.pos, points._Q703109TriggerPoint_.rot, true, false, 20410, nil, 0, 7031)
end

function Quest7031:OnSubFinish703109(arg1)
    print("OnSubFinish703109")
end

function Quest7031:OnSubStart703110(arg1)
    print("OnSubStart703110")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1339.id, 0, 703110, 30, true)
end

function Quest7031:OnSubFinish703110(arg1)
    print("OnSubFinish703110")
    this:NpcDestroyImmediately(20410, npcs.Npc1339.alias)
    this:PlayerEnterDungeonByData({entrySceneId = 20410, pointId = 1, dungeonId = 1346, questId = 703110, questPointCfgId = 1}, datas.__EmbedClientConfig_33, function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId_703105, nil)
    end, nil)
end

function Quest7031:OnSubStart703139(arg1)
    print("OnSubStart703139")
    actorUtils.FinishQuestWithParam({false}, {703139})
end

function Quest7031:OnSubFinish703139(arg1)
    print("OnSubFinish703139")
end

return Quest7031
