require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77684 = class("Quest77684", QuestActorProxy)
Quest77684.defaultAlias = "Quest77684"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77684:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77684:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7768401"] = self.OnSubStart7768401,
        ["7768402"] = self.OnSubStart7768402,
        ["7768403"] = self.OnSubStart7768403,
        ["7768404"] = self.OnSubStart7768404,
        ["7768405"] = self.OnSubStart7768405
    }
end

function Quest77684:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7768401"] = self.OnSubFinish7768401,
        ["7768402"] = self.OnSubFinish7768402,
        ["7768403"] = self.OnSubFinish7768403,
        ["7768404"] = self.OnSubFinish7768404,
        ["7768405"] = self.OnSubFinish7768405
    }
end

function Quest77684:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77684:Start()
    print("Start")
end

function Quest77684:OnDestroy()
    print("OnDestroy")
end

function Quest77684:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77684:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77684:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:DestroyNpcTrigger("Q7768401N1339Trigger")
    this:DestroyNpcTrigger("Q7768402N1339Trigger")
    this:ClearNarratorTask()
    this:SafeDestroyQuestNpc(npcs.Npc1339.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc7808.alias, 1162)
    this:SafeDestroyQuestNpc(npcs.Npc1339.alias, 1163)
    this:RecycleAllRes()
end

function Quest77684:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest77684:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 776840301 then
        actorUtils.FinishQuestWithParam({false}, {7768404})
    elseif arg1 == 776840302 then
        actorUtils.FinishQuestWithParam({false}, {7768405})
    end
end

function Quest77684:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77684:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77684:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77684:OnSubStart7768401(arg1)
    print("OnSubStart7768401")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7768401, 60, true)
    this:CreateQuestNpc(arg1, npcs.Npc7808.id, 0, false, 0)
    if this:GetQuestVar(7768401, 1) == 0 then
        local questGlobalVar = this:GetQuestGlobalVar(7768401)
        if questGlobalVar == 0 then
            this:QuestNarratorTask(datas.NarratorWithId_7768401, nil)
            this:SetQuestVarByMainId(1, 1)
        elseif questGlobalVar == 1 then
            this:QuestNarratorTask(datas.NarratorWithId_7768402, nil)
            this:SetQuestVarByMainId(1, 1)
        end
    end
end

function Quest77684:OnSubFinish7768401(arg1)
    print("OnSubFinish7768401")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77684, true)
end

function Quest77684:OnSubStart7768402(arg1)
    print("OnSubStart7768402")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(1, npcs.Npc1339.id, 0, 7768402, 40, true)
end

function Quest77684:OnSubFinish7768402(arg1)
    print("OnSubFinish7768402")
    this:NpcDestroyImmediately(1163, npcs.Npc1339.alias)
end

function Quest77684:OnSubStart7768403(arg1)
    print("OnSubStart7768403")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7768403, 0, 60, 1, npcs.Npc1339.id)
end

function Quest77684:OnSubFinish7768403(arg1)
    print("OnSubFinish7768403")
    this:NpcDestroyImmediately(1163, npcs.Npc1339.alias)
    this:ActionSafeCall(function(arg1)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "1;1;0;3;2")
    end)
end

function Quest77684:OnSubStart7768404(arg1)
    print("OnSubStart7768404")
end

function Quest77684:OnSubFinish7768404(arg1)
    print("OnSubFinish7768404")
end

function Quest77684:OnSubStart7768405(arg1)
    print("OnSubStart7768405")
end

function Quest77684:OnSubFinish7768405(arg1)
    print("OnSubFinish7768405")
end

return Quest77684
