require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77256 = class("Quest77256", QuestActorProxy)
Quest77256.defaultAlias = "Quest77256"
local clientData
local this
local mainID
local actorAlias
local npcs
local points

function Quest77256:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77256:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7725601"] = self.OnSubStart7725601,
        ["7725602"] = self.OnSubStart7725602,
        ["7725604"] = self.OnSubStart7725604,
        ["7725603"] = self.OnSubStart7725603
    }
end

function Quest77256:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7725601"] = self.OnSubFinish7725601,
        ["7725602"] = self.OnSubFinish7725602,
        ["7725604"] = self.OnSubFinish7725604,
        ["7725603"] = self.OnSubFinish7725603
    }
end

function Quest77256:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7725602"] = self.OnSubFailed7725602}
end

function Quest77256:Start()
    print("Start")
end

function Quest77256:OnDestroy()
    print("OnDestroy")
end

function Quest77256:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77256:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77256:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77256:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7725602Trigger", 77256)
end

function Quest77256:ActorDestroy(arg1, arg2)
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

function Quest77256:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77256:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77256:NpcDestroyWithBlackscreen(arg1, arg2)
    globalActor:ShowBlackScreen(0.5, 1, 0.5, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end, nil, nil, "", false, true)
end

function Quest77256:OnSubStart7725601(arg1)
    print("OnSubStart7725601")
    this:CreateQuestNpc(arg1, npcs.Npc22892.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22892.alias, 77256):DoFreeStyle(1214, true, nil, true, true, false, false)
end

function Quest77256:OnSubFinish7725601(arg1)
    print("OnSubFinish7725601")
end

function Quest77256:OnSubStart7725602(arg1)
    print("OnSubStart7725602")
    this:CreateQuestNpc(arg1, npcs.Npc22944.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22944.alias, 77256):DoFreeStyle(1120, true, nil, true, true, false, false)
    actorMgr:CreateActorWithPos("Q7725602Trigger", "Actor/Gadget/Q7725602Trigger", 70900002, 0, points._Q7725602TriggerPoint_.pos, points._Q7725602TriggerPoint_.rot, true, false, 3, nil, 0, 77256)
end

function Quest77256:OnSubFinish7725602(arg1)
    print("OnSubFinish7725602")
end

function Quest77256:OnSubFailed7725602(arg1)
    print("OnSubFailed7725602")
    this:RecycleAllRes()
end

function Quest77256:OnSubStart7725604(arg1)
    print("OnSubStart7725604")
    this:NpcCreateWithNpcTrigger(npcs.Npc22944.id, 0, 10, 7725604)
    this:GetQuestNpcActor(npcs.Npc22944.alias, 77256):DoFreeStyle(1120, true, nil, true, true, false, false)
end

function Quest77256:OnSubFinish7725604(arg1)
    print("OnSubFinish7725604")
    this:TransmitPlayerById(arg1, 1, nil, nil, nil)
end

function Quest77256:OnSubStart7725603(arg1)
    print("OnSubStart7725603")
    this:GetQuestNpcActor(npcs.Npc22944.alias, 77256):DoFreeStyle(1120, true, nil, true, true, false, false)
    this:NpcCreateWithNpcTrigger(npcs.Npc22892.id, 0, 10, 7725603)
    this:GetQuestNpcActor(npcs.Npc22892.alias, 77256):DoFreeStyle(1214, true, nil, true, true, false, false)
end

function Quest77256:OnSubFinish7725603(arg1)
    print("OnSubFinish7725603")
    this:NpcDestroyImmediately(3, npcs.Npc22944.alias)
    this:NpcDestroyWithBlackscreen(3, npcs.Npc22892.alias)
end

return Quest77256
