require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77145 = class("Quest77145", QuestActorProxy)
Quest77145.defaultAlias = "Quest77145"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77145:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77145:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7714512"] = self.OnSubStart7714512,
        ["7714501"] = self.OnSubStart7714501,
        ["7714508"] = self.OnSubStart7714508,
        ["7714517"] = self.OnSubStart7714517,
        ["7714516"] = self.OnSubStart7714516,
        ["7714522"] = self.OnSubStart7714522,
        ["7714523"] = self.OnSubStart7714523,
        ["7714524"] = self.OnSubStart7714524,
        ["7714518"] = self.OnSubStart7714518,
        ["7714525"] = self.OnSubStart7714525,
        ["7714519"] = self.OnSubStart7714519,
        ["7714506"] = self.OnSubStart7714506,
        ["7714520"] = self.OnSubStart7714520,
        ["7714502"] = self.OnSubStart7714502,
        ["7714527"] = self.OnSubStart7714527,
        ["7714503"] = self.OnSubStart7714503,
        ["7714509"] = self.OnSubStart7714509,
        ["7714526"] = self.OnSubStart7714526,
        ["7714507"] = self.OnSubStart7714507,
        ["7714504"] = self.OnSubStart7714504,
        ["7714521"] = self.OnSubStart7714521,
        ["7714505"] = self.OnSubStart7714505,
        ["7714531"] = self.OnSubStart7714531
    }
end

function Quest77145:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7714512"] = self.OnSubFinish7714512,
        ["7714501"] = self.OnSubFinish7714501,
        ["7714508"] = self.OnSubFinish7714508,
        ["7714517"] = self.OnSubFinish7714517,
        ["7714516"] = self.OnSubFinish7714516,
        ["7714522"] = self.OnSubFinish7714522,
        ["7714523"] = self.OnSubFinish7714523,
        ["7714524"] = self.OnSubFinish7714524,
        ["7714518"] = self.OnSubFinish7714518,
        ["7714525"] = self.OnSubFinish7714525,
        ["7714519"] = self.OnSubFinish7714519,
        ["7714506"] = self.OnSubFinish7714506,
        ["7714520"] = self.OnSubFinish7714520,
        ["7714502"] = self.OnSubFinish7714502,
        ["7714527"] = self.OnSubFinish7714527,
        ["7714503"] = self.OnSubFinish7714503,
        ["7714509"] = self.OnSubFinish7714509,
        ["7714526"] = self.OnSubFinish7714526,
        ["7714507"] = self.OnSubFinish7714507,
        ["7714504"] = self.OnSubFinish7714504,
        ["7714521"] = self.OnSubFinish7714521,
        ["7714505"] = self.OnSubFinish7714505,
        ["7714531"] = self.OnSubFinish7714531
    }
end

function Quest77145:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7714501"] = self.OnSubFailed7714501,
        ["7714508"] = self.OnSubFailed7714508,
        ["7714517"] = self.OnSubFailed7714517,
        ["7714516"] = self.OnSubFailed7714516,
        ["7714522"] = self.OnSubFailed7714522,
        ["7714523"] = self.OnSubFailed7714523,
        ["7714524"] = self.OnSubFailed7714524,
        ["7714518"] = self.OnSubFailed7714518,
        ["7714519"] = self.OnSubFailed7714519,
        ["7714506"] = self.OnSubFailed7714506,
        ["7714520"] = self.OnSubFailed7714520,
        ["7714502"] = self.OnSubFailed7714502,
        ["7714527"] = self.OnSubFailed7714527,
        ["7714503"] = self.OnSubFailed7714503,
        ["7714509"] = self.OnSubFailed7714509,
        ["7714526"] = self.OnSubFailed7714526,
        ["7714507"] = self.OnSubFailed7714507,
        ["7714504"] = self.OnSubFailed7714504,
        ["7714521"] = self.OnSubFailed7714521,
        ["7714505"] = self.OnSubFailed7714505,
        ["7714531"] = self.OnSubFailed7714531
    }
end

function Quest77145:Start()
    print("Start")
end

function Quest77145:OnDestroy()
    print("OnDestroy")
end

function Quest77145:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77145:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77145:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77145:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7714501Trigger_TALK", 77145)
    this:ActorDestroy("Q7714512Trigger_FIN", 77145)
    this:ActorDestroy("Q7714516Trigger_FIN", 77145)
    this:ActorDestroy("Q7714522Trigger_FIN_save2", 77145)
    this:ActorDestroy("Q7714517Trigger_FIN", 77145)
    this:ActorDestroy("Q7714518Trigger_FIN", 77145)
    this:ActorDestroy("Q7714519Trigger_FIN_save6", 77145)
    this:ActorDestroy("Q7714520Trigger_FIN", 77145)
    this:ActorDestroy("Q7714521Trigger_FIN", 77145)
    this:ActorDestroy("Q7714523Trigger_FIN_save3", 77145)
    this:ActorDestroy("Q7714526Trigger_FIN_save8", 77145)
    this:ActorDestroy("Q7714527Trigger_FIN_save7", 77145)
    this:ActorDestroy("Q7714505Trigger_FIN", 77145)
    this:ActorDestroy("Q7714502Trigger_FIN", 77145)
    this:ActorDestroy("Q7714509Trigger_FIN", 77145)
end

function Quest77145:ActorDestroy(arg1, arg2)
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

function Quest77145:NpcDestroyWithDither(arg1, arg2)
    this:GetQuestNpcActor(arg2, 0):DestroyWithDitherEx(1)
    this:CallDelay(1, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end)
end

function Quest77145:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77145:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77145:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77145:OnSubStart7714512(arg1)
    print("OnSubStart7714512")
    this:CreateQuestNpc(arg1, npcs.Npc22440.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7714512Trigger_FIN", "Actor/Gadget/Q7714512Trigger_FIN", 70900002, 0, points._Q7714512Trigger_FINPoint_.pos, points._Q7714512Trigger_FINPoint_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714512(arg1)
    print("OnSubFinish7714512")
end

function Quest77145:OnSubStart7714501(arg1)
    print("OnSubStart7714501")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7714501, 0, 100, 2, npcs.Npc22440.id)
    actorMgr:CreateActorWithPos("Q7714501Trigger_TALK", "Actor/Gadget/Q7714501Trigger_TALK", 70900002, 0, points._Q7714501Trigger_TALKPoint_.pos, points._Q7714501Trigger_TALKPoint_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714501(arg1)
    print("OnSubFinish7714501")
    this:NpcDestroyWithDither(3, npcs.Npc22440.alias)
end

function Quest77145:OnSubFailed7714501(arg1)
    print("OnSubFailed7714501")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714508(arg1)
    print("OnSubStart7714508")
end

function Quest77145:OnSubFinish7714508(arg1)
    print("OnSubFinish7714508")
end

function Quest77145:OnSubFailed7714508(arg1)
    print("OnSubFailed7714508")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714517(arg1)
    print("OnSubStart7714517")
    actorMgr:CreateActorWithPos("Q7714517Trigger_FIN", "Actor/Gadget/Q7714517Trigger_FIN", 70900002, 0, points._Q7714517Trigger_FINPoint_.pos, points._Q7714517Trigger_FINPoint_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714517(arg1)
    print("OnSubFinish7714517")
end

function Quest77145:OnSubFailed7714517(arg1)
    print("OnSubFailed7714517")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714516(arg1)
    print("OnSubStart7714516")
    this:DisableMainPageByQuest(true, "DisableBigValleyEscape")
    this:CreateQuestNpc(arg1, npcs.Npc22440.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7714516Trigger_FIN", "Actor/Gadget/Q7714516Trigger_FIN", 70900002, 0, points._Q7714516Trigger_FINPoint_.pos, points._Q7714516Trigger_FINPoint_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714516(arg1)
    print("OnSubFinish7714516")
end

function Quest77145:OnSubFailed7714516(arg1)
    print("OnSubFailed7714516")
    this:DisableMainPageByQuest(false, "DisableBigValleyEscape")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714522(arg1)
    print("OnSubStart7714522")
    actorMgr:CreateActorWithPos("Q7714522Trigger_FIN_save2", "Actor/Gadget/Q7714522Trigger_FIN_save2", 70900002, 0, points._Q7714522Trigger_FIN_save2Point_.pos, points._Q7714522Trigger_FIN_save2Point_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714522(arg1)
    print("OnSubFinish7714522")
end

function Quest77145:OnSubFailed7714522(arg1)
    print("OnSubFailed7714522")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714523(arg1)
    print("OnSubStart7714523")
    actorMgr:CreateActorWithPos("Q7714523Trigger_FIN_save3", "Actor/Gadget/Q7714523Trigger_FIN_save3", 70900002, 0, points._Q7714523Trigger_FIN_save3Point_.pos, points._Q7714523Trigger_FIN_save3Point_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714523(arg1)
    print("OnSubFinish7714523")
end

function Quest77145:OnSubFailed7714523(arg1)
    print("OnSubFailed7714523")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714524(arg1)
    print("OnSubStart7714524")
end

function Quest77145:OnSubFinish7714524(arg1)
    print("OnSubFinish7714524")
end

function Quest77145:OnSubFailed7714524(arg1)
    print("OnSubFailed7714524")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714518(arg1)
    print("OnSubStart7714518")
    this:DisableMainPageByQuest(true, "DisableBigValleyEscape")
    actorMgr:CreateActorWithPos("Q7714518Trigger_FIN", "Actor/Gadget/Q7714518Trigger_FIN", 70900002, 0, points._Q7714518Trigger_FINPoint_.pos, points._Q7714518Trigger_FINPoint_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714518(arg1)
    print("OnSubFinish7714518")
    this:DisableMainPageByQuest(false, "DisableBigValleyEscape")
    this:NpcDestroyImmediately(3, npcs.Npc22440.alias)
end

function Quest77145:OnSubFailed7714518(arg1)
    print("OnSubFailed7714518")
    this:DisableMainPageByQuest(false, "DisableBigValleyEscape")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714525(arg1)
    print("OnSubStart7714525")
end

function Quest77145:OnSubFinish7714525(arg1)
    print("OnSubFinish7714525")
end

function Quest77145:OnSubStart7714519(arg1)
    print("OnSubStart7714519")
    this:DisableMainPageByQuest(false, "DisableBigValleyEscape")
    actorMgr:CreateActorWithPos("Q7714519Trigger_FIN_save6", "Actor/Gadget/Q7714519Trigger_FIN_save6", 70900002, 0, points._Q7714519Trigger_FIN_save6Point_.pos, points._Q7714519Trigger_FIN_save6Point_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714519(arg1)
    print("OnSubFinish7714519")
end

function Quest77145:OnSubFailed7714519(arg1)
    print("OnSubFailed7714519")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714506(arg1)
    print("OnSubStart7714506")
end

function Quest77145:OnSubFinish7714506(arg1)
    print("OnSubFinish7714506")
end

function Quest77145:OnSubFailed7714506(arg1)
    print("OnSubFailed7714506")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714520(arg1)
    print("OnSubStart7714520")
    actorMgr:CreateActorWithPos("Q7714520Trigger_FIN", "Actor/Gadget/Q7714520Trigger_FIN", 70900002, 0, points._Q7714520Trigger_FINPoint_.pos, points._Q7714520Trigger_FINPoint_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714520(arg1)
    print("OnSubFinish7714520")
end

function Quest77145:OnSubFailed7714520(arg1)
    print("OnSubFailed7714520")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714502(arg1)
    print("OnSubStart7714502")
    actorMgr:CreateActorWithPos("Q7714502Trigger_FIN", "Actor/Gadget/Q7714502Trigger_FIN", 70900002, 0, points._Q7714502Trigger_FINPoint_.pos, points._Q7714502Trigger_FINPoint_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714502(arg1)
    print("OnSubFinish7714502")
end

function Quest77145:OnSubFailed7714502(arg1)
    print("OnSubFailed7714502")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714527(arg1)
    print("OnSubStart7714527")
    actorMgr:CreateActorWithPos("Q7714527Trigger_FIN_save7", "Actor/Gadget/Q7714527Trigger_FIN_save7", 70900002, 0, points._Q7714527Trigger_FIN_save7Point_.pos, points._Q7714527Trigger_FIN_save7Point_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714527(arg1)
    print("OnSubFinish7714527")
end

function Quest77145:OnSubFailed7714527(arg1)
    print("OnSubFailed7714527")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714503(arg1)
    print("OnSubStart7714503")
end

function Quest77145:OnSubFinish7714503(arg1)
    print("OnSubFinish7714503")
end

function Quest77145:OnSubFailed7714503(arg1)
    print("OnSubFailed7714503")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714509(arg1)
    print("OnSubStart7714509")
    actorMgr:CreateActorWithPos("Q7714509Trigger_FIN", "Actor/Gadget/Q7714509Trigger_FIN", 70900002, 0, points._Q7714509Trigger_FINPoint_.pos, points._Q7714509Trigger_FINPoint_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714509(arg1)
    print("OnSubFinish7714509")
end

function Quest77145:OnSubFailed7714509(arg1)
    print("OnSubFailed7714509")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714526(arg1)
    print("OnSubStart7714526")
    this:DisableMainPageByQuest(true, "DisableBigValleyEscape")
    actorUtils.FinishQuestWithParam({false}, {7714507})
    actorMgr:CreateActorWithPos("Q7714526Trigger_FIN_save8", "Actor/Gadget/Q7714526Trigger_FIN_save8", 70900002, 0, points._Q7714526Trigger_FIN_save8Point_.pos, points._Q7714526Trigger_FIN_save8Point_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714526(arg1)
    print("OnSubFinish7714526")
end

function Quest77145:OnSubFailed7714526(arg1)
    print("OnSubFailed7714526")
    this:DisableMainPageByQuest(false, "DisableBigValleyEscape")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714507(arg1)
    print("OnSubStart7714507")
end

function Quest77145:OnSubFinish7714507(arg1)
    print("OnSubFinish7714507")
end

function Quest77145:OnSubFailed7714507(arg1)
    print("OnSubFailed7714507")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714504(arg1)
    print("OnSubStart7714504")
end

function Quest77145:OnSubFinish7714504(arg1)
    print("OnSubFinish7714504")
end

function Quest77145:OnSubFailed7714504(arg1)
    print("OnSubFailed7714504")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714521(arg1)
    print("OnSubStart7714521")
    this:DisableMainPageByQuest(true, "DisableBigValleyEscape")
    actorMgr:CreateActorWithPos("Q7714521Trigger_FIN", "Actor/Gadget/Q7714521Trigger_FIN", 70900002, 0, points._Q7714521Trigger_FINPoint_.pos, points._Q7714521Trigger_FINPoint_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714521(arg1)
    print("OnSubFinish7714521")
    this:DisableMainPageByQuest(false, "DisableBigValleyEscape")
end

function Quest77145:OnSubFailed7714521(arg1)
    print("OnSubFailed7714521")
    this:DisableMainPageByQuest(false, "DisableBigValleyEscape")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714505(arg1)
    print("OnSubStart7714505")
    actorMgr:CreateActorWithPos("Q7714505Trigger_FIN", "Actor/Gadget/Q7714505Trigger_FIN", 70900002, 0, points._Q7714505Trigger_FINPoint_.pos, points._Q7714505Trigger_FINPoint_.rot, true, false, 3, nil, 0, 77145)
end

function Quest77145:OnSubFinish7714505(arg1)
    print("OnSubFinish7714505")
end

function Quest77145:OnSubFailed7714505(arg1)
    print("OnSubFailed7714505")
    this:RecycleAllRes()
end

function Quest77145:OnSubStart7714531(arg1)
    print("OnSubStart7714531")
    this:DisableMainPageByQuest(false, "DisableBigValleyEscape")
    this:NpcCreateWithNpcTrigger(npcs.Paimon.id, 0, 12, 7714531)
end

function Quest77145:OnSubFinish7714531(arg1)
    print("OnSubFinish7714531")
    this:NpcDestroyImmediately(3, npcs.Paimon.alias)
end

function Quest77145:OnSubFailed7714531(arg1)
    print("OnSubFailed7714531")
    this:RecycleAllRes()
end

return Quest77145
