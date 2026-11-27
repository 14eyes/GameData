require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77273 = class("Quest77273", QuestActorProxy)
Quest77273.defaultAlias = "Quest77273"
local clientData
local this
local mainID
local actorAlias
local points

function Quest77273:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    points = clientData.Points
end

function Quest77273:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7727301"] = self.OnSubStart7727301,
        ["7727302"] = self.OnSubStart7727302,
        ["7727303"] = self.OnSubStart7727303,
        ["7727304"] = self.OnSubStart7727304
    }
end

function Quest77273:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7727301"] = self.OnSubFinish7727301,
        ["7727302"] = self.OnSubFinish7727302,
        ["7727303"] = self.OnSubFinish7727303,
        ["7727304"] = self.OnSubFinish7727304
    }
end

function Quest77273:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77273:Start()
    print("Start")
end

function Quest77273:OnDestroy()
    print("OnDestroy")
end

function Quest77273:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77273:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77273:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77273:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7727301Trigger", 77273)
end

function Quest77273:ActorDestroy(arg1, arg2)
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

function Quest77273:OnSubStart7727301(arg1)
    print("OnSubStart7727301")
    actorMgr:CreateActorWithPos("Q7727301Trigger", "Actor/Gadget/Q7727301Trigger", 70900002, 0, points._Q7727301TriggerPoint_.pos, points._Q7727301TriggerPoint_.rot, true, false, 3, nil, 0, 77273)
end

function Quest77273:OnSubFinish7727301(arg1)
    print("OnSubFinish7727301")
    this:ActorDestroy("Q7727301Trigger", 77273)
end

function Quest77273:OnSubStart7727302(arg1)
    print("OnSubStart7727302")
end

function Quest77273:OnSubFinish7727302(arg1)
    print("OnSubFinish7727302")
end

function Quest77273:OnSubStart7727303(arg1)
    print("OnSubStart7727303")
end

function Quest77273:OnSubFinish7727303(arg1)
    print("OnSubFinish7727303")
end

function Quest77273:OnSubStart7727304(arg1)
    print("OnSubStart7727304")
end

function Quest77273:OnSubFinish7727304(arg1)
    print("OnSubFinish7727304")
end

return Quest77273
