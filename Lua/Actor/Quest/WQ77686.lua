require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77686 = class("Quest77686", QuestActorProxy)
Quest77686.defaultAlias = "Quest77686"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77686:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77686:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7768601"] = self.OnSubStart7768601, ["7768602"] = self.OnSubStart7768602}
end

function Quest77686:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7768601"] = self.OnSubFinish7768601, ["7768602"] = self.OnSubFinish7768602}
end

function Quest77686:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77686:Start()
    print("Start")
end

function Quest77686:OnDestroy()
    print("OnDestroy")
end

function Quest77686:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77686:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77686:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q7768601N1339Trigger")
    this:DestroyNpcTrigger("Q7768602N1339Trigger")
    this:ClearNarratorTask()
    this:SafeDestroyQuestNpc(npcs.Npc1339.alias, 1162)
    this:RecycleAllRes()
end

function Quest77686:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest77686:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77686:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77686:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77686:OnSubStart7768601(arg1)
    print("OnSubStart7768601")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7768601, 60, true)
    if this:GetQuestVar(7768601, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7768601, nil)
    end
end

function Quest77686:OnSubFinish7768601(arg1)
    print("OnSubFinish7768601")
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77686, true)
end

function Quest77686:OnSubStart7768602(arg1)
    print("OnSubStart7768602")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7768602, 0, 40, 0, npcs.Npc1339.id)
end

function Quest77686:OnSubFinish7768602(arg1)
    print("OnSubFinish7768602")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:CreateQuestOrphanNpc(arg1, npcs.Npc1339.id, 0, false, 0.5, datas.QuestOrphanNpcPlaceList11620001, 70)
    this:GetQuestNpcActor(npcs.Npc1339.alias, 77686):SitOnChair(0, false)
    this:ActionSafeCall(function(arg1)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "1;1;1;5;3")
    end)
end

return Quest77686
