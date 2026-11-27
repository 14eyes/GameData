require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77255 = class("Quest77255", QuestActorProxy)
Quest77255.defaultAlias = "Quest77255"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest77255:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest77255:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7725501"] = self.OnSubStart7725501,
        ["7725502"] = self.OnSubStart7725502,
        ["7725503"] = self.OnSubStart7725503,
        ["7725504"] = self.OnSubStart7725504,
        ["7725505"] = self.OnSubStart7725505
    }
end

function Quest77255:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7725501"] = self.OnSubFinish7725501,
        ["7725502"] = self.OnSubFinish7725502,
        ["7725503"] = self.OnSubFinish7725503,
        ["7725504"] = self.OnSubFinish7725504,
        ["7725505"] = self.OnSubFinish7725505
    }
end

function Quest77255:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7725502"] = self.OnSubFailed7725502}
end

function Quest77255:Start()
    print("Start")
end

function Quest77255:OnDestroy()
    print("OnDestroy")
end

function Quest77255:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77255:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77255:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77255:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77255:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77255:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77255:OnSubStart7725501(arg1)
    print("OnSubStart7725501")
    this:CreateQuestNpc(arg1, npcs.Npc22945.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc23006.id, 0, false, 0)
end

function Quest77255:OnSubFinish7725501(arg1)
    print("OnSubFinish7725501")
    this:NpcDestroyImmediately(3, npcs.Npc23006.alias)
end

function Quest77255:OnSubStart7725502(arg1)
    print("OnSubStart7725502")
    this:ShowBlackScreen(0.5, 2, 0.5, nil, nil, nil, "LEVEL_XJJC_Challenge01", false, true)
end

function Quest77255:OnSubFinish7725502(arg1)
    print("OnSubFinish7725502")
end

function Quest77255:OnSubFailed7725502(arg1)
    print("OnSubFailed7725502")
    this:ShowBlackScreen(0.5, 2, 0.5, nil, nil, nil, "LEVEL_XJJC_Challenge02", false, true)
    this:RecycleAllRes()
end

function Quest77255:OnSubStart7725503(arg1)
    print("OnSubStart7725503")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7725503, 0, 50, 0, npcs.Npc22945.id)
    this:CreateQuestNpc(arg1, npcs.Npc23006.id, 0, false, 0)
end

function Quest77255:OnSubFinish7725503(arg1)
    print("OnSubFinish7725503")
    this:NpcDestroyImmediately(3, npcs.Npc22945.alias)
    this:NpcDestroyImmediately(3, npcs.Npc23006.alias)
end

function Quest77255:OnSubStart7725504(arg1)
    print("OnSubStart7725504")
end

function Quest77255:OnSubFinish7725504(arg1)
    print("OnSubFinish7725504")
end

function Quest77255:OnSubStart7725505(arg1)
    print("OnSubStart7725505")
end

function Quest77255:OnSubFinish7725505(arg1)
    print("OnSubFinish7725505")
end

return Quest77255
