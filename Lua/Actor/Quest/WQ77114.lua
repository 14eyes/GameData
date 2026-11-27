require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77114 = class("Quest77114", QuestActorProxy)
Quest77114.defaultAlias = "Quest77114"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77114:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77114:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7711401"] = self.OnSubStart7711401,
        ["7711402"] = self.OnSubStart7711402,
        ["7711427"] = self.OnSubStart7711427,
        ["7711403"] = self.OnSubStart7711403,
        ["7711404"] = self.OnSubStart7711404,
        ["7711405"] = self.OnSubStart7711405,
        ["7711406"] = self.OnSubStart7711406,
        ["7711407"] = self.OnSubStart7711407,
        ["7711408"] = self.OnSubStart7711408,
        ["7711426"] = self.OnSubStart7711426,
        ["7711409"] = self.OnSubStart7711409,
        ["7711410"] = self.OnSubStart7711410,
        ["7711411"] = self.OnSubStart7711411,
        ["7711412"] = self.OnSubStart7711412,
        ["7711413"] = self.OnSubStart7711413,
        ["7711414"] = self.OnSubStart7711414,
        ["7711415"] = self.OnSubStart7711415,
        ["7711416"] = self.OnSubStart7711416,
        ["7711428"] = self.OnSubStart7711428,
        ["7711417"] = self.OnSubStart7711417,
        ["7711418"] = self.OnSubStart7711418,
        ["7711419"] = self.OnSubStart7711419,
        ["7711420"] = self.OnSubStart7711420,
        ["7711424"] = self.OnSubStart7711424,
        ["7711429"] = self.OnSubStart7711429,
        ["7711421"] = self.OnSubStart7711421,
        ["7711422"] = self.OnSubStart7711422,
        ["7711430"] = self.OnSubStart7711430,
        ["7711431"] = self.OnSubStart7711431,
        ["7711423"] = self.OnSubStart7711423,
        ["7711425"] = self.OnSubStart7711425
    }
end

function Quest77114:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7711401"] = self.OnSubFinish7711401,
        ["7711402"] = self.OnSubFinish7711402,
        ["7711427"] = self.OnSubFinish7711427,
        ["7711403"] = self.OnSubFinish7711403,
        ["7711404"] = self.OnSubFinish7711404,
        ["7711405"] = self.OnSubFinish7711405,
        ["7711406"] = self.OnSubFinish7711406,
        ["7711407"] = self.OnSubFinish7711407,
        ["7711408"] = self.OnSubFinish7711408,
        ["7711426"] = self.OnSubFinish7711426,
        ["7711409"] = self.OnSubFinish7711409,
        ["7711410"] = self.OnSubFinish7711410,
        ["7711411"] = self.OnSubFinish7711411,
        ["7711412"] = self.OnSubFinish7711412,
        ["7711413"] = self.OnSubFinish7711413,
        ["7711414"] = self.OnSubFinish7711414,
        ["7711415"] = self.OnSubFinish7711415,
        ["7711416"] = self.OnSubFinish7711416,
        ["7711428"] = self.OnSubFinish7711428,
        ["7711417"] = self.OnSubFinish7711417,
        ["7711418"] = self.OnSubFinish7711418,
        ["7711419"] = self.OnSubFinish7711419,
        ["7711420"] = self.OnSubFinish7711420,
        ["7711424"] = self.OnSubFinish7711424,
        ["7711429"] = self.OnSubFinish7711429,
        ["7711421"] = self.OnSubFinish7711421,
        ["7711422"] = self.OnSubFinish7711422,
        ["7711430"] = self.OnSubFinish7711430,
        ["7711431"] = self.OnSubFinish7711431,
        ["7711423"] = self.OnSubFinish7711423,
        ["7711425"] = self.OnSubFinish7711425
    }
end

function Quest77114:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7711409"] = self.OnSubFailed7711409,
        ["7711415"] = self.OnSubFailed7711415,
        ["7711420"] = self.OnSubFailed7711420,
        ["7711424"] = self.OnSubFailed7711424,
        ["7711429"] = self.OnSubFailed7711429,
        ["7711423"] = self.OnSubFailed7711423
    }
end

function Quest77114:Start()
    print("Start")
end

function Quest77114:OnDestroy()
    print("OnDestroy")
end

function Quest77114:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77114:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77114:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77114:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7711401Trigger", nil)
    this:ActorDestroy("Q7711402Trigger", 77114)
    this:ActorDestroy("Q7711405Trigger", nil)
    this:ActorDestroy("Q7711408Trigger", nil)
    this:ActorDestroy("Q7711410Trigger", nil)
    this:ActorDestroy("Q7711412Trigger", nil)
    this:ActorDestroy("Q7711414Trigger", nil)
    this:ActorDestroy("Q7711416Trigger", nil)
    this:ActorDestroy("Q7711417Trigger", nil)
    this:ActorDestroy("Q7711419Trigger", nil)
    this:ActorDestroy("Q7711421Trigger", nil)
    this:ActorDestroy("Q7711409Trigger2", 77114)
    this:ActorDestroy("Q7711403Trigger", 77114)
    this:ActorDestroy("Q7711406Trigger", 77114)
    this:ActorDestroy("Q7711409Trigger1", 77114)
    this:ActorDestroy("Q7711409Trigger3", 77114)
    this:ActorDestroy("Q7711409Trigger4", 77114)
    this:ActorDestroy("Q7711415Trigger", 77114)
    this:ActorDestroy("Q7711431Trigger", 77114)
end

function Quest77114:ActorDestroy(arg1, arg2)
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

function Quest77114:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77114:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77114:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77114:NpcDestroyWithBlackscreen(arg1, arg2)
    globalActor:ShowBlackScreen(0.5, 1, 0.5, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end, nil, nil, "", false, true)
end

function Quest77114:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77114:OnSubStart7711401(arg1)
    print("OnSubStart7711401")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Paimon.id, 0, 7711401, 40, true)
    actorMgr:CreateActorWithPos("Q7711401Trigger", "Actor/Gadget/Q7711401Trigger", 70900002, 0, points._Q7711401TriggerPoint_.pos, points._Q7711401TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77114:OnSubFinish7711401(arg1)
    print("OnSubFinish7711401")
    this:GetQuestNpcActor(npcs.Paimon.alias, 77114):DestroyWithDisappear(false, nil)
    this:SetNavigationByMainId(77114, true)
end

function Quest77114:OnSubStart7711402(arg1)
    print("OnSubStart7711402")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7711402, 0, 40, 0, npcs.Npc22449.id)
    actorMgr:CreateActorWithPos("Q7711402Trigger", "Actor/Gadget/Q7711402Trigger", 70900002, 0, points._Q7711402TriggerPoint_.pos, points._Q7711402TriggerPoint_.rot, true, false, 3, nil, 0, 77114)
end

function Quest77114:OnSubFinish7711402(arg1)
    print("OnSubFinish7711402")
    this:ActorDestroy("Q7711402Trigger", 77114)
end

function Quest77114:OnSubStart7711427(arg1)
    print("OnSubStart7711427")
    this:CreateQuestNpc(arg1, npcs.Npc22449.id, 0, false, 0)
end

function Quest77114:OnSubFinish7711427(arg1)
    print("OnSubFinish7711427")
    this:NpcDestroyImmediately(3, npcs.Npc22449.alias)
end

function Quest77114:OnSubStart7711403(arg1)
    print("OnSubStart7711403")
    actorMgr:CreateActorWithPos("Q7711403Trigger", "Actor/Gadget/Q7711403Trigger", 70900002, 0, points._Q7711403TriggerPoint_.pos, points._Q7711403TriggerPoint_.rot, true, false, 3, nil, 0, 77114)
end

function Quest77114:OnSubFinish7711403(arg1)
    print("OnSubFinish7711403")
end

function Quest77114:OnSubStart7711404(arg1)
    print("OnSubStart7711404")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7711404, 0, 10, 0, npcs.Paimon.id)
end

function Quest77114:OnSubFinish7711404(arg1)
    print("OnSubFinish7711404")
    this:GetQuestNpcActor(npcs.Paimon.alias, 77114):DestroyWithDisappear(false, nil)
end

function Quest77114:OnSubStart7711405(arg1)
    print("OnSubStart7711405")
    actorMgr:CreateActorWithPos("Q7711405Trigger", "Actor/Gadget/Q7711405Trigger", 70900002, 0, points._Q7711405TriggerPoint_.pos, points._Q7711405TriggerPoint_.rot, true, false, 3, nil, 0, 0)
    globalActor:DisablePaimonInProfilePage({3})
end

function Quest77114:OnSubFinish7711405(arg1)
    print("OnSubFinish7711405")
    this:QuestNarratorTask(datas.NarratorWithId7711405FindMirror2, nil)
    globalActor:ResumePaimonInProfilePage({3})
end

function Quest77114:OnSubStart7711406(arg1)
    print("OnSubStart7711406")
    actorMgr:CreateActorWithPos("Q7711406Trigger", "Actor/Gadget/Q7711406Trigger", 70900002, 0, points._Q7711406TriggerPoint_.pos, points._Q7711406TriggerPoint_.rot, true, false, 3, nil, 0, 77114)
end

function Quest77114:OnSubFinish7711406(arg1)
    print("OnSubFinish7711406")
    this:QuestNarratorTask(datas.NarratorWithId7711406NoResponse1, nil)
end

function Quest77114:OnSubStart7711407(arg1)
    print("OnSubStart7711407")
    this:CreateQuestNpc(arg1, npcs.Npc22449.id, 0, false, 0)
end

function Quest77114:OnSubFinish7711407(arg1)
    print("OnSubFinish7711407")
    this:NpcDestroyImmediately(3, npcs.Npc22449.alias)
end

function Quest77114:OnSubStart7711408(arg1)
    print("OnSubStart7711408")
    actorMgr:CreateActorWithPos("Q7711408Trigger", "Actor/Gadget/Q7711408Trigger", 70900002, 0, points._Q7711408TriggerPoint_.pos, points._Q7711408TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77114:OnSubFinish7711408(arg1)
    print("OnSubFinish7711408")
    this:LevelLoadFinishSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId7711408EnterMirror1, nil)
        this:EnterSceneLookCameraByParam(datas.SceneLookCameraParamsInL)
        this:CallDelayByQuest("", 4, function(arg1)
            this:EnterSceneLookCameraByParam(datas.SceneLookCameraParamsInR)
        end)
    end)
end

function Quest77114:OnSubStart7711426(arg1)
    print("OnSubStart7711426")
    this:NpcCreateWithNpcTrigger(npcs.Npc22450.id, 0, 10, 7711426)
    actorMgr:CreateActorWithPos("Q7711409Trigger2", "Actor/Gadget/Q7711409Trigger2", 70900002, 0, points._Q7711409Trigger2Point_.pos, points._Q7711409Trigger2Point_.rot, true, false, 3, nil, 0, 77114)
end

function Quest77114:OnSubFinish7711426(arg1)
    print("OnSubFinish7711426")
    this:NpcDestroyImmediately(3, npcs.Npc22450.alias)
    this:ActionSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId7711409Hide, nil)
    end)
end

function Quest77114:OnSubStart7711409(arg1)
    print("OnSubStart7711409")
    actorMgr:CreateActorWithPos("Q7711409Trigger1", "Actor/Gadget/Q7711409Trigger1", 70900002, 0, points._Q7711409Trigger1Point_.pos, points._Q7711409Trigger1Point_.rot, true, false, 3, nil, 0, 77114)
    actorMgr:CreateActorWithPos("Q7711409Trigger3", "Actor/Gadget/Q7711409Trigger3", 70900002, 0, points._Q7711409Trigger3Point_.pos, points._Q7711409Trigger3Point_.rot, true, false, 3, nil, 0, 77114)
    actorMgr:CreateActorWithPos("Q7711409Trigger4", "Actor/Gadget/Q7711409Trigger4", 70900002, 0, points._Q7711409Trigger4Point_.pos, points._Q7711409Trigger4Point_.rot, true, false, 3, nil, 0, 77114)
end

function Quest77114:OnSubFinish7711409(arg1)
    print("OnSubFinish7711409")
    this:QuestNarratorTask(datas.NarratorWithId7711409Finish, nil)
end

function Quest77114:OnSubFailed7711409(arg1)
    print("OnSubFailed7711409")
    this:RecycleAllRes()
end

function Quest77114:OnSubStart7711410(arg1)
    print("OnSubStart7711410")
    actorMgr:CreateActorWithPos("Q7711410Trigger", "Actor/Gadget/Q7711410Trigger", 70900002, 0, points._Q7711410TriggerPoint_.pos, points._Q7711410TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77114:OnSubFinish7711410(arg1)
    print("OnSubFinish7711410")
end

function Quest77114:OnSubStart7711411(arg1)
    print("OnSubStart7711411")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Paimon.id, 0, 7711411, 20, true)
end

function Quest77114:OnSubFinish7711411(arg1)
    print("OnSubFinish7711411")
    this:GetQuestNpcActor(npcs.Paimon.alias, 77114):DestroyWithDisappear(false, nil)
end

function Quest77114:OnSubStart7711412(arg1)
    print("OnSubStart7711412")
    actorMgr:CreateActorWithPos("Q7711412Trigger", "Actor/Gadget/Q7711412Trigger", 70900002, 0, points._Q7711412TriggerPoint_.pos, points._Q7711412TriggerPoint_.rot, true, false, 3, nil, 0, 0)
    globalActor:DisablePaimonInProfilePage({3})
end

function Quest77114:OnSubFinish7711412(arg1)
    print("OnSubFinish7711412")
    this:QuestNarratorTask(datas.NarratorWithId7711412LightBlocked, nil)
    globalActor:ResumePaimonInProfilePage({3})
end

function Quest77114:OnSubStart7711413(arg1)
    print("OnSubStart7711413")
end

function Quest77114:OnSubFinish7711413(arg1)
    print("OnSubFinish7711413")
    this:QuestNarratorTask(datas.NarratorWithId7711413NoResponse2, nil)
end

function Quest77114:OnSubStart7711414(arg1)
    print("OnSubStart7711414")
    actorMgr:CreateActorWithPos("Q7711414Trigger", "Actor/Gadget/Q7711414Trigger", 70900002, 0, points._Q7711414TriggerPoint_.pos, points._Q7711414TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77114:OnSubFinish7711414(arg1)
    print("OnSubFinish7711414")
    this:LevelLoadFinishSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId7711414EnterMirror2, nil)
    end)
end

function Quest77114:OnSubStart7711415(arg1)
    print("OnSubStart7711415")
    actorMgr:CreateActorWithPos("Q7711415Trigger", "Actor/Gadget/Q7711415Trigger", 70900002, 0, points._Q7711415TriggerPoint_.pos, points._Q7711415TriggerPoint_.rot, true, false, 3, nil, 0, 77114)
end

function Quest77114:OnSubFinish7711415(arg1)
    print("OnSubFinish7711415")
    this:QuestNarratorTask(datas.NarratorWithId7711415Finish, nil)
end

function Quest77114:OnSubFailed7711415(arg1)
    print("OnSubFailed7711415")
    this:RecycleAllRes()
end

function Quest77114:OnSubStart7711416(arg1)
    print("OnSubStart7711416")
    actorMgr:CreateActorWithPos("Q7711416Trigger", "Actor/Gadget/Q7711416Trigger", 70900002, 0, points._Q7711416TriggerPoint_.pos, points._Q7711416TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77114:OnSubFinish7711416(arg1)
    print("OnSubFinish7711416")
end

function Quest77114:OnSubStart7711428(arg1)
    print("OnSubStart7711428")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Paimon.id, 0, 7711428, 20, true)
end

function Quest77114:OnSubFinish7711428(arg1)
    print("OnSubFinish7711428")
    this:GetQuestNpcActor(npcs.Paimon.alias, 77114):DestroyWithDisappear(false, nil)
end

function Quest77114:OnSubStart7711417(arg1)
    print("OnSubStart7711417")
    actorMgr:CreateActorWithPos("Q7711417Trigger", "Actor/Gadget/Q7711417Trigger", 70900002, 0, points._Q7711417TriggerPoint_.pos, points._Q7711417TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77114:OnSubFinish7711417(arg1)
    print("OnSubFinish7711417")
end

function Quest77114:OnSubStart7711418(arg1)
    print("OnSubStart7711418")
    this:CreateQuestNpc(arg1, npcs.Npc22449.id, 0, false, 0)
end

function Quest77114:OnSubFinish7711418(arg1)
    print("OnSubFinish7711418")
    this:NpcDestroyImmediately(3, npcs.Npc22449.alias)
end

function Quest77114:OnSubStart7711419(arg1)
    print("OnSubStart7711419")
    actorMgr:CreateActorWithPos("Q7711419Trigger", "Actor/Gadget/Q7711419Trigger", 70900002, 0, points._Q7711419TriggerPoint_.pos, points._Q7711419TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77114:OnSubFinish7711419(arg1)
    print("OnSubFinish7711419")
    this:LevelLoadFinishSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId7711419EnterMirror3, nil)
        this:SetNavigationByMainId(77114, true)
    end)
end

function Quest77114:OnSubStart7711420(arg1)
    print("OnSubStart7711420")
end

function Quest77114:OnSubFinish7711420(arg1)
    print("OnSubFinish7711420")
end

function Quest77114:OnSubFailed7711420(arg1)
    print("OnSubFailed7711420")
    this:RecycleAllRes()
end

function Quest77114:OnSubStart7711424(arg1)
    print("OnSubStart7711424")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7711424, 0, 20, 0, npcs.Npc22449.id)
end

function Quest77114:OnSubFinish7711424(arg1)
    print("OnSubFinish7711424")
    this:NpcDestroyImmediately(3, npcs.Npc22449.alias)
    this:ActionSafeCall(function(arg1)
        this:QuestNarratorTask(datas.NarratorWithId7711424RunPaimonRun, nil)
    end)
end

function Quest77114:OnSubFailed7711424(arg1)
    print("OnSubFailed7711424")
    this:RecycleAllRes()
end

function Quest77114:OnSubStart7711429(arg1)
    print("OnSubStart7711429")
end

function Quest77114:OnSubFinish7711429(arg1)
    print("OnSubFinish7711429")
    this:QuestNarratorTask(datas.NarratorWithId7711429Finish, nil)
end

function Quest77114:OnSubFailed7711429(arg1)
    print("OnSubFailed7711429")
    this:RecycleAllRes()
end

function Quest77114:OnSubStart7711421(arg1)
    print("OnSubStart7711421")
    actorMgr:CreateActorWithPos("Q7711421Trigger", "Actor/Gadget/Q7711421Trigger", 70900002, 0, points._Q7711421TriggerPoint_.pos, points._Q7711421TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77114:OnSubFinish7711421(arg1)
    print("OnSubFinish7711421")
end

function Quest77114:OnSubStart7711422(arg1)
    print("OnSubStart7711422")
    this:PlayCutsceneIndex(7711401, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7711422})
    end, nil, nil, false)
end

function Quest77114:OnSubFinish7711422(arg1)
    print("OnSubFinish7711422")
end

function Quest77114:OnSubStart7711430(arg1)
    print("OnSubStart7711430")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7711430, 0, 100, 0, npcs.Npc22425.id)
end

function Quest77114:OnSubFinish7711430(arg1)
    print("OnSubFinish7711430")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22425.alias)
    this:ActionSafeCall(function(arg1)
        this:EnterSceneLookCamera({x = 9597.462, y = -738.307, z = 2429.77}, 0, 1, true, true)
    end)
end

function Quest77114:OnSubStart7711431(arg1)
    print("OnSubStart7711431")
    actorMgr:CreateActorWithPos("Q7711431Trigger", "Actor/Gadget/Q7711431Trigger", 70900002, 0, points._Q7711431TriggerPoint_.pos, points._Q7711431TriggerPoint_.rot, true, false, 3, nil, 0, 77114)
end

function Quest77114:OnSubFinish7711431(arg1)
    print("OnSubFinish7711431")
end

function Quest77114:OnSubStart7711423(arg1)
    print("OnSubStart7711423")
    globalActor:DisablePaimonInProfilePage({3})
end

function Quest77114:OnSubFinish7711423(arg1)
    print("OnSubFinish7711423")
    globalActor:ResumePaimonInProfilePage({3})
end

function Quest77114:OnSubFailed7711423(arg1)
    print("OnSubFailed7711423")
    this:RecycleAllRes()
end

function Quest77114:OnSubStart7711425(arg1)
    print("OnSubStart7711425")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7711425, 0, 50, 0, npcs.Npc22425.id)
end

function Quest77114:OnSubFinish7711425(arg1)
    print("OnSubFinish7711425")
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22425.alias)
end

return Quest77114
