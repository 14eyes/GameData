require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77690 = class("Quest77690", QuestActorProxy)
Quest77690.defaultAlias = "Quest77690"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77690:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77690:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7769001"] = self.OnSubStart7769001,
        ["7769002"] = self.OnSubStart7769002,
        ["7769003"] = self.OnSubStart7769003,
        ["7769004"] = self.OnSubStart7769004,
        ["7769006"] = self.OnSubStart7769006,
        ["7769007"] = self.OnSubStart7769007,
        ["7769005"] = self.OnSubStart7769005
    }
end

function Quest77690:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7769001"] = self.OnSubFinish7769001,
        ["7769002"] = self.OnSubFinish7769002,
        ["7769003"] = self.OnSubFinish7769003,
        ["7769004"] = self.OnSubFinish7769004,
        ["7769006"] = self.OnSubFinish7769006,
        ["7769007"] = self.OnSubFinish7769007,
        ["7769005"] = self.OnSubFinish7769005
    }
end

function Quest77690:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77690:Start()
    print("Start")
end

function Quest77690:OnDestroy()
    print("OnDestroy")
end

function Quest77690:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77690:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77690:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77690:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest77690:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77690:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77690:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77690:OnSubStart7769001(arg1)
    print("OnSubStart7769001")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 200, 7769001)
    if this:GetQuestVar(7769001, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7769001, nil)
        this:SetQuestVarByMainId(1, 1)
    end
end

function Quest77690:OnSubFinish7769001(arg1)
    print("OnSubFinish7769001")
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77690, true)
end

function Quest77690:OnSubStart7769002(arg1)
    print("OnSubStart7769002")
    this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1339.alias, 77690):DoFreeStyle(1406, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77690):DoFreeStyle(1407, true, nil, true, true, false, true)
end

function Quest77690:OnSubFinish7769002(arg1)
    print("OnSubFinish7769002")
end

function Quest77690:OnSubStart7769003(arg1)
    print("OnSubStart7769003")
    this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1339.alias, 77690):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77690):DoFreeStyle(1407, true, nil, true, true, false, true)
    this:CreateQuestNpc(arg1, npcs.Npc7808.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc1341.id, 0, false, 0)
    this:CreateLocalGadget(74058009, "1", points.Q7769003_Gadget74058009_1_Point.pos, points.Q7769003_Gadget74058009_1_Point.rot, 1162, nil, nil, false, 0, true, nil)
    this:CreateLocalGadget(74058005, "1", points.Q7769003_Gadget74058005_1_Point.pos, points.Q7769003_Gadget74058005_1_Point.rot, 1162, nil, nil, false, 0, true, nil)
    this:CreateLocalGadget(74058004, "1", points.Q7769003_Gadget74058004_1_Point.pos, points.Q7769003_Gadget74058004_1_Point.rot, 1162, nil, nil, false, 0, true, nil)
end

function Quest77690:OnSubFinish7769003(arg1)
    print("OnSubFinish7769003")
end

function Quest77690:OnSubStart7769004(arg1)
    print("OnSubStart7769004")
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77690):DoFreeStyle(1407, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1339.alias, 77690):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 77690):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:CreateLocalGadget(74058009, "1", points.Q7769003_Gadget74058009_1_Point.pos, points.Q7769003_Gadget74058009_1_Point.rot, 1162, nil, nil, false, 0, true, nil)
    this:CreateLocalGadget(74058005, "1", points.Q7769003_Gadget74058005_1_Point.pos, points.Q7769003_Gadget74058005_1_Point.rot, 1162, nil, nil, false, 0, true, nil)
    this:CreateLocalGadget(74058004, "1", points.Q7769003_Gadget74058004_1_Point.pos, points.Q7769003_Gadget74058004_1_Point.rot, 1162, nil, nil, false, 0, true, nil)
end

function Quest77690:OnSubFinish7769004(arg1)
    print("OnSubFinish7769004")
    this:NpcDestroyImmediately(1162, npcs.Npc7808.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1341.alias)
    this:RemoveLocalGadget(74058009, "1")
    this:RemoveLocalGadget(74058005, "1")
    this:RemoveLocalGadget(74058004, "1")
end

function Quest77690:OnSubStart7769006(arg1)
    print("OnSubStart7769006")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7769006, 200, true)
end

function Quest77690:OnSubFinish7769006(arg1)
    print("OnSubFinish7769006")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
end

function Quest77690:OnSubStart7769007(arg1)
    print("OnSubStart7769007")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc16865.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc16865.alias, 77690):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1341.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 77690):DoFreeStyle(1230, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 77690):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc1070.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc17643_1.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17643_1.alias, 77690):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17643_1.alias, 77690):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc7016.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7016.alias, 77690):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc7016.alias, 77690):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc7021.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7021.alias, 77690):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc7021.alias, 77690):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc7024.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7024.alias, 77690):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc7040.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7040.alias, 77690):DoFreeStyle(1171, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc7040.alias, 77690):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc7046.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7046.alias, 77690):DoFreeStyle(1171, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc7046.alias, 77690):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc7036.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7036.alias, 77690):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc7044.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7044.alias, 77690):DisableInteeHeadCtrl(true)
    this:NotifyTo(npcs.Npc7039.alias, 1, true)
    this:NotifyTo(npcs.Npc7035.alias, 1, true)
end

function Quest77690:OnSubFinish7769007(arg1)
    print("OnSubFinish7769007")
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc16865.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1341.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1070.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc17643_1.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7016.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7021.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7024.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7040.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7046.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7036.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc7044.alias)
    this:LightNotifyTo(npcs.Npc7039.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7035.alias, 0, true)
end

function Quest77690:OnSubStart7769005(arg1)
    print("OnSubStart7769005")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 200, 7769005)
end

function Quest77690:OnSubFinish7769005(arg1)
    print("OnSubFinish7769005")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:DeployStoryByQuest(117769000)
    this:ActionSafeCall(function(arg1)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "2;1;0;1;3")
    end)
end

return Quest77690
