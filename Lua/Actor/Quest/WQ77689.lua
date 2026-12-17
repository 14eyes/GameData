require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77689 = class("Quest77689", QuestActorProxy)
Quest77689.defaultAlias = "Quest77689"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77689:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77689:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7768901"] = self.OnSubStart7768901,
        ["7768902"] = self.OnSubStart7768902,
        ["7768903"] = self.OnSubStart7768903,
        ["7768912"] = self.OnSubStart7768912,
        ["7768904"] = self.OnSubStart7768904,
        ["7768905"] = self.OnSubStart7768905,
        ["7768913"] = self.OnSubStart7768913,
        ["7768906"] = self.OnSubStart7768906,
        ["7768907"] = self.OnSubStart7768907,
        ["7768914"] = self.OnSubStart7768914,
        ["7768908"] = self.OnSubStart7768908,
        ["7768909"] = self.OnSubStart7768909,
        ["7768911"] = self.OnSubStart7768911,
        ["7768910"] = self.OnSubStart7768910
    }
end

function Quest77689:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7768901"] = self.OnSubFinish7768901,
        ["7768902"] = self.OnSubFinish7768902,
        ["7768903"] = self.OnSubFinish7768903,
        ["7768912"] = self.OnSubFinish7768912,
        ["7768904"] = self.OnSubFinish7768904,
        ["7768905"] = self.OnSubFinish7768905,
        ["7768913"] = self.OnSubFinish7768913,
        ["7768906"] = self.OnSubFinish7768906,
        ["7768907"] = self.OnSubFinish7768907,
        ["7768914"] = self.OnSubFinish7768914,
        ["7768908"] = self.OnSubFinish7768908,
        ["7768909"] = self.OnSubFinish7768909,
        ["7768911"] = self.OnSubFinish7768911,
        ["7768910"] = self.OnSubFinish7768910
    }
end

function Quest77689:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {
        ["7768903"] = self.OnSubFailed7768903,
        ["7768905"] = self.OnSubFailed7768905,
        ["7768907"] = self.OnSubFailed7768907,
        ["7768909"] = self.OnSubFailed7768909
    }
end

function Quest77689:Start()
    print("Start")
end

function Quest77689:OnDestroy()
    print("OnDestroy")
end

function Quest77689:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77689:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77689:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77689:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
end

function Quest77689:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 101 then
        this:ActionSafeCall(function(arg1)
            actorUtils.FinishQuestWithParam({false}, {7768912})
            actorUtils.FinishQuestWithParam({false}, {7768903})
        end)
    elseif arg1 == 102 then
        this:ActionSafeCall(function(arg1)
            actorUtils.FinishQuestWithParam({false}, {7768913})
            actorUtils.FinishQuestWithParam({false}, {7768905})
        end)
    elseif arg1 == 103 then
        this:ActionSafeCall(function(arg1)
            actorUtils.FinishQuestWithParam({false}, {7768914})
            actorUtils.FinishQuestWithParam({false}, {7768907})
        end)
    end
end

function Quest77689:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77689:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77689:NpcCreateWithNpcTriggerAndBlackscreenEX(arg1, arg2, arg3, arg4, arg5, arg6)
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

function Quest77689:OnSubStart7768901(arg1)
    print("OnSubStart7768901")
    this:NpcCreateWithNpcTrigger(npcs.Npc1339.id, 0, 200, 7768901)
    if this:GetQuestVar(7768901, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7768907, nil)
        this:SetQuestVarByMainId(1, 1)
    end
end

function Quest77689:OnSubFinish7768901(arg1)
    print("OnSubFinish7768901")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:ClearNarratorTask()
    this:SetNavigationByMainId(77689, true)
end

function Quest77689:OnSubStart7768902(arg1)
    print("OnSubStart7768902")
    this:DeployStoryByQuest(147768901)
end

function Quest77689:OnSubFinish7768902(arg1)
    print("OnSubFinish7768902")
end

function Quest77689:OnSubStart7768903(arg1)
    print("OnSubStart7768903")
    this:DeployStoryByQuest(147768901)
    if this:GetQuestVar(7768903, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7768908, function(arg1)
            this:SetQuestVarByMainId(1, 1)
        end)
    end
end

function Quest77689:OnSubFinish7768903(arg1)
    print("OnSubFinish7768903")
end

function Quest77689:OnSubFailed7768903(arg1)
    print("OnSubFailed7768903")
    this:RecycleAllRes()
end

function Quest77689:OnSubStart7768912(arg1)
    print("OnSubStart7768912")
end

function Quest77689:OnSubFinish7768912(arg1)
    print("OnSubFinish7768912")
    print("OnSubFinish7768912")
    local questNpcActor = this:GetQuestNpcActor(npcs.Npc1339.alias)
    if questNpcActor ~= nil then
        if questNpcActor ~= actorMgr.dummyActor then
            local pos = questNpcActor:GetPos()
            local v = M.Pos(8554.49, 209.139, 7820.29)
            local dist = M.Dist(pos, v)
            print("\227\128\1447768912\227\128\145\229\165\179\231\154\135\229\136\176\231\144\131\229\191\131\232\183\157\231\166\187 = " .. dist)
            if dist < 45 then
                print("\227\128\1447768912\227\128\145\229\165\179\231\154\135\229\156\168\231\144\131\229\191\131 45 \229\134\133\239\188\140\232\183\179\232\191\135\228\188\160\233\128\129")
                return
            end
        end
    end

    this:TransmitPlayerByQuestId(7768912, 1, nil, nil, nil)
end

function Quest77689:OnSubStart7768904(arg1)
    print("OnSubStart7768904")
    this:DeployStoryByQuest(147768901)
    this:ClearNarratorTask()
end

function Quest77689:OnSubFinish7768904(arg1)
    print("OnSubFinish7768904")
end

function Quest77689:OnSubStart7768905(arg1)
    print("OnSubStart7768905")
    this:DeployStoryByQuest(147768901)
    if this:GetQuestVar(7768905, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7768909, nil)
        this:SetQuestVarByMainId(1, 1)
    end
end

function Quest77689:OnSubFinish7768905(arg1)
    print("OnSubFinish7768905")
end

function Quest77689:OnSubFailed7768905(arg1)
    print("OnSubFailed7768905")
    this:RecycleAllRes()
end

function Quest77689:OnSubStart7768913(arg1)
    print("OnSubStart7768913")
end

function Quest77689:OnSubFinish7768913(arg1)
    print("OnSubFinish7768913")
    print("OnSubFinish7768912")
    local questNpcActor = this:GetQuestNpcActor(npcs.Npc1339.alias)
    if questNpcActor ~= nil then
        if questNpcActor ~= actorMgr.dummyActor then
            local pos = questNpcActor:GetPos()
            local v = M.Pos(7719.074, 216.7017, 7699.06)
            local dist = M.Dist(pos, v)
            print("\227\128\1447768912\227\128\145\229\165\179\231\154\135\229\136\176\231\144\131\229\191\131\232\183\157\231\166\187 = " .. dist)
            if dist < 45 then
                print("\227\128\1447768912\227\128\145\229\165\179\231\154\135\229\156\168\231\144\131\229\191\131 45 \229\134\133\239\188\140\232\183\179\232\191\135\228\188\160\233\128\129")
                return
            end
        end
    end

    this:TransmitPlayerByQuestId(7768913, 2, nil, nil, nil)
end

function Quest77689:OnSubStart7768906(arg1)
    print("OnSubStart7768906")
    this:DeployStoryByQuest(147768901)
    this:ClearNarratorTask()
end

function Quest77689:OnSubFinish7768906(arg1)
    print("OnSubFinish7768906")
end

function Quest77689:OnSubStart7768907(arg1)
    print("OnSubStart7768907")
    this:DeployStoryByQuest(147768901)
    if this:GetQuestVar(7768907, 1) == 0 then
        this:QuestNarratorTask(datas.NarratorWithId_7768910, nil)
        this:SetQuestVarByMainId(1, 1)
    end
end

function Quest77689:OnSubFinish7768907(arg1)
    print("OnSubFinish7768907")
end

function Quest77689:OnSubFailed7768907(arg1)
    print("OnSubFailed7768907")
    this:RecycleAllRes()
end

function Quest77689:OnSubStart7768914(arg1)
    print("OnSubStart7768914")
end

function Quest77689:OnSubFinish7768914(arg1)
    print("OnSubFinish7768914")
    print("OnSubFinish7768912")
    local questNpcActor = this:GetQuestNpcActor(npcs.Npc1339.alias)
    if questNpcActor ~= nil then
        if questNpcActor ~= actorMgr.dummyActor then
            local pos = questNpcActor:GetPos()
            local v = M.Pos(8733.768, 291.0188, 6490.325)
            local dist = M.Dist(pos, v)
            print("\227\128\1447768912\227\128\145\229\165\179\231\154\135\229\136\176\231\144\131\229\191\131\232\183\157\231\166\187 = " .. dist)
            if dist < 45 then
                print("\227\128\1447768912\227\128\145\229\165\179\231\154\135\229\156\168\231\144\131\229\191\131 45 \229\134\133\239\188\140\232\183\179\232\191\135\228\188\160\233\128\129")
                return
            end
        end
    end

    this:TransmitPlayerByQuestId(7768914, 3, nil, nil, nil)
end

function Quest77689:OnSubStart7768908(arg1)
    print("OnSubStart7768908")
    this:DeployStoryByQuest(147768901)
    this:ClearNarratorTask()
end

function Quest77689:OnSubFinish7768908(arg1)
    print("OnSubFinish7768908")
    this:CancelStoryByQuest(147768901)
    this:TransmitPlayerByQuestId(7768908, 5, nil, nil, nil)
end

function Quest77689:OnSubStart7768909(arg1)
    print("OnSubStart7768909")
    this:NotifyTo(npcs.Npc7573.alias, 1, true)
    this:NotifyTo(npcs.Npc7576.alias, 1, true)
    this:NotifyTo(npcs.Npc7864.alias, 1, true)
end

function Quest77689:OnSubFinish7768909(arg1)
    print("OnSubFinish7768909")
    this:TransmitPlayerByQuestId(7768909, 6, nil, nil, nil)
end

function Quest77689:OnSubFailed7768909(arg1)
    print("OnSubFailed7768909")
    this:RecycleAllRes()
end

function Quest77689:OnSubStart7768911(arg1)
    print("OnSubStart7768911")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7768911, 60, true)
    this:NotifyTo(npcs.Npc7573.alias, 1, true)
    this:NotifyTo(npcs.Npc7576.alias, 1, true)
    this:NotifyTo(npcs.Npc7864.alias, 1, true)
end

function Quest77689:OnSubFinish7768911(arg1)
    print("OnSubFinish7768911")
    this:NpcDestroyImmediately(3, npcs.Npc1339.alias)
    this:LightNotifyTo(npcs.Npc7573.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7576.alias, 0, true)
    this:LightNotifyTo(npcs.Npc7864.alias, 0, true)
    this:TransmitPlayerWithDialogTextByQuestId(7768911, 4, datas.__EmbedClientConfig_9, 2, nil, nil, nil)
end

function Quest77689:OnSubStart7768910(arg1)
    print("OnSubStart7768910")
    this:NpcCreateWithNpcTriggerAndBlackscreenEX(2, npcs.Npc1339.id, 0, 7768910, 200, true)
end

function Quest77689:OnSubFinish7768910(arg1)
    print("OnSubFinish7768910")
    this:NpcDestroyImmediately(1162, npcs.Npc1339.alias)
    this:DeployStoryByQuest(147768900)
    this:ActionSafeCall(function(arg1)
        actorUtils.ShowContext("ReputationSnezhnayaPage", 0, "2;1;0;0;3")
    end)
end

return Quest77689
