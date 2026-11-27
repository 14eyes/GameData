require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77321 = class("Quest77321", QuestActorProxy)
Quest77321.defaultAlias = "Quest77321"
local clientData
local this
local mainID
local actorAlias
local datas
local points

function Quest77321:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    points = clientData.Points
end

function Quest77321:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7732101"] = self.OnSubStart7732101,
        ["7732103"] = self.OnSubStart7732103,
        ["7732102"] = self.OnSubStart7732102
    }
end

function Quest77321:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7732101"] = self.OnSubFinish7732101,
        ["7732103"] = self.OnSubFinish7732103,
        ["7732102"] = self.OnSubFinish7732102
    }
end

function Quest77321:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77321:Start()
    print("Start")
end

function Quest77321:OnDestroy()
    print("OnDestroy")
end

function Quest77321:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77321:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77321:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77321:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7732103igger", 77321)
end

function Quest77321:ActorDestroy(arg1, arg2)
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

function Quest77321:OnSubStart7732101(arg1)
    print("OnSubStart7732101")
end

function Quest77321:OnSubFinish7732101(arg1)
    print("OnSubFinish7732101")
end

function Quest77321:OnSubStart7732103(arg1)
    print("OnSubStart7732103")
    actorMgr:CreateActorWithPos("Q7732103igger", "Actor/Gadget/Q7732103igger", 70900002, 0, points._Q7732103iggerPoint_.pos, points._Q7732103iggerPoint_.rot, true, false, 3, nil, 0, 77321)
end

function Quest77321:OnSubFinish7732103(arg1)
    print("OnSubFinish7732103")
    this:ActorDestroy("Q7732103igger", 77321)
end

function Quest77321:OnSubStart7732102(arg1)
    print("OnSubStart7732102")
end

function Quest77321:OnSubFinish7732102(arg1)
    print("OnSubFinish7732102")
end

return Quest77321
