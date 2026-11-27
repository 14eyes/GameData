require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77274 = class("Quest77274", QuestActorProxy)
Quest77274.defaultAlias = "Quest77274"
local clientData
local this
local mainID
local actorAlias
local points

function Quest77274:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    points = clientData.Points
end

function Quest77274:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7727401"] = self.OnSubStart7727401,
        ["7727402"] = self.OnSubStart7727402,
        ["7727403"] = self.OnSubStart7727403,
        ["7727404"] = self.OnSubStart7727404
    }
end

function Quest77274:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7727401"] = self.OnSubFinish7727401,
        ["7727402"] = self.OnSubFinish7727402,
        ["7727403"] = self.OnSubFinish7727403,
        ["7727404"] = self.OnSubFinish7727404
    }
end

function Quest77274:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77274:Start()
    print("Start")
end

function Quest77274:OnDestroy()
    print("OnDestroy")
end

function Quest77274:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77274:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77274:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77274:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7727401Trigger", 77274)
end

function Quest77274:ActorDestroy(arg1, arg2)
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

function Quest77274:OnSubStart7727401(arg1)
    print("OnSubStart7727401")
    actorMgr:CreateActorWithPos("Q7727401Trigger", "Actor/Gadget/Q7727401Trigger", 70900002, 0, points._Q7727401TriggerPoint_.pos, points._Q7727401TriggerPoint_.rot, true, false, 3, nil, 0, 77274)
end

function Quest77274:OnSubFinish7727401(arg1)
    print("OnSubFinish7727401")
    this:ActorDestroy("Q7727401Trigger", 77274)
end

function Quest77274:OnSubStart7727402(arg1)
    print("OnSubStart7727402")
end

function Quest77274:OnSubFinish7727402(arg1)
    print("OnSubFinish7727402")
end

function Quest77274:OnSubStart7727403(arg1)
    print("OnSubStart7727403")
end

function Quest77274:OnSubFinish7727403(arg1)
    print("OnSubFinish7727403")
end

function Quest77274:OnSubStart7727404(arg1)
    print("OnSubStart7727404")
end

function Quest77274:OnSubFinish7727404(arg1)
    print("OnSubFinish7727404")
end

return Quest77274
