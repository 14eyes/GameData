require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77134 = class("Quest77134", QuestActorProxy)
Quest77134.defaultAlias = "Quest77134"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77134:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77134:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7713439"] = self.OnSubStart7713439,
        ["7713440"] = self.OnSubStart7713440,
        ["7713441"] = self.OnSubStart7713441,
        ["7713404"] = self.OnSubStart7713404,
        ["7713405"] = self.OnSubStart7713405,
        ["7713428"] = self.OnSubStart7713428,
        ["7713429"] = self.OnSubStart7713429,
        ["7713430"] = self.OnSubStart7713430,
        ["7713432"] = self.OnSubStart7713432,
        ["7713433"] = self.OnSubStart7713433,
        ["7713454"] = self.OnSubStart7713454,
        ["7713434"] = self.OnSubStart7713434,
        ["7713435"] = self.OnSubStart7713435,
        ["7713436"] = self.OnSubStart7713436,
        ["7713401"] = self.OnSubStart7713401,
        ["7713414"] = self.OnSubStart7713414,
        ["7713438"] = self.OnSubStart7713438,
        ["7713437"] = self.OnSubStart7713437,
        ["7713415"] = self.OnSubStart7713415,
        ["7713416"] = self.OnSubStart7713416,
        ["7713417"] = self.OnSubStart7713417,
        ["7713418"] = self.OnSubStart7713418,
        ["7713420"] = self.OnSubStart7713420,
        ["7713421"] = self.OnSubStart7713421,
        ["7713422"] = self.OnSubStart7713422,
        ["7713423"] = self.OnSubStart7713423,
        ["7713424"] = self.OnSubStart7713424,
        ["7713425"] = self.OnSubStart7713425,
        ["7713426"] = self.OnSubStart7713426,
        ["7713406"] = self.OnSubStart7713406,
        ["7713407"] = self.OnSubStart7713407,
        ["7713408"] = self.OnSubStart7713408,
        ["7713409"] = self.OnSubStart7713409,
        ["7713410"] = self.OnSubStart7713410,
        ["7713411"] = self.OnSubStart7713411,
        ["7713412"] = self.OnSubStart7713412,
        ["7713413"] = self.OnSubStart7713413,
        ["7713419"] = self.OnSubStart7713419,
        ["7713431"] = self.OnSubStart7713431,
        ["7713402"] = self.OnSubStart7713402,
        ["7713403"] = self.OnSubStart7713403,
        ["7713427"] = self.OnSubStart7713427
    }
end

function Quest77134:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7713439"] = self.OnSubFinish7713439,
        ["7713440"] = self.OnSubFinish7713440,
        ["7713441"] = self.OnSubFinish7713441,
        ["7713404"] = self.OnSubFinish7713404,
        ["7713405"] = self.OnSubFinish7713405,
        ["7713428"] = self.OnSubFinish7713428,
        ["7713429"] = self.OnSubFinish7713429,
        ["7713430"] = self.OnSubFinish7713430,
        ["7713432"] = self.OnSubFinish7713432,
        ["7713433"] = self.OnSubFinish7713433,
        ["7713454"] = self.OnSubFinish7713454,
        ["7713434"] = self.OnSubFinish7713434,
        ["7713435"] = self.OnSubFinish7713435,
        ["7713436"] = self.OnSubFinish7713436,
        ["7713401"] = self.OnSubFinish7713401,
        ["7713414"] = self.OnSubFinish7713414,
        ["7713438"] = self.OnSubFinish7713438,
        ["7713437"] = self.OnSubFinish7713437,
        ["7713415"] = self.OnSubFinish7713415,
        ["7713416"] = self.OnSubFinish7713416,
        ["7713417"] = self.OnSubFinish7713417,
        ["7713418"] = self.OnSubFinish7713418,
        ["7713420"] = self.OnSubFinish7713420,
        ["7713421"] = self.OnSubFinish7713421,
        ["7713422"] = self.OnSubFinish7713422,
        ["7713423"] = self.OnSubFinish7713423,
        ["7713424"] = self.OnSubFinish7713424,
        ["7713425"] = self.OnSubFinish7713425,
        ["7713426"] = self.OnSubFinish7713426,
        ["7713406"] = self.OnSubFinish7713406,
        ["7713407"] = self.OnSubFinish7713407,
        ["7713408"] = self.OnSubFinish7713408,
        ["7713409"] = self.OnSubFinish7713409,
        ["7713410"] = self.OnSubFinish7713410,
        ["7713411"] = self.OnSubFinish7713411,
        ["7713412"] = self.OnSubFinish7713412,
        ["7713413"] = self.OnSubFinish7713413,
        ["7713419"] = self.OnSubFinish7713419,
        ["7713431"] = self.OnSubFinish7713431,
        ["7713402"] = self.OnSubFinish7713402,
        ["7713403"] = self.OnSubFinish7713403,
        ["7713427"] = self.OnSubFinish7713427
    }
end

function Quest77134:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77134:Start()
    print("Start")
end

function Quest77134:OnDestroy()
    print("OnDestroy")
end

function Quest77134:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77134:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77134:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77134:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7713408Trigger", nil)
    this:ActorDestroy("Q7713415Trigger", nil)
    this:ActorDestroy("Q7713417Trigger_1", 77134)
    this:ActorDestroy("Q7713417Trigger_2", 77134)
    this:ActorDestroy("Q7713422Trigger", nil)
    this:ActorDestroy("Q7713424Trigger", nil)
    this:ActorDestroy("Q7713427Trigger", nil)
    this:ActorDestroy("Q7713428Trigger", nil)
    this:ActorDestroy("Q7713401Trigger", 77134)
    this:ActorDestroy("Q7713438Trigger", 77134)
    this:ActorDestroy("Q7713401Trigger", 77134)
    this:ActorDestroy("Q7713441Trigger", 77134)
end

function Quest77134:ActorDestroy(arg1, arg2)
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

function Quest77134:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77134:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77134:NpcDestroyWithBlackscreen(arg1, arg2)
    globalActor:ShowBlackScreen(0.5, 1, 0.5, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end, nil, nil, "", false, true)
end

function Quest77134:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77134:OnSubStart7713439(arg1)
    print("OnSubStart7713439")
    actorUtils.FinishQuestID(false, 7722401)
    this:DisableMainPageByQuest(false, "RealDisableAll")
    if this:GetQuestVar(7713439, 0) == 0 then
        this:SetNavigationByMainId(77134, true)
        this:SetQuestVarByMainId(0, 1)
    end
end

function Quest77134:OnSubFinish7713439(arg1)
    print("OnSubFinish7713439")
    this:DisableMainPageByQuest(true, "RealDisableAll")
end

function Quest77134:OnSubStart7713440(arg1)
    print("OnSubStart7713440")
end

function Quest77134:OnSubFinish7713440(arg1)
    print("OnSubFinish7713440")
    this:DisableMainPageByQuest(false, "RealDisableAll")
end

function Quest77134:OnSubStart7713441(arg1)
    print("OnSubStart7713441")
    actorMgr:CreateActorWithPos("Q7713441Trigger", "Actor/Gadget/Q7713441Trigger", 70900002, 0, points._Q7713441TriggerPoint_.pos, points._Q7713441TriggerPoint_.rot, true, false, 3, nil, 0, 77134)
end

function Quest77134:OnSubFinish7713441(arg1)
    print("OnSubFinish7713441")
end

function Quest77134:OnSubStart7713404(arg1)
    print("OnSubStart7713404")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7713404, 0, 100, 0, npcs.Npc22904.id)
end

function Quest77134:OnSubFinish7713404(arg1)
    print("OnSubFinish7713404")
    this:NpcDestroyImmediately(3, npcs.Npc22904.alias)
    this:ActionSafeCall(function(arg1)
        this:SetNavigationByMainId(77134, true)
    end)
end

function Quest77134:OnSubStart7713405(arg1)
    print("OnSubStart7713405")
    this:NpcCreateWithNpcTrigger(npcs.Npc22441.id, 0, 100, 7713405)
    this:GetQuestNpcActor(npcs.Npc22441.alias, 77134):DoFreeStyle(1171, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22442.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22442.alias, 77134):DoFreeStyle(1172, true, nil, true, true, false, false)
end

function Quest77134:OnSubFinish7713405(arg1)
    print("OnSubFinish7713405")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22442.alias)
    this:TransmitPlayerById(arg1, 5, nil, nil, nil)
end

function Quest77134:OnSubStart7713428(arg1)
    print("OnSubStart7713428")
    actorMgr:CreateActorWithPos("Q7713428Trigger", "Actor/Gadget/Q7713428Trigger", 70900002, 0, points._Q7713428TriggerPoint_.pos, points._Q7713428TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77134:OnSubFinish7713428(arg1)
    print("OnSubFinish7713428")
end

function Quest77134:OnSubStart7713429(arg1)
    print("OnSubStart7713429")
end

function Quest77134:OnSubFinish7713429(arg1)
    print("OnSubFinish7713429")
end

function Quest77134:OnSubStart7713430(arg1)
    print("OnSubStart7713430")
end

function Quest77134:OnSubFinish7713430(arg1)
    print("OnSubFinish7713430")
end

function Quest77134:OnSubStart7713432(arg1)
    print("OnSubStart7713432")
end

function Quest77134:OnSubFinish7713432(arg1)
    print("OnSubFinish7713432")
end

function Quest77134:OnSubStart7713433(arg1)
    print("OnSubStart7713433")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7713433, 0, 100, 0, npcs.Npc22904.id)
end

function Quest77134:OnSubFinish7713433(arg1)
    print("OnSubFinish7713433")
    this:NpcDestroyImmediately(3, npcs.Npc22904.alias)
end

function Quest77134:OnSubStart7713454(arg1)
    print("OnSubStart7713454")
    actorUtils.FinishQuestWithParam({false}, {7713454})
end

function Quest77134:OnSubFinish7713454(arg1)
    print("OnSubFinish7713454")
end

function Quest77134:OnSubStart7713434(arg1)
    print("OnSubStart7713434")
end

function Quest77134:OnSubFinish7713434(arg1)
    print("OnSubFinish7713434")
end

function Quest77134:OnSubStart7713435(arg1)
    print("OnSubStart7713435")
end

function Quest77134:OnSubFinish7713435(arg1)
    print("OnSubFinish7713435")
end

function Quest77134:OnSubStart7713436(arg1)
    print("OnSubStart7713436")
end

function Quest77134:OnSubFinish7713436(arg1)
    print("OnSubFinish7713436")
    this:ActionSafeCall(function(arg1_2)
        actorMgr:CreateActorWithPos("Q7713401Trigger", "Actor/Gadget/Q7713401Trigger", 70900002, 0, points._Q7713401TriggerPoint_.pos, points._Q7713401TriggerPoint_.rot, true, false, 3, nil, 0, 77134)
        this:TransmitPlayerById(arg1, 1, nil, nil, nil)
    end)
end

function Quest77134:OnSubStart7713401(arg1)
    print("OnSubStart7713401")
    actorMgr:CreateActorWithPos("Q7713401Trigger", "Actor/Gadget/Q7713401Trigger", 70900002, 0, points._Q7713401TriggerPoint_.pos, points._Q7713401TriggerPoint_.rot, true, false, 3, nil, 0, 77134)
end

function Quest77134:OnSubFinish7713401(arg1)
    print("OnSubFinish7713401")
end

function Quest77134:OnSubStart7713414(arg1)
    print("OnSubStart7713414")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7713414, 0, 100, 0, npcs.Npc22904.id)
end

function Quest77134:OnSubFinish7713414(arg1)
    print("OnSubFinish7713414")
    this:NpcDestroyImmediately(3, npcs.Npc22904.alias)
end

function Quest77134:OnSubStart7713438(arg1)
    print("OnSubStart7713438")
    local questNpcActor = this:GetQuestNpcActor(npcs.Npc22441.alias, 0)
    this:NpcRunToTask(questNpcActor, {x = 9659.604, y = -326.602, z = 4353.375}, function(arg1)
        local questNpcActor = this:GetQuestNpcActor(npcs.Npc22441.alias, 0)
        this:NpcRunToTask(questNpcActor, {x = 9668.391, y = -321.566, z = 4356.988}, function(arg1)
            local questNpcActor = this:GetQuestNpcActor(npcs.Npc22441.alias, 0)
            this:NpcRunToTask(questNpcActor, {x = 9675.523, y = -322.028, z = 4361.53}, function(arg1)
                actorMgr:CreateActorWithPos("Q7713438Trigger", "Actor/Gadget/Q7713438Trigger", 70900002, 0, points._Q7713438TriggerPoint_.pos, points._Q7713438TriggerPoint_.rot, true, false, 3, nil, 0, 77134)
            end, nil, nil, nil)
        end, nil, nil, nil)
    end, nil, nil, nil)
end

function Quest77134:OnSubFinish7713438(arg1)
    print("OnSubFinish7713438")
end

function Quest77134:OnSubStart7713437(arg1)
    print("OnSubStart7713437")
    this:ActionSafeCall(function(arg1_2)
        this:TransmitPlayerById(arg1, 3, nil, nil, nil)
    end)
end

function Quest77134:OnSubFinish7713437(arg1)
    print("OnSubFinish7713437")
end

function Quest77134:OnSubStart7713415(arg1)
    print("OnSubStart7713415")
    actorMgr:CreateActorWithPos("Q7713415Trigger", "Actor/Gadget/Q7713415Trigger", 70900002, 0, points._Q7713415TriggerPoint_.pos, points._Q7713415TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77134:OnSubFinish7713415(arg1)
    print("OnSubFinish7713415")
end

function Quest77134:OnSubStart7713416(arg1)
    print("OnSubStart7713416")
    this:CreateQuestNpc(arg1, npcs.Npc22532.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22532.alias, 77134):DoFreeStyle(4190, true, nil, true, true, false, false)
    this:DeployStoryByQuest(147713403)
end

function Quest77134:OnSubFinish7713416(arg1)
    print("OnSubFinish7713416")
end

function Quest77134:OnSubStart7713417(arg1)
    print("OnSubStart7713417")
    this:CreateQuestNpc(arg1, npcs.Npc7686.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc7131.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7131.alias, 77134):DoFreeStyle(4282, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc7132.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7132.alias, 77134):DoFreeStyle(4284, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc7749.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7749.alias, 77134):DoFreeStyle(4282, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc7750.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc7750.alias, 77134):DoFreeStyle(4284, true, nil, true, true, false, false)
    this:CreateQuestNpc(arg1, npcs.Npc22547.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22548.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7713417Trigger_1", "Actor/Gadget/Q7713417Trigger_1", 70900002, 0, points._Q7713417Trigger_1Point_.pos, points._Q7713417Trigger_1Point_.rot, true, false, 3, nil, 0, 77134)
    actorMgr:CreateActorWithPos("Q7713417Trigger_2", "Actor/Gadget/Q7713417Trigger_2", 70900002, 0, points._Q7713417Trigger_2Point_.pos, points._Q7713417Trigger_2Point_.rot, true, false, 3, nil, 0, 77134)
    this:DeployStoryByQuest(147713404)
end

function Quest77134:OnSubFinish7713417(arg1)
    print("OnSubFinish7713417")
end

function Quest77134:OnSubStart7713418(arg1)
    print("OnSubStart7713418")
    this:CreateQuestNpc(arg1, npcs.Npc7686.id, 0, false, 0)
end

function Quest77134:OnSubFinish7713418(arg1)
    print("OnSubFinish7713418")
end

function Quest77134:OnSubStart7713420(arg1)
    print("OnSubStart7713420")
end

function Quest77134:OnSubFinish7713420(arg1)
    print("OnSubFinish7713420")
end

function Quest77134:OnSubStart7713421(arg1)
    print("OnSubStart7713421")
    this:CreateQuestNpc(arg1, npcs.Npc22424.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22440.id, 0, false, 0)
    this:NpcCreateWithNpcTriggerAndBlackscreen(7713421, 0, 10, 0, npcs.Paimon.id)
    this:CreateQuestNpc(arg1, npcs.Npc2503.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc2503.alias, 77134):DoFreeStyle(1070, true, nil, true, true, false, false)
end

function Quest77134:OnSubFinish7713421(arg1)
    print("OnSubFinish7713421")
    this:NpcDestroyImmediately(3, npcs.Paimon.alias)
end

function Quest77134:OnSubStart7713422(arg1)
    print("OnSubStart7713422")
    this:CreateQuestNpc(arg1, npcs.Npc22534.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22549.id, 0, false, 0)
    this:CreateQuestNpc(arg1, npcs.Npc22533.id, 0, false, 0)
    this:QuestNarratorTask(datas.NarratorWithId_7713422, nil)
    actorMgr:CreateActorWithPos("Q7713422Trigger", "Actor/Gadget/Q7713422Trigger", 70900002, 0, points._Q7713422TriggerPoint_.pos, points._Q7713422TriggerPoint_.rot, true, false, 3, nil, 0, 0)
    local questNpcActor = this:GetQuestNpcActor(npcs.Npc22533.alias, 0)
    this:NpcRunToTask(questNpcActor, {x = 10009.6, y = -311.21, z = 4478.199}, function(arg1)
        local questNpcActor = this:GetQuestNpcActor(npcs.Npc22533.alias, 0)
        this:NpcRunToTask(questNpcActor, {x = 10023.31, y = -309.076, z = 4522.422}, function(arg1)
            local questNpcActor = this:GetQuestNpcActor(npcs.Npc22533.alias, 0)
            this:NpcRunToTask(questNpcActor, {x = 10053.43, y = -299.32, z = 4531.65}, nil, nil, nil, nil)
        end, nil, nil, nil)
    end, nil, nil, nil)

    this:DeployStoryByQuest(147713401)
end

function Quest77134:OnSubFinish7713422(arg1)
    print("OnSubFinish7713422")
end

function Quest77134:OnSubStart7713423(arg1)
    print("OnSubStart7713423")
end

function Quest77134:OnSubFinish7713423(arg1)
    print("OnSubFinish7713423")
    this:NpcDestroyImmediately(3, npcs.Npc22440.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22424.alias)
    this:TransmitPlayerById(arg1, 2, nil, nil, nil)
    this:CancelStoryByQuest(147713401)
end

function Quest77134:OnSubStart7713424(arg1)
    print("OnSubStart7713424")
    this:NpcCreateWithNpcTrigger(npcs.Npc7687.id, 0, 10, 7713424)
    actorMgr:CreateActorWithPos("Q7713424Trigger", "Actor/Gadget/Q7713424Trigger", 70900002, 0, points._Q7713424TriggerPoint_.pos, points._Q7713424TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77134:OnSubFinish7713424(arg1)
    print("OnSubFinish7713424")
end

function Quest77134:OnSubStart7713425(arg1)
    print("OnSubStart7713425")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7713425, 0, 15, 0.5, npcs.Npc22441.id)
end

function Quest77134:OnSubFinish7713425(arg1)
    print("OnSubFinish7713425")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
end

function Quest77134:OnSubStart7713426(arg1)
    print("OnSubStart7713426")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7713426, 0, 15, 0.5, npcs.Npc22441.id)
    this:CreateQuestNpc(arg1, npcs.Npc22781.id, 0, false, 0)
end

function Quest77134:OnSubFinish7713426(arg1)
    print("OnSubFinish7713426")
    this:NpcDestroyImmediately(3, npcs.Npc22441.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22442.alias)
end

function Quest77134:OnSubStart7713406(arg1)
    print("OnSubStart7713406")
end

function Quest77134:OnSubFinish7713406(arg1)
    print("OnSubFinish7713406")
end

function Quest77134:OnSubStart7713407(arg1)
    print("OnSubStart7713407")
end

function Quest77134:OnSubFinish7713407(arg1)
    print("OnSubFinish7713407")
end

function Quest77134:OnSubStart7713408(arg1)
    print("OnSubStart7713408")
    actorMgr:CreateActorWithPos("Q7713408Trigger", "Actor/Gadget/Q7713408Trigger", 70900002, 0, points._Q7713408TriggerPoint_.pos, points._Q7713408TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77134:OnSubFinish7713408(arg1)
    print("OnSubFinish7713408")
end

function Quest77134:OnSubStart7713409(arg1)
    print("OnSubStart7713409")
end

function Quest77134:OnSubFinish7713409(arg1)
    print("OnSubFinish7713409")
end

function Quest77134:OnSubStart7713410(arg1)
    print("OnSubStart7713410")
end

function Quest77134:OnSubFinish7713410(arg1)
    print("OnSubFinish7713410")
end

function Quest77134:OnSubStart7713411(arg1)
    print("OnSubStart7713411")
end

function Quest77134:OnSubFinish7713411(arg1)
    print("OnSubFinish7713411")
end

function Quest77134:OnSubStart7713412(arg1)
    print("OnSubStart7713412")
end

function Quest77134:OnSubFinish7713412(arg1)
    print("OnSubFinish7713412")
end

function Quest77134:OnSubStart7713413(arg1)
    print("OnSubStart7713413")
end

function Quest77134:OnSubFinish7713413(arg1)
    print("OnSubFinish7713413")
end

function Quest77134:OnSubStart7713419(arg1)
    print("OnSubStart7713419")
end

function Quest77134:OnSubFinish7713419(arg1)
    print("OnSubFinish7713419")
end

function Quest77134:OnSubStart7713431(arg1)
    print("OnSubStart7713431")
end

function Quest77134:OnSubFinish7713431(arg1)
    print("OnSubFinish7713431")
end

function Quest77134:OnSubStart7713402(arg1)
    print("OnSubStart7713402")
end

function Quest77134:OnSubFinish7713402(arg1)
    print("OnSubFinish7713402")
end

function Quest77134:OnSubStart7713403(arg1)
    print("OnSubStart7713403")
end

function Quest77134:OnSubFinish7713403(arg1)
    print("OnSubFinish7713403")
end

function Quest77134:OnSubStart7713427(arg1)
    print("OnSubStart7713427")
    actorMgr:CreateActorWithPos("Q7713427Trigger", "Actor/Gadget/Q7713427Trigger", 70900002, 0, points._Q7713427TriggerPoint_.pos, points._Q7713427TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77134:OnSubFinish7713427(arg1)
    print("OnSubFinish7713427")
end

return Quest77134
