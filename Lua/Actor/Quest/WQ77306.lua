require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77306 = class("Quest77306", QuestActorProxy)
Quest77306.defaultAlias = "Quest77306"
local clientData
local this
local mainID
local actorAlias
local npcs
local points

function Quest77306:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77306:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7730601"] = self.OnSubStart7730601, ["7730602"] = self.OnSubStart7730602}
end

function Quest77306:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7730601"] = self.OnSubFinish7730601, ["7730602"] = self.OnSubFinish7730602}
end

function Quest77306:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7730601"] = self.OnSubFailed7730601, ["7730602"] = self.OnSubFailed7730602}
end

function Quest77306:Start()
    print("Start")
end

function Quest77306:OnDestroy()
    print("OnDestroy")
end

function Quest77306:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77306:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77306:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77306:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7730601Trigger", 77306)
end

function Quest77306:ActorDestroy(arg1, arg2)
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

function Quest77306:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77306:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77306:OnSubStart7730601(arg1)
    print("OnSubStart7730601")
    this:NpcCreateWithNpcTrigger(npcs.Npc22922.id, 0, 15, 7730601)
    this:CreateQuestNpc(arg1, npcs.Npc22787.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7730601Trigger", "Actor/Gadget/Q7730601Trigger", 70900002, 0, points.Q7730601Trigger.pos, points.Q7730601Trigger.rot, true, false, 3, nil, 0, 77306)
end

function Quest77306:OnSubFinish7730601(arg1)
    print("OnSubFinish7730601")
    this:NpcDestroyImmediately(3, npcs.Npc22922.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22787.alias)
end

function Quest77306:OnSubFailed7730601(arg1)
    print("OnSubFailed7730601")
    this:RecycleAllRes()
end

function Quest77306:OnSubStart7730602(arg1)
    print("OnSubStart7730602")
    this:TransmitPlayerByQuestId(7730602, 1, nil, function(arg1)
        this:SetQuestVarByMainId(1, 1)
    end, nil)
end

function Quest77306:OnSubFinish7730602(arg1)
    print("OnSubFinish7730602")
end

function Quest77306:OnSubFailed7730602(arg1)
    print("OnSubFailed7730602")
    this:RecycleAllRes()
end

return Quest77306
