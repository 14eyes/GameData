require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77685 = class("Quest77685", QuestActorProxy)
Quest77685.defaultAlias = "Quest77685"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77685:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77685:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7768501"] = self.OnSubStart7768501,
        ["7768506"] = self.OnSubStart7768506,
        ["7768507"] = self.OnSubStart7768507,
        ["7768508"] = self.OnSubStart7768508,
        ["7768502"] = self.OnSubStart7768502,
        ["7768503"] = self.OnSubStart7768503,
        ["7768504"] = self.OnSubStart7768504,
        ["7768505"] = self.OnSubStart7768505
    }
end

function Quest77685:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7768501"] = self.OnSubFinish7768501,
        ["7768506"] = self.OnSubFinish7768506,
        ["7768507"] = self.OnSubFinish7768507,
        ["7768508"] = self.OnSubFinish7768508,
        ["7768502"] = self.OnSubFinish7768502,
        ["7768503"] = self.OnSubFinish7768503,
        ["7768504"] = self.OnSubFinish7768504,
        ["7768505"] = self.OnSubFinish7768505
    }
end

function Quest77685:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7768504"] = self.OnSubFailed7768504, ["7768505"] = self.OnSubFailed7768505}
end

function Quest77685:Start()
    print("Start")
end

function Quest77685:OnDestroy()
    print("OnDestroy")
end

function Quest77685:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77685:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77685:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q7768501N1339Trigger")
    this:DestroyNpcTrigger("Q7768502N16639Trigger")
    this:DestroyNpcTrigger("Q7768504N1339Trigger")
    this:DestroyNpcTrigger("Q7768505N1339Trigger")
    this:DestroyNpcTrigger("Q7768506N7808Trigger")
    this:DestroyNpcTrigger("Q7768507N7808Trigger")
    this:DestroyNpcTrigger("Q7768508N7808Trigger")
    this:ActorDestroy("Q7768503Trigger", 77685)
    this:ClearNarratorTask()
    this:SafeDestroyQuestNpc(npcs.Npc1339.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc1338.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc16639.alias, 1157)
    this:SafeDestroyQuestNpc(npcs.Npc7808.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc1339.alias, 3)
    this:SafeDestroyQuestNpc(npcs.Npc7808.alias, 3)
    this:RecycleAllRes()
end

function Quest77685:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7768503Trigger", 77685)
end

function Quest77685:ActorDestroy(arg1, arg2)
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

function Quest77685:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77685:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77685:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77685:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77685:OnSubStart7768501(arg1)
    print("OnSubStart7768501")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7768501, 60, true)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    if this:GetQuestVar(7768501, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7768501, function(arg1)
            this:SetQuestVarByMainId(1, 1)
        end)
    end
end

function Quest77685:OnSubFinish7768501(arg1)
    print("OnSubFinish7768501")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77685, true)
end

function Quest77685:OnSubStart7768506(arg1)
    print("OnSubStart7768506")
    this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:NpcCreateWithNpcTrigger(npcs.Npc7808.id, 0, 4, 7768506)
end

function Quest77685:OnSubFinish7768506(arg1)
    print("OnSubFinish7768506")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
    this:TransmitPlayerByData(arg1, 1, datas.TransmitDataNormal, nil, nil, nil)
end

function Quest77685:OnSubStart7768507(arg1)
    print("OnSubStart7768507")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc7808.id, 0, 7768507, 10, true)
end

function Quest77685:OnSubFinish7768507(arg1)
    print("OnSubFinish7768507")
    this:NpcDestroyImmediately(3, npcs.Npc7808.alias)
    this:TransmitPlayerByData(arg1, 2, datas.TransmitDataNormal, nil, nil, nil)
end

function Quest77685:OnSubStart7768508(arg1)
    print("OnSubStart7768508")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc7808.id, 0, 7768508, 10, true)
end

function Quest77685:OnSubFinish7768508(arg1)
    print("OnSubFinish7768508")
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
end

function Quest77685:OnSubStart7768502(arg1)
    print("OnSubStart7768502")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(0, npcs.Npc16639.id, 0, 7768502, 40, true)
    this:CreateQuestNpc(arg1, npcs.Npc7808.id, 0, false, 0)
end

function Quest77685:OnSubFinish7768502(arg1)
    print("OnSubFinish7768502")
    this:NpcDestroyImmediately(1157, npcs.Npc16639.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
    this:QuestNarratorTask(datas.NarratorWithId_7768502, nil)
end

function Quest77685:OnSubStart7768503(arg1)
    print("OnSubStart7768503")
    actorMgr:CreateActorWithPos("Q7768503Trigger", "Actor/Gadget/Q7768503Trigger", 70900002, 0, points._Q7768503TriggerPoint_.pos, points._Q7768503TriggerPoint_.rot, true, false, 3, nil, 0, 77685)
end

function Quest77685:OnSubFinish7768503(arg1)
    print("OnSubFinish7768503")
end

function Quest77685:OnSubStart7768504(arg1)
    print("OnSubStart7768504")
    local groupEntityCreateTask = curtainUtils.CreateGroupEntityCreateTask({{groupId = 133712206, configId = 206001}})
    this:ShowBlackScreen(0.5, 2, 0, nil, function(arg1)
        if this:GetSubQuestState(7768504) == 2 then
            this:ShowBlackScreen(0, 2, 0, nil, nil, nil, "", false, true)
            this:NpcCreateWithNpcTriggerAndBlackscreen(7768504, 0, 25, 2, npcs.Npc1339.id)
        end
    end, groupEntityCreateTask, "", false, true)
end

function Quest77685:OnSubFinish7768504(arg1)
    print("OnSubFinish7768504")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
end

function Quest77685:OnSubFailed7768504(arg1)
    print("OnSubFailed7768504")
    this:RecycleAllRes()
end

function Quest77685:OnSubStart7768505(arg1)
    print("OnSubStart7768505")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7768505, 0, 25, 0, npcs.Npc1339.id)
end

function Quest77685:OnSubFinish7768505(arg1)
    print("OnSubFinish7768505")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:ActionSafeCall(function(arg1)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "1;1;0;4;2")
    end)
end

function Quest77685:OnSubFailed7768505(arg1)
    print("OnSubFailed7768505")
    this:RecycleAllRes()
end

return Quest77685
