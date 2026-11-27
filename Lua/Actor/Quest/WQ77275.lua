require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77275 = class("Quest77275", QuestActorProxy)
Quest77275.defaultAlias = "Quest77275"
local clientData
local this
local mainID
local actorAlias
local points

function Quest77275:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    points = clientData.Points
end

function Quest77275:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7727501"] = self.OnSubStart7727501,
        ["7727502"] = self.OnSubStart7727502,
        ["7727503"] = self.OnSubStart7727503,
        ["7727504"] = self.OnSubStart7727504
    }
end

function Quest77275:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7727501"] = self.OnSubFinish7727501,
        ["7727502"] = self.OnSubFinish7727502,
        ["7727503"] = self.OnSubFinish7727503,
        ["7727504"] = self.OnSubFinish7727504
    }
end

function Quest77275:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77275:Start()
    print("Start")
end

function Quest77275:OnDestroy()
    print("OnDestroy")
end

function Quest77275:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77275:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77275:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77275:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7727501Trigger", 77275)
end

function Quest77275:ActorDestroy(arg1, arg2)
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

function Quest77275:OnSubStart7727501(arg1)
    print("OnSubStart7727501")
    actorMgr:CreateActorWithPos("Q7727501Trigger", "Actor/Gadget/Q7727501Trigger", 70900002, 0, points._Q7727501TriggerPoint_.pos, points._Q7727501TriggerPoint_.rot, true, false, 3, nil, 0, 77275)
end

function Quest77275:OnSubFinish7727501(arg1)
    print("OnSubFinish7727501")
    this:ActorDestroy("Q7727501Trigger", 77275)
end

function Quest77275:OnSubStart7727502(arg1)
    print("OnSubStart7727502")
end

function Quest77275:OnSubFinish7727502(arg1)
    print("OnSubFinish7727502")
end

function Quest77275:OnSubStart7727503(arg1)
    print("OnSubStart7727503")
end

function Quest77275:OnSubFinish7727503(arg1)
    print("OnSubFinish7727503")
end

function Quest77275:OnSubStart7727504(arg1)
    print("OnSubStart7727504")
end

function Quest77275:OnSubFinish7727504(arg1)
    print("OnSubFinish7727504")
end

return Quest77275
