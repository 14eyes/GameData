require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77277 = class("Quest77277", QuestActorProxy)
Quest77277.defaultAlias = "Quest77277"
local clientData
local this
local mainID
local actorAlias
local points

function Quest77277:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    points = clientData.Points
end

function Quest77277:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7727701"] = self.OnSubStart7727701,
        ["7727702"] = self.OnSubStart7727702,
        ["7727703"] = self.OnSubStart7727703,
        ["7727704"] = self.OnSubStart7727704
    }
end

function Quest77277:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7727701"] = self.OnSubFinish7727701,
        ["7727702"] = self.OnSubFinish7727702,
        ["7727703"] = self.OnSubFinish7727703,
        ["7727704"] = self.OnSubFinish7727704
    }
end

function Quest77277:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77277:Start()
    print("Start")
end

function Quest77277:OnDestroy()
    print("OnDestroy")
end

function Quest77277:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77277:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77277:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77277:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7727701Trigger", 77277)
end

function Quest77277:ActorDestroy(arg1, arg2)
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

function Quest77277:OnSubStart7727701(arg1)
    print("OnSubStart7727701")
    actorMgr:CreateActorWithPos("Q7727701Trigger", "Actor/Gadget/Q7727701Trigger", 70900002, 0, points._Q7727701TriggerPoint_.pos, points._Q7727701TriggerPoint_.rot, true, false, 3, nil, 0, 77277)
end

function Quest77277:OnSubFinish7727701(arg1)
    print("OnSubFinish7727701")
    this:ActorDestroy("Q7727701Trigger", 77277)
end

function Quest77277:OnSubStart7727702(arg1)
    print("OnSubStart7727702")
end

function Quest77277:OnSubFinish7727702(arg1)
    print("OnSubFinish7727702")
end

function Quest77277:OnSubStart7727703(arg1)
    print("OnSubStart7727703")
end

function Quest77277:OnSubFinish7727703(arg1)
    print("OnSubFinish7727703")
end

function Quest77277:OnSubStart7727704(arg1)
    print("OnSubStart7727704")
end

function Quest77277:OnSubFinish7727704(arg1)
    print("OnSubFinish7727704")
end

return Quest77277
