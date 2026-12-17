require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77692 = class("Quest77692", QuestActorProxy)
Quest77692.defaultAlias = "Quest77692"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77692:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77692:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7769201"] = self.OnSubStart7769201,
        ["7769204"] = self.OnSubStart7769204,
        ["7769202"] = self.OnSubStart7769202,
        ["7769203"] = self.OnSubStart7769203
    }
end

function Quest77692:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7769201"] = self.OnSubFinish7769201,
        ["7769204"] = self.OnSubFinish7769204,
        ["7769202"] = self.OnSubFinish7769202,
        ["7769203"] = self.OnSubFinish7769203
    }
end

function Quest77692:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77692:Start()
    print("Start")
end

function Quest77692:OnDestroy()
    print("OnDestroy")
end

function Quest77692:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77692:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77692:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77692:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:BanCrowdNpc(3721, 7, nil, false, true)
end

function Quest77692:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77692:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77692:OnSubStart7769201(arg1)
    print("OnSubStart7769201")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 200, 7769201)
    if this:GetQuestVar(7769201, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7769201, nil)
        this:SetQuestVarByMainId(1, 1)
    end
end

function Quest77692:OnSubFinish7769201(arg1)
    print("OnSubFinish7769201")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77692, true)
end

function Quest77692:OnSubStart7769204(arg1)
    print("OnSubStart7769204")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 40, 7769204)
    this:NotifyTo(npcs.Npc3598.alias, 1, true)
    this:NotifyTo(npcs.Npc3631.alias, 1, true)
    this:NotifyTo(npcs.Npc3632.alias, 1, true)
    this:NotifyTo(npcs.Npc3634.alias, 1, true)
    this:NotifyTo(npcs.Npc3635.alias, 1, true)
    this:NotifyTo(npcs.Npc3750.alias, 1, true)
    this:BanCrowdNpc(3721, 7, nil, true, true)
end

function Quest77692:OnSubFinish7769204(arg1)
    print("OnSubFinish7769204")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:LightNotifyTo(npcs.Npc3631.alias, 0, true)
    this:LightNotifyTo(npcs.Npc3632.alias, 0, true)
    this:LightNotifyTo(npcs.Npc3634.alias, 0, true)
    this:LightNotifyTo(npcs.Npc3635.alias, 0, true)
    this:LightNotifyTo(npcs.Npc3750.alias, 0, true)
    this:LightNotifyTo(npcs.Npc3598.alias, 0, true)
    this:BanCrowdNpc(3721, 7, nil, false, true)
    this:DeployStoryByQuest(117769200)
    this:ActionSafeCall(function(arg1)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "2;1;0;3;3")
    end)
end

function Quest77692:OnSubStart7769202(arg1)
    print("OnSubStart7769202")
end

function Quest77692:OnSubFinish7769202(arg1)
    print("OnSubFinish7769202")
end

function Quest77692:OnSubStart7769203(arg1)
    print("OnSubStart7769203")
end

function Quest77692:OnSubFinish7769203(arg1)
    print("OnSubFinish7769203")
end

return Quest77692
