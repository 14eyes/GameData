require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77264 = class("Quest77264", QuestActorProxy)
Quest77264.defaultAlias = "Quest77264"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77264:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77264:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7726401"] = self.OnSubStart7726401,
        ["7726402"] = self.OnSubStart7726402,
        ["7726403"] = self.OnSubStart7726403,
        ["7726404"] = self.OnSubStart7726404,
        ["7726405"] = self.OnSubStart7726405,
        ["7726406"] = self.OnSubStart7726406,
        ["7726407"] = self.OnSubStart7726407
    }
end

function Quest77264:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7726401"] = self.OnSubFinish7726401,
        ["7726402"] = self.OnSubFinish7726402,
        ["7726403"] = self.OnSubFinish7726403,
        ["7726404"] = self.OnSubFinish7726404,
        ["7726405"] = self.OnSubFinish7726405,
        ["7726406"] = self.OnSubFinish7726406,
        ["7726407"] = self.OnSubFinish7726407
    }
end

function Quest77264:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7726404"] = self.OnSubFailed7726404}
end

function Quest77264:Start()
    print("Start")
end

function Quest77264:OnDestroy()
    print("OnDestroy")
end

function Quest77264:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77264:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77264:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77264:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q77264Trigger_1", 77264)
    this:ActorDestroy("Q77264Trigger", 77264)
end

function Quest77264:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 1 then
        actorUtils.FinishQuestWithParam({false}, {7726405})
    elseif arg1 == 2 then
        this:CreateCaiBefore()
    end
end

function Quest77264:ActorDestroy(arg1, arg2)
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

function Quest77264:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77264:CreateCaiBefore()
    this:CreateLocalGadget(74047024, "1", {x = 46.147, y = 1.367, z = 0.599}, {x = 0, y = 120, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "2", {x = 39.785, y = 1.367, z = 0.999}, {x = 0, y = 30, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "3", {x = 41.406, y = 1.367, z = 1.027}, {x = 0, y = 30, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "4", {x = 43.151, y = 1.367, z = 1.033}, {x = 0, y = 30, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "5", {x = 44.775, y = 1.367, z = 1.036}, {x = 0, y = 30, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "6", {x = 45.415, y = 1.367, z = -0.393}, {x = 0, y = 210, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "7", {x = 43.821, y = 1.367, z = -0.427}, {x = 0, y = 210, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "8", {x = 42.103, y = 1.367, z = -0.4}, {x = 0, y = 210, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "9", {x = 40.461, y = 1.367, z = -0.396}, {x = 0, y = 210, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74049002, "1", {x = 42.577, y = 1.367, z = 1.079}, {x = 0, y = 158.362, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74049009, "1", {x = 43.585, y = 1.367, z = 0.671}, {x = 0, y = 0, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74049001, "1", {x = 43.407, y = 1.367, z = 0.033}, {x = 0, y = 0, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74049010, "1", {x = 44.966, y = 1.367, z = 0.612}, {x = 0, y = 0, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(73177041, "1", {x = 40.908, y = 1.367, z = 0.333}, {x = 0, y = 0, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(73177041, "2", {x = 44.267, y = 1.367, z = 0.326}, {x = 0, y = 0, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74049006, "1", {x = 44.986, y = 1.367, z = -0.057}, {x = 0, y = 0, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(70711336, "1", {x = 41.715, y = 1.367, z = 0.313}, {x = 0, y = 0, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(70710102, "1", {x = 40.288, y = 1.367, z = 0.787}, {x = 0, y = 0, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74049007, "1", {x = 39.884, y = 1.367, z = 0.163}, {x = 0, y = 0, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(73004076, "1", {x = 41.215, y = 1.367, z = -0.327}, {x = 0, y = 0, z = 0}, 1162, nil, nil, true, 0, true, nil)
end

function Quest77264:RemoveCaiBefore()
    this:RemoveLocalGadget(74047024, "9")
    this:RemoveLocalGadget(74049002, "1")
    this:RemoveLocalGadget(74049009, "1")
    this:RemoveLocalGadget(74049001, "1")
    this:RemoveLocalGadget(74049010, "1")
    this:RemoveLocalGadget(73177041, "1")
    this:RemoveLocalGadget(73177041, "2")
    this:RemoveLocalGadget(74049006, "1")
    this:RemoveLocalGadget(70711336, "1")
    this:RemoveLocalGadget(70710102, "1")
    this:RemoveLocalGadget(74049007, "1")
    this:RemoveLocalGadget(73004076, "1")
end

function Quest77264:CreateCaiAfter()
    this:CreateLocalGadget(74047024, "1", {x = 40.127, y = 1.367, z = -0.779}, {x = 0, y = 210, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "2", {x = 40.082, y = 1.367, z = 1.392}, {x = 0, y = 30, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "3", {x = 41.752, y = 1.367, z = 1.377}, {x = 0, y = 30, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "4", {x = 43.42, y = 1.367, z = 1.377}, {x = 0, y = 30, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "5", {x = 45.122, y = 1.367, z = 1.38}, {x = 0, y = 30, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "6", {x = 45.094, y = 1.367, z = -0.775}, {x = 0, y = 210, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "7", {x = 43.444, y = 1.367, z = -0.777}, {x = 0, y = 210, z = 0}, 1162, nil, nil, true, 0, true, nil)
    this:CreateLocalGadget(74047024, "8", {x = 41.795, y = 1.367, z = -0.786}, {x = 0, y = 210, z = 0}, 1162, nil, nil, true, 0, true, nil)
end

function Quest77264:RemoveCaiAfter()
    this:RemoveLocalGadget(74047024, "1")
    this:RemoveLocalGadget(74047024, "2")
    this:RemoveLocalGadget(74047024, "3")
    this:RemoveLocalGadget(74047024, "4")
    this:RemoveLocalGadget(74047024, "5")
    this:RemoveLocalGadget(74047024, "6")
    this:RemoveLocalGadget(74047024, "7")
    this:RemoveLocalGadget(74047024, "8")
end

function Quest77264:OnSubStart7726401(arg1)
    print("OnSubStart7726401")
    actorUtils.FinishQuestWithParam({false}, {7726401})
end

function Quest77264:OnSubFinish7726401(arg1)
    print("OnSubFinish7726401")
end

function Quest77264:OnSubStart7726402(arg1)
    print("OnSubStart7726402")
end

function Quest77264:OnSubFinish7726402(arg1)
    print("OnSubFinish7726402")
end

function Quest77264:OnSubStart7726403(arg1)
    print("OnSubStart7726403")
    this:CreateQuestNpc(arg1, npcs.Npc1338.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77264):DoFreeStyle(1190, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77264):DisableInteeHeadCtrl(true)
    this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77264):DoFreeStyle(1170, true, nil, true, true, false, false)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77264):DisableInteeHeadCtrl(true)
    actorMgr:CreateActorWithPos("Q77264Trigger_1", "Actor/Gadget/Q77264Trigger_1", 70900002, 0, points._Q77264Trigger_1Point_.pos, points._Q77264Trigger_1Point_.rot, true, false, 1162, nil, 0, 77264)
    this:AfterMainPageActiveSafeCall(function(arg1)
        if this:GetQuestVar(7726403, 1) == 0 then
            this:QuestNarratorTask(datas.NarratorWithId_7726401, function(arg1)
                this:SetQuestVarByMainId(1, 1)
                this:SetNavigationByMainId(77264, true)
            end)
        end
    end, true)
end

function Quest77264:OnSubFinish7726403(arg1)
    print("OnSubFinish7726403")
    this:ActionSafeCall(function(arg1)
        this:NpcDestroyImmediately(1162, npcs.Npc17532.alias)
        this:ShowTutorialDialog(3121, nil)
    end)
end

function Quest77264:OnSubStart7726404(arg1)
    print("OnSubStart7726404")
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77264):DoFreeStyle(1220, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77264):DisableInteeHeadCtrl(false)
end

function Quest77264:OnSubFinish7726404(arg1)
    print("OnSubFinish7726404")
end

function Quest77264:OnSubFailed7726404(arg1)
    print("OnSubFailed7726404")
    this:RecycleAllRes()
end

function Quest77264:OnSubStart7726405(arg1)
    print("OnSubStart7726405")
    this:GetQuestNpcActor(npcs.Npc1338.alias, 77264):DoFreeStyle(1220, true, nil, true, true, false, true)
    this:CallDelayByQuest("1", 2, function(arg1)
        actorMgr:CreateActorWithPos("Q77264Trigger", "Actor/Gadget/Q77264Trigger", 70900002, 0, points._Q77264TriggerPoint_.pos, points._Q77264TriggerPoint_.rot, true, false, 1162, nil, 0, 77264)
    end)
end

function Quest77264:OnSubFinish7726405(arg1)
    print("OnSubFinish7726405")
    this:NpcDestroyImmediately(1162, npcs.Npc1338.alias)
    this:RemoveCaiBefore()
end

function Quest77264:OnSubStart7726406(arg1)
    print("OnSubStart7726406")
    this:ActionSafeCall(function(arg1_2)
        this:CreateQuestNpc(arg1, npcs.Npc17532.id, 0, false, 0)
        this:GetQuestNpcActor(npcs.Npc17532.alias, 77264):DoFreeStyle(1190, true, nil, true, true, false, true)
        this:GetQuestNpcActor(npcs.Npc17532.alias, 77264):DisableInteeHeadCtrl(true)
        this:CreateQuestNpc(arg1, npcs.Npc1339.id, 0, false, 0)
        this:GetQuestNpcActor(npcs.Npc1339.alias, 77264):SitOnChair(0, true)
        this:CreateQuestNpc(arg1, npcs.Npc1033.id, 0, false, 0)
        this:GetQuestNpcActor(npcs.Npc1033.alias, 77264):DoFreeStyle(1170, true, nil, true, true, false, true)
        this:GetQuestNpcActor(npcs.Npc1033.alias, 77264):DisableInteeHeadCtrl(true)
        this:CreateQuestNpc(arg1, npcs.Npc1060.id, 0, false, 0)
        this:GetQuestNpcActor(npcs.Npc1060.alias, 77264):DisableInteeHeadCtrl(true)
        this:CreateQuestNpc(arg1, npcs.Npc1062.id, 0, false, 0)
        this:GetQuestNpcActor(npcs.Npc1062.alias, 77264):DoFreeStyle(1190, true, nil, true, true, false, true)
        this:GetQuestNpcActor(npcs.Npc1062.alias, 77264):DisableInteeHeadCtrl(true)
        this:CreateQuestNpc(arg1, npcs.Npc1313.id, 0, false, 0)
        this:GetQuestNpcActor(npcs.Npc1313.alias, 77264):DoFreeStyle(1060, true, nil, true, true, false, true)
        this:GetQuestNpcActor(npcs.Npc1313.alias, 77264):DisableInteeHeadCtrl(true)
        this:CreateQuestNpc(arg1, npcs.Npc1312.id, 0, false, 0)
        this:GetQuestNpcActor(npcs.Npc1312.alias, 77264):DisableInteeHeadCtrl(true)
        this:CreateQuestNpc(arg1, npcs.Npc1090.id, 0, false, 0)
        this:GetQuestNpcActor(npcs.Npc1090.alias, 77264):DisableInteeHeadCtrl(true)
        this:CreateQuestNpc(arg1, npcs.Npc1341.id, 0, false, 0)
        this:GetQuestNpcActor(npcs.Npc1341.alias, 77264):DoFreeStyle(1120, true, nil, true, true, false, true)
        this:GetQuestNpcActor(npcs.Npc1341.alias, 77264):DisableInteeHeadCtrl(true)
        this:CreateCaiAfter()
    end)
end

function Quest77264:OnSubFinish7726406(arg1)
    print("OnSubFinish7726406")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
end

function Quest77264:OnSubStart7726407(arg1)
    print("OnSubStart7726407")
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77264):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc17532.alias, 77264):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1033.alias, 77264):DoFreeStyle(1170, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1033.alias, 77264):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1060.alias, 77264):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77264):DoFreeStyle(1190, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1062.alias, 77264):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1313.alias, 77264):DoFreeStyle(1060, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1313.alias, 77264):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1312.alias, 77264):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1090.alias, 77264):DisableInteeHeadCtrl(true)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 77264):DoFreeStyle(1120, true, nil, true, true, false, true)
    this:GetQuestNpcActor(npcs.Npc1341.alias, 77264):DisableInteeHeadCtrl(true)
    this:CreateCaiAfter()
end

function Quest77264:OnSubFinish7726407(arg1)
    print("OnSubFinish7726407")
    this:NpcDestroyImmediately(1162, npcs.Npc17532.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1033.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1060.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1062.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1313.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1312.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1090.alias)
    this:NpcDestroyImmediately(1162, npcs.Npc1341.alias)
    this:RemoveCaiAfter()
end

return Quest77264
