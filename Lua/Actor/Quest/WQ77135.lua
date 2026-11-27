require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77135 = class("Quest77135", QuestActorProxy)
Quest77135.defaultAlias = "Quest77135"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77135:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77135:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7713508"] = self.OnSubStart7713508,
        ["7713566"] = self.OnSubStart7713566,
        ["7713533"] = self.OnSubStart7713533,
        ["7713550"] = self.OnSubStart7713550,
        ["7713568"] = self.OnSubStart7713568,
        ["7713534"] = self.OnSubStart7713534,
        ["7713516"] = self.OnSubStart7713516,
        ["7713530"] = self.OnSubStart7713530,
        ["7713501"] = self.OnSubStart7713501,
        ["7713502"] = self.OnSubStart7713502,
        ["7713503"] = self.OnSubStart7713503,
        ["7713504"] = self.OnSubStart7713504,
        ["7713505"] = self.OnSubStart7713505,
        ["7713506"] = self.OnSubStart7713506,
        ["7713507"] = self.OnSubStart7713507,
        ["7713509"] = self.OnSubStart7713509,
        ["7713561"] = self.OnSubStart7713561,
        ["7713546"] = self.OnSubStart7713546,
        ["7713510"] = self.OnSubStart7713510,
        ["7713511"] = self.OnSubStart7713511,
        ["7713512"] = self.OnSubStart7713512,
        ["7713513"] = self.OnSubStart7713513,
        ["7713514"] = self.OnSubStart7713514,
        ["7713547"] = self.OnSubStart7713547,
        ["7713549"] = self.OnSubStart7713549,
        ["7713515"] = self.OnSubStart7713515,
        ["7713517"] = self.OnSubStart7713517,
        ["7713518"] = self.OnSubStart7713518,
        ["7713558"] = self.OnSubStart7713558,
        ["7713519"] = self.OnSubStart7713519,
        ["7713520"] = self.OnSubStart7713520,
        ["7713559"] = self.OnSubStart7713559,
        ["7713521"] = self.OnSubStart7713521,
        ["7713522"] = self.OnSubStart7713522,
        ["7713551"] = self.OnSubStart7713551,
        ["7713552"] = self.OnSubStart7713552,
        ["7713532"] = self.OnSubStart7713532,
        ["7713553"] = self.OnSubStart7713553,
        ["7713523"] = self.OnSubStart7713523,
        ["7713524"] = self.OnSubStart7713524,
        ["7713525"] = self.OnSubStart7713525,
        ["7713555"] = self.OnSubStart7713555,
        ["7713544"] = self.OnSubStart7713544,
        ["7713556"] = self.OnSubStart7713556,
        ["7713526"] = self.OnSubStart7713526,
        ["7713527"] = self.OnSubStart7713527,
        ["7713528"] = self.OnSubStart7713528,
        ["7713557"] = self.OnSubStart7713557,
        ["7713529"] = self.OnSubStart7713529,
        ["7713545"] = self.OnSubStart7713545,
        ["7713563"] = self.OnSubStart7713563,
        ["7713535"] = self.OnSubStart7713535,
        ["7713567"] = self.OnSubStart7713567,
        ["7713543"] = self.OnSubStart7713543,
        ["7713531"] = self.OnSubStart7713531,
        ["7713554"] = self.OnSubStart7713554,
        ["7713536"] = self.OnSubStart7713536,
        ["7713564"] = self.OnSubStart7713564,
        ["7713537"] = self.OnSubStart7713537,
        ["7713538"] = self.OnSubStart7713538,
        ["7713539"] = self.OnSubStart7713539,
        ["7713540"] = self.OnSubStart7713540,
        ["7713562"] = self.OnSubStart7713562,
        ["7713560"] = self.OnSubStart7713560,
        ["7713565"] = self.OnSubStart7713565,
        ["7713541"] = self.OnSubStart7713541,
        ["7713542"] = self.OnSubStart7713542,
        ["7713548"] = self.OnSubStart7713548
    }
end

function Quest77135:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7713508"] = self.OnSubFinish7713508,
        ["7713566"] = self.OnSubFinish7713566,
        ["7713533"] = self.OnSubFinish7713533,
        ["7713550"] = self.OnSubFinish7713550,
        ["7713568"] = self.OnSubFinish7713568,
        ["7713534"] = self.OnSubFinish7713534,
        ["7713516"] = self.OnSubFinish7713516,
        ["7713530"] = self.OnSubFinish7713530,
        ["7713501"] = self.OnSubFinish7713501,
        ["7713502"] = self.OnSubFinish7713502,
        ["7713503"] = self.OnSubFinish7713503,
        ["7713504"] = self.OnSubFinish7713504,
        ["7713505"] = self.OnSubFinish7713505,
        ["7713506"] = self.OnSubFinish7713506,
        ["7713507"] = self.OnSubFinish7713507,
        ["7713509"] = self.OnSubFinish7713509,
        ["7713561"] = self.OnSubFinish7713561,
        ["7713546"] = self.OnSubFinish7713546,
        ["7713510"] = self.OnSubFinish7713510,
        ["7713511"] = self.OnSubFinish7713511,
        ["7713512"] = self.OnSubFinish7713512,
        ["7713513"] = self.OnSubFinish7713513,
        ["7713514"] = self.OnSubFinish7713514,
        ["7713547"] = self.OnSubFinish7713547,
        ["7713549"] = self.OnSubFinish7713549,
        ["7713515"] = self.OnSubFinish7713515,
        ["7713517"] = self.OnSubFinish7713517,
        ["7713518"] = self.OnSubFinish7713518,
        ["7713558"] = self.OnSubFinish7713558,
        ["7713519"] = self.OnSubFinish7713519,
        ["7713520"] = self.OnSubFinish7713520,
        ["7713559"] = self.OnSubFinish7713559,
        ["7713521"] = self.OnSubFinish7713521,
        ["7713522"] = self.OnSubFinish7713522,
        ["7713551"] = self.OnSubFinish7713551,
        ["7713552"] = self.OnSubFinish7713552,
        ["7713532"] = self.OnSubFinish7713532,
        ["7713553"] = self.OnSubFinish7713553,
        ["7713523"] = self.OnSubFinish7713523,
        ["7713524"] = self.OnSubFinish7713524,
        ["7713525"] = self.OnSubFinish7713525,
        ["7713555"] = self.OnSubFinish7713555,
        ["7713544"] = self.OnSubFinish7713544,
        ["7713556"] = self.OnSubFinish7713556,
        ["7713526"] = self.OnSubFinish7713526,
        ["7713527"] = self.OnSubFinish7713527,
        ["7713528"] = self.OnSubFinish7713528,
        ["7713557"] = self.OnSubFinish7713557,
        ["7713529"] = self.OnSubFinish7713529,
        ["7713545"] = self.OnSubFinish7713545,
        ["7713563"] = self.OnSubFinish7713563,
        ["7713535"] = self.OnSubFinish7713535,
        ["7713567"] = self.OnSubFinish7713567,
        ["7713543"] = self.OnSubFinish7713543,
        ["7713531"] = self.OnSubFinish7713531,
        ["7713554"] = self.OnSubFinish7713554,
        ["7713536"] = self.OnSubFinish7713536,
        ["7713564"] = self.OnSubFinish7713564,
        ["7713537"] = self.OnSubFinish7713537,
        ["7713538"] = self.OnSubFinish7713538,
        ["7713539"] = self.OnSubFinish7713539,
        ["7713540"] = self.OnSubFinish7713540,
        ["7713562"] = self.OnSubFinish7713562,
        ["7713560"] = self.OnSubFinish7713560,
        ["7713565"] = self.OnSubFinish7713565,
        ["7713541"] = self.OnSubFinish7713541,
        ["7713542"] = self.OnSubFinish7713542,
        ["7713548"] = self.OnSubFinish7713548
    }
end

function Quest77135:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7713566"] = self.OnSubFailed7713566,
        ["7713506"] = self.OnSubFailed7713506,
        ["7713507"] = self.OnSubFailed7713507,
        ["7713519"] = self.OnSubFailed7713519,
        ["7713520"] = self.OnSubFailed7713520,
        ["7713521"] = self.OnSubFailed7713521,
        ["7713535"] = self.OnSubFailed7713535,
        ["7713542"] = self.OnSubFailed7713542
    }
end

function Quest77135:Start()
    print("Start")
end

function Quest77135:OnDestroy()
    print("OnDestroy")
end

function Quest77135:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77135:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77135:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77135:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7713501Trigger", nil)
    this:ActorDestroy("Q7713502Trigger", nil)
    this:ActorDestroy("Q7713503Trigger", 77135)
    this:ActorDestroy("Q7713510Trigger", nil)
    this:ActorDestroy("Q7713511Trigger", nil)
    this:ActorDestroy("Q7713514Trigger", nil)
    this:ActorDestroy("Q7713515Trigger", nil)
    this:ActorDestroy("Q7713517Trigger", nil)
    this:ActorDestroy("Q7713523Trigger", nil)
    this:ActorDestroy("Q7713525Trigger", nil)
    this:ActorDestroy("Q7713528Trigger", nil)
    this:ActorDestroy("Q7713529Trigger", nil)
    this:ActorDestroy("Q7713536Trigger", nil)
    this:ActorDestroy("Q7713537Trigger", nil)
    this:ActorDestroy("Q7713538Trigger", nil)
    this:ActorDestroy("Q7713539Trigger_FIN", 77135)
    this:ActorDestroy("Q7713540Trigger", 77135)
    this:ActorDestroy("Q7713542Trigger", nil)
    this:ActorDestroy("Q7713544Trigger", nil)
    this:ActorDestroy("Q7713546Trigger", nil)
    this:ActorDestroy("Q7713547Trigger", nil)
    this:ActorDestroy("Q7713549Trigger", nil)
    this:ActorDestroy("Q7713551Trigger", 77135)
    this:ActorDestroy("Q7713552Trigger", 77135)
    this:ActorDestroy("Q7713553Trigger", 77135)
    this:ActorDestroy("Q7713556Trigger", 77135)
    this:ActorDestroy("Q7713557Trigger", 77135)
    this:ActorDestroy("Q7713562Trigger", 77135)
    this:ActorDestroy("Q7713564Trigger", 77135)
    this:ActorDestroy("Q7713565Trigger", 77135)
    this:ActorDestroy("Q7713566Trigger", 77135)
    this:ActorDestroy("Q7713568Trigger", 77135)
    this:ActorDestroy("Q7713508Trigger", 77135)
    this:ActorDestroy("Q7713532Trigger", 77135)
    this:ActorDestroy("Q7713534Trigger", 77135)
    this:ActorDestroy("Q7713548Trigger", 77135)
    this:ActorDestroy("Q7713550Trigger", 77135)
    this:ActorDestroy("Q7713554Trigger", 77135)
    this:ActorDestroy("Q7713558Trigger", 77135)
    this:ActorDestroy("Q7713559Trigger_1", 77135)
    this:ActorDestroy("Q7713561Trigger_1", 77135)
    this:ActorDestroy("Q7713563Trigger_1", 77135)
end

function Quest77135:ActorDestroy(arg1, arg2)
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

function Quest77135:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77135:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77135:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77135:OnSubStart7713508(arg1)
    print("OnSubStart7713508")
    actorMgr:CreateActorWithPos("Q7713508Trigger", "Actor/Gadget/Q7713508Trigger", 70900002, 0, points._Q7713508TriggerPoint_.pos, points._Q7713508TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713508(arg1)
    print("OnSubFinish7713508")
end

function Quest77135:OnSubStart7713566(arg1)
    print("OnSubStart7713566")
    actorMgr:CreateActorWithPos("Q7713566Trigger", "Actor/Gadget/Q7713566Trigger", 70900002, 0, points._Q7713566TriggerPoint_.pos, points._Q7713566TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
    this:DisableMainPageWithConfigByQuest(true, "DisableJTFUI")
end

function Quest77135:OnSubFinish7713566(arg1)
    print("OnSubFinish7713566")
    this:DisableMainPageWithConfigByQuest(false, "DisableJTFUI")
end

function Quest77135:OnSubFailed7713566(arg1)
    print("OnSubFailed7713566")
    this:RecycleAllRes()
    this:DisableMainPageWithConfigByQuest(false, "DisableJTFUI")
end

function Quest77135:OnSubStart7713533(arg1)
    print("OnSubStart7713533")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7713533, 0, 10, 2, npcs.Npc22453.id)
    this:DisableMainPageWithConfigByQuest(false, "DisableJTFUI")
end

function Quest77135:OnSubFinish7713533(arg1)
    print("OnSubFinish7713533")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
end

function Quest77135:OnSubStart7713550(arg1)
    print("OnSubStart7713550")
    actorMgr:CreateActorWithPos("Q7713550Trigger", "Actor/Gadget/Q7713550Trigger", 70900002, 0, points._Q7713550TriggerPoint_.pos, points._Q7713550TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713550(arg1)
    print("OnSubFinish7713550")
end

function Quest77135:OnSubStart7713568(arg1)
    print("OnSubStart7713568")
    actorMgr:CreateActorWithPos("Q7713568Trigger", "Actor/Gadget/Q7713568Trigger", 70900002, 0, points._Q7713568TriggerPoint_.pos, points._Q7713568TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713568(arg1)
    print("OnSubFinish7713568")
end

function Quest77135:OnSubStart7713534(arg1)
    print("OnSubStart7713534")
    actorMgr:CreateActorWithPos("Q7713534Trigger", "Actor/Gadget/Q7713534Trigger", 70900002, 0, points._Q7713534TriggerPoint_.pos, points._Q7713534TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713534(arg1)
    print("OnSubFinish7713534")
end

function Quest77135:OnSubStart7713516(arg1)
    print("OnSubStart7713516")
end

function Quest77135:OnSubFinish7713516(arg1)
    print("OnSubFinish7713516")
end

function Quest77135:OnSubStart7713530(arg1)
    print("OnSubStart7713530")
end

function Quest77135:OnSubFinish7713530(arg1)
    print("OnSubFinish7713530")
end

function Quest77135:OnSubStart7713501(arg1)
    print("OnSubStart7713501")
    actorMgr:CreateActorWithPos("Q7713501Trigger", "Actor/Gadget/Q7713501Trigger", 70900002, 0, points._Q7713501TriggerPoint_.pos, points._Q7713501TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713501(arg1)
    print("OnSubFinish7713501")
end

function Quest77135:OnSubStart7713502(arg1)
    print("OnSubStart7713502")
    actorMgr:CreateActorWithPos("Q7713502Trigger", "Actor/Gadget/Q7713502Trigger", 70900002, 0, points._Q7713502TriggerPoint_.pos, points._Q7713502TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713502(arg1)
    print("OnSubFinish7713502")
end

function Quest77135:OnSubStart7713503(arg1)
    print("OnSubStart7713503")
    actorMgr:CreateActorWithPos("Q7713503Trigger", "Actor/Gadget/Q7713503Trigger", 70900002, 0, points._Q7713503TriggerPoint_.pos, points._Q7713503TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713503(arg1)
    print("OnSubFinish7713503")
end

function Quest77135:OnSubStart7713504(arg1)
    print("OnSubStart7713504")
    this:NpcCreateWithNpcTrigger(npcs.Npc22453.id, 0, 18, 7713504)
end

function Quest77135:OnSubFinish7713504(arg1)
    print("OnSubFinish7713504")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
end

function Quest77135:OnSubStart7713505(arg1)
    print("OnSubStart7713505")
end

function Quest77135:OnSubFinish7713505(arg1)
    print("OnSubFinish7713505")
end

function Quest77135:OnSubStart7713506(arg1)
    print("OnSubStart7713506")
end

function Quest77135:OnSubFinish7713506(arg1)
    print("OnSubFinish7713506")
end

function Quest77135:OnSubFailed7713506(arg1)
    print("OnSubFailed7713506")
    this:RecycleAllRes()
end

function Quest77135:OnSubStart7713507(arg1)
    print("OnSubStart7713507")
end

function Quest77135:OnSubFinish7713507(arg1)
    print("OnSubFinish7713507")
end

function Quest77135:OnSubFailed7713507(arg1)
    print("OnSubFailed7713507")
    this:RecycleAllRes()
end

function Quest77135:OnSubStart7713509(arg1)
    print("OnSubStart7713509")
end

function Quest77135:OnSubFinish7713509(arg1)
    print("OnSubFinish7713509")
end

function Quest77135:OnSubStart7713561(arg1)
    print("OnSubStart7713561")
    actorMgr:CreateActorWithPos("Q7713561Trigger_1", "Actor/Gadget/Q7713561Trigger_1", 70900002, 0, points._Q7713561Trigger_1Point_.pos, points._Q7713561Trigger_1Point_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713561(arg1)
    print("OnSubFinish7713561")
end

function Quest77135:OnSubStart7713546(arg1)
    print("OnSubStart7713546")
    actorMgr:CreateActorWithPos("Q7713546Trigger", "Actor/Gadget/Q7713546Trigger", 70900002, 0, points._Q7713546TriggerPoint_.pos, points._Q7713546TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713546(arg1)
    print("OnSubFinish7713546")
end

function Quest77135:OnSubStart7713510(arg1)
    print("OnSubStart7713510")
    actorMgr:CreateActorWithPos("Q7713510Trigger", "Actor/Gadget/Q7713510Trigger", 70900002, 0, points._Q7713510TriggerPoint_.pos, points._Q7713510TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713510(arg1)
    print("OnSubFinish7713510")
end

function Quest77135:OnSubStart7713511(arg1)
    print("OnSubStart7713511")
    actorMgr:CreateActorWithPos("Q7713511Trigger", "Actor/Gadget/Q7713511Trigger", 70900002, 0, points._Q7713511TriggerPoint_.pos, points._Q7713511TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713511(arg1)
    print("OnSubFinish7713511")
end

function Quest77135:OnSubStart7713512(arg1)
    print("OnSubStart7713512")
    this:NpcCreateWithNpcTrigger(npcs.Npc22453.id, 0, 40, 7713512)
end

function Quest77135:OnSubFinish7713512(arg1)
    print("OnSubFinish7713512")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
end

function Quest77135:OnSubStart7713513(arg1)
    print("OnSubStart7713513")
end

function Quest77135:OnSubFinish7713513(arg1)
    print("OnSubFinish7713513")
end

function Quest77135:OnSubStart7713514(arg1)
    print("OnSubStart7713514")
    actorMgr:CreateActorWithPos("Q7713514Trigger", "Actor/Gadget/Q7713514Trigger", 70900002, 0, points._Q7713514TriggerPoint_.pos, points._Q7713514TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713514(arg1)
    print("OnSubFinish7713514")
end

function Quest77135:OnSubStart7713547(arg1)
    print("OnSubStart7713547")
    actorMgr:CreateActorWithPos("Q7713547Trigger", "Actor/Gadget/Q7713547Trigger", 70900002, 0, points._Q7713547TriggerPoint_.pos, points._Q7713547TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713547(arg1)
    print("OnSubFinish7713547")
end

function Quest77135:OnSubStart7713549(arg1)
    print("OnSubStart7713549")
    actorMgr:CreateActorWithPos("Q7713549Trigger", "Actor/Gadget/Q7713549Trigger", 70900002, 0, points._Q7713549TriggerPoint_.pos, points._Q7713549TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713549(arg1)
    print("OnSubFinish7713549")
end

function Quest77135:OnSubStart7713515(arg1)
    print("OnSubStart7713515")
    actorMgr:CreateActorWithPos("Q7713515Trigger", "Actor/Gadget/Q7713515Trigger", 70900002, 0, points._Q7713515TriggerPoint_.pos, points._Q7713515TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713515(arg1)
    print("OnSubFinish7713515")
end

function Quest77135:OnSubStart7713517(arg1)
    print("OnSubStart7713517")
    actorMgr:CreateActorWithPos("Q7713517Trigger", "Actor/Gadget/Q7713517Trigger", 70900002, 0, points._Q7713517TriggerPoint_.pos, points._Q7713517TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713517(arg1)
    print("OnSubFinish7713517")
end

function Quest77135:OnSubStart7713518(arg1)
    print("OnSubStart7713518")
    this:NpcCreateWithNpcTrigger(npcs.Npc22453.id, 0, 10, 7713518)
end

function Quest77135:OnSubFinish7713518(arg1)
    print("OnSubFinish7713518")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
end

function Quest77135:OnSubStart7713558(arg1)
    print("OnSubStart7713558")
    actorMgr:CreateActorWithPos("Q7713558Trigger", "Actor/Gadget/Q7713558Trigger", 70900002, 0, points._Q7713558TriggerPoint_.pos, points._Q7713558TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713558(arg1)
    print("OnSubFinish7713558")
end

function Quest77135:OnSubStart7713519(arg1)
    print("OnSubStart7713519")
end

function Quest77135:OnSubFinish7713519(arg1)
    print("OnSubFinish7713519")
end

function Quest77135:OnSubFailed7713519(arg1)
    print("OnSubFailed7713519")
    this:RecycleAllRes()
end

function Quest77135:OnSubStart7713520(arg1)
    print("OnSubStart7713520")
end

function Quest77135:OnSubFinish7713520(arg1)
    print("OnSubFinish7713520")
end

function Quest77135:OnSubFailed7713520(arg1)
    print("OnSubFailed7713520")
    this:RecycleAllRes()
end

function Quest77135:OnSubStart7713559(arg1)
    print("OnSubStart7713559")
    actorMgr:CreateActorWithPos("Q7713559Trigger_1", "Actor/Gadget/Q7713559Trigger_1", 70900002, 0, points._Q7713559Trigger_1Point_.pos, points._Q7713559Trigger_1Point_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713559(arg1)
    print("OnSubFinish7713559")
end

function Quest77135:OnSubStart7713521(arg1)
    print("OnSubStart7713521")
end

function Quest77135:OnSubFinish7713521(arg1)
    print("OnSubFinish7713521")
end

function Quest77135:OnSubFailed7713521(arg1)
    print("OnSubFailed7713521")
    this:RecycleAllRes()
end

function Quest77135:OnSubStart7713522(arg1)
    print("OnSubStart7713522")
    this:NpcCreateWithNpcTrigger(npcs.Npc22453.id, 0, 30, 7713522)
end

function Quest77135:OnSubFinish7713522(arg1)
    print("OnSubFinish7713522")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
end

function Quest77135:OnSubStart7713551(arg1)
    print("OnSubStart7713551")
    actorMgr:CreateActorWithPos("Q7713551Trigger", "Actor/Gadget/Q7713551Trigger", 70900002, 0, points._Q7713551TriggerPoint_.pos, points._Q7713551TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713551(arg1)
    print("OnSubFinish7713551")
end

function Quest77135:OnSubStart7713552(arg1)
    print("OnSubStart7713552")
    actorMgr:CreateActorWithPos("Q7713552Trigger", "Actor/Gadget/Q7713552Trigger", 70900002, 0, points._Q7713552TriggerPoint_.pos, points._Q7713552TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713552(arg1)
    print("OnSubFinish7713552")
end

function Quest77135:OnSubStart7713532(arg1)
    print("OnSubStart7713532")
    actorMgr:CreateActorWithPos("Q7713532Trigger", "Actor/Gadget/Q7713532Trigger", 70900002, 0, points._Q7713532TriggerPoint_.pos, points._Q7713532TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713532(arg1)
    print("OnSubFinish7713532")
end

function Quest77135:OnSubStart7713553(arg1)
    print("OnSubStart7713553")
    actorMgr:CreateActorWithPos("Q7713553Trigger", "Actor/Gadget/Q7713553Trigger", 70900002, 0, points._Q7713553TriggerPoint_.pos, points._Q7713553TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713553(arg1)
    print("OnSubFinish7713553")
end

function Quest77135:OnSubStart7713523(arg1)
    print("OnSubStart7713523")
    actorMgr:CreateActorWithPos("Q7713523Trigger", "Actor/Gadget/Q7713523Trigger", 70900002, 0, points._Q7713523TriggerPoint_.pos, points._Q7713523TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713523(arg1)
    print("OnSubFinish7713523")
end

function Quest77135:OnSubStart7713524(arg1)
    print("OnSubStart7713524")
    this:NpcCreateWithNpcTrigger(npcs.Npc22453.id, 0, 15, 7713524)
end

function Quest77135:OnSubFinish7713524(arg1)
    print("OnSubFinish7713524")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
end

function Quest77135:OnSubStart7713525(arg1)
    print("OnSubStart7713525")
    actorMgr:CreateActorWithPos("Q7713525Trigger", "Actor/Gadget/Q7713525Trigger", 70900002, 0, points._Q7713525TriggerPoint_.pos, points._Q7713525TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713525(arg1)
    print("OnSubFinish7713525")
end

function Quest77135:OnSubStart7713555(arg1)
    print("OnSubStart7713555")
end

function Quest77135:OnSubFinish7713555(arg1)
    print("OnSubFinish7713555")
end

function Quest77135:OnSubStart7713544(arg1)
    print("OnSubStart7713544")
    actorMgr:CreateActorWithPos("Q7713544Trigger", "Actor/Gadget/Q7713544Trigger", 70900002, 0, points._Q7713544TriggerPoint_.pos, points._Q7713544TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713544(arg1)
    print("OnSubFinish7713544")
end

function Quest77135:OnSubStart7713556(arg1)
    print("OnSubStart7713556")
    actorMgr:CreateActorWithPos("Q7713556Trigger", "Actor/Gadget/Q7713556Trigger", 70900002, 0, points._Q7713556TriggerPoint_.pos, points._Q7713556TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713556(arg1)
    print("OnSubFinish7713556")
end

function Quest77135:OnSubStart7713526(arg1)
    print("OnSubStart7713526")
end

function Quest77135:OnSubFinish7713526(arg1)
    print("OnSubFinish7713526")
end

function Quest77135:OnSubStart7713527(arg1)
    print("OnSubStart7713527")
end

function Quest77135:OnSubFinish7713527(arg1)
    print("OnSubFinish7713527")
end

function Quest77135:OnSubStart7713528(arg1)
    print("OnSubStart7713528")
    actorMgr:CreateActorWithPos("Q7713528Trigger", "Actor/Gadget/Q7713528Trigger", 70900002, 0, points._Q7713528TriggerPoint_.pos, points._Q7713528TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713528(arg1)
    print("OnSubFinish7713528")
end

function Quest77135:OnSubStart7713557(arg1)
    print("OnSubStart7713557")
    actorMgr:CreateActorWithPos("Q7713557Trigger", "Actor/Gadget/Q7713557Trigger", 70900002, 0, points._Q7713557TriggerPoint_.pos, points._Q7713557TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713557(arg1)
    print("OnSubFinish7713557")
end

function Quest77135:OnSubStart7713529(arg1)
    print("OnSubStart7713529")
    this:CreateQuestNpc(arg1, npcs.Npc22440.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7713529Trigger", "Actor/Gadget/Q7713529Trigger", 70900002, 0, points._Q7713529TriggerPoint_.pos, points._Q7713529TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713529(arg1)
    print("OnSubFinish7713529")
end

function Quest77135:OnSubStart7713545(arg1)
    print("OnSubStart7713545")
    this:NpcCreateWithNpcTrigger(npcs.Npc22453.id, 0, 18, 7713545)
end

function Quest77135:OnSubFinish7713545(arg1)
    print("OnSubFinish7713545")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22440.alias)
end

function Quest77135:OnSubStart7713563(arg1)
    print("OnSubStart7713563")
    actorMgr:CreateActorWithPos("Q7713563Trigger_1", "Actor/Gadget/Q7713563Trigger_1", 70900002, 0, points._Q7713563Trigger_1Point_.pos, points._Q7713563Trigger_1Point_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713563(arg1)
    print("OnSubFinish7713563")
end

function Quest77135:OnSubStart7713535(arg1)
    print("OnSubStart7713535")
end

function Quest77135:OnSubFinish7713535(arg1)
    print("OnSubFinish7713535")
end

function Quest77135:OnSubFailed7713535(arg1)
    print("OnSubFailed7713535")
    this:RecycleAllRes()
end

function Quest77135:OnSubStart7713567(arg1)
    print("OnSubStart7713567")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7713567, 0, 23, 0, npcs.Npc22453.id)
end

function Quest77135:OnSubFinish7713567(arg1)
    print("OnSubFinish7713567")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
end

function Quest77135:OnSubStart7713543(arg1)
    print("OnSubStart7713543")
    this:NpcCreateWithNpcTrigger(npcs.Npc22453.id, 0, 2.5, 7713543)
end

function Quest77135:OnSubFinish7713543(arg1)
    print("OnSubFinish7713543")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
end

function Quest77135:OnSubStart7713531(arg1)
    print("OnSubStart7713531")
end

function Quest77135:OnSubFinish7713531(arg1)
    print("OnSubFinish7713531")
    this:DisableMainPageByQuest(false, "RealDisableAll")
end

function Quest77135:OnSubStart7713554(arg1)
    print("OnSubStart7713554")
    actorMgr:CreateActorWithPos("Q7713554Trigger", "Actor/Gadget/Q7713554Trigger", 70900002, 0, points._Q7713554TriggerPoint_.pos, points._Q7713554TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
    this:DisableMainPageByQuest(false, "RealDisableAll")
end

function Quest77135:OnSubFinish7713554(arg1)
    print("OnSubFinish7713554")
end

function Quest77135:OnSubStart7713536(arg1)
    print("OnSubStart7713536")
    actorMgr:CreateActorWithPos("Q7713536Trigger", "Actor/Gadget/Q7713536Trigger", 70900002, 0, points._Q7713536TriggerPoint_.pos, points._Q7713536TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713536(arg1)
    print("OnSubFinish7713536")
end

function Quest77135:OnSubStart7713564(arg1)
    print("OnSubStart7713564")
    actorMgr:CreateActorWithPos("Q7713564Trigger", "Actor/Gadget/Q7713564Trigger", 70900002, 0, points._Q7713564TriggerPoint_.pos, points._Q7713564TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713564(arg1)
    print("OnSubFinish7713564")
end

function Quest77135:OnSubStart7713537(arg1)
    print("OnSubStart7713537")
    actorMgr:CreateActorWithPos("Q7713537Trigger", "Actor/Gadget/Q7713537Trigger", 70900002, 0, points._Q7713537TriggerPoint_.pos, points._Q7713537TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713537(arg1)
    print("OnSubFinish7713537")
end

function Quest77135:OnSubStart7713538(arg1)
    print("OnSubStart7713538")
    actorMgr:CreateActorWithPos("Q7713538Trigger", "Actor/Gadget/Q7713538Trigger", 70900002, 0, points._Q7713538TriggerPoint_.pos, points._Q7713538TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713538(arg1)
    print("OnSubFinish7713538")
end

function Quest77135:OnSubStart7713539(arg1)
    print("OnSubStart7713539")
    actorMgr:CreateActorWithPos("Q7713539Trigger_FIN", "Actor/Gadget/Q7713539Trigger_FIN", 70900002, 0, points._Q7713539Trigger_FINPoint_.pos, points._Q7713539Trigger_FINPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713539(arg1)
    print("OnSubFinish7713539")
end

function Quest77135:OnSubStart7713540(arg1)
    print("OnSubStart7713540")
    actorMgr:CreateActorWithPos("Q7713540Trigger", "Actor/Gadget/Q7713540Trigger", 70900002, 0, points._Q7713540TriggerPoint_.pos, points._Q7713540TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713540(arg1)
    print("OnSubFinish7713540")
end

function Quest77135:OnSubStart7713562(arg1)
    print("OnSubStart7713562")
    actorMgr:CreateActorWithPos("Q7713562Trigger", "Actor/Gadget/Q7713562Trigger", 70900002, 0, points._Q7713562TriggerPoint_.pos, points._Q7713562TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713562(arg1)
    print("OnSubFinish7713562")
end

function Quest77135:OnSubStart7713560(arg1)
    print("OnSubStart7713560")
end

function Quest77135:OnSubFinish7713560(arg1)
    print("OnSubFinish7713560")
end

function Quest77135:OnSubStart7713565(arg1)
    print("OnSubStart7713565")
    actorMgr:CreateActorWithPos("Q7713565Trigger", "Actor/Gadget/Q7713565Trigger", 70900002, 0, points._Q7713565TriggerPoint_.pos, points._Q7713565TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713565(arg1)
    print("OnSubFinish7713565")
end

function Quest77135:OnSubStart7713541(arg1)
    print("OnSubStart7713541")
    this:NpcCreateWithNpcTrigger(npcs.Npc22453.id, 0, 10, 7713541)
end

function Quest77135:OnSubFinish7713541(arg1)
    print("OnSubFinish7713541")
    this:NpcDestroyImmediately(3, npcs.Npc22453.alias)
end

function Quest77135:OnSubStart7713542(arg1)
    print("OnSubStart7713542")
    this:CreateQuestNpc(arg1, npcs.Npc22988.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7713542Trigger", "Actor/Gadget/Q7713542Trigger", 70900002, 0, points._Q7713542TriggerPoint_.pos, points._Q7713542TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77135:OnSubFinish7713542(arg1)
    print("OnSubFinish7713542")
    this:NpcDestroyImmediately(3, npcs.Npc22988.alias)
end

function Quest77135:OnSubFailed7713542(arg1)
    print("OnSubFailed7713542")
    this:RecycleAllRes()
end

function Quest77135:OnSubStart7713548(arg1)
    print("OnSubStart7713548")
    actorMgr:CreateActorWithPos("Q7713548Trigger", "Actor/Gadget/Q7713548Trigger", 70900002, 0, points._Q7713548TriggerPoint_.pos, points._Q7713548TriggerPoint_.rot, true, false, 3, nil, 0, 77135)
end

function Quest77135:OnSubFinish7713548(arg1)
    print("OnSubFinish7713548")
end

return Quest77135
