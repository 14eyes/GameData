require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77694 = class("Quest77694", QuestActorProxy)
Quest77694.defaultAlias = "Quest77694"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77694:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77694:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7769401"] = self.OnSubStart7769401, ["7769402"] = self.OnSubStart7769402}
end

function Quest77694:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7769401"] = self.OnSubFinish7769401, ["7769402"] = self.OnSubFinish7769402}
end

function Quest77694:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77694:Start()
    print("Start")
end

function Quest77694:OnDestroy()
    print("OnDestroy")
end

function Quest77694:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77694:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77694:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77694:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest77694:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77694:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77694:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77694:OnSubStart7769401(arg1)
    print("OnSubStart7769401")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 200, 7769401)
    if this:GetQuestVar(7769401, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7769401, nil)
        this:SetQuestVarByMainId(1, 1)
    end
end

function Quest77694:OnSubFinish7769401(arg1)
    print("OnSubFinish7769401")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:SetNavigationByMainId(77694, true)
    this:TransmitPlayerByQuestId(7769401, 1, nil, nil, nil)
    this:ClearNarratorTask()
end

function Quest77694:OnSubStart7769402(arg1)
    print("OnSubStart7769402")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7769402, 50, true)
end

function Quest77694:OnSubFinish7769402(arg1)
    print("OnSubFinish7769402")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
end

return Quest77694
