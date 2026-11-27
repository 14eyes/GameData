require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77157 = class("Quest77157", QuestActorProxy)
Quest77157.defaultAlias = "Quest77157"
local clientData
local this
local mainID
local actorAlias
local points

function Quest77157:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    points = clientData.Points
end

function Quest77157:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7715703"] = self.OnSubStart7715703,
        ["7715701"] = self.OnSubStart7715701,
        ["7715702"] = self.OnSubStart7715702,
        ["7715704"] = self.OnSubStart7715704,
        ["7715705"] = self.OnSubStart7715705,
        ["7715706"] = self.OnSubStart7715706,
        ["7715707"] = self.OnSubStart7715707
    }
end

function Quest77157:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7715703"] = self.OnSubFinish7715703,
        ["7715701"] = self.OnSubFinish7715701,
        ["7715702"] = self.OnSubFinish7715702,
        ["7715704"] = self.OnSubFinish7715704,
        ["7715705"] = self.OnSubFinish7715705,
        ["7715706"] = self.OnSubFinish7715706,
        ["7715707"] = self.OnSubFinish7715707
    }
end

function Quest77157:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7715702"] = self.OnSubFailed7715702}
end

function Quest77157:Start()
    print("Start")
end

function Quest77157:OnDestroy()
    print("OnDestroy")
end

function Quest77157:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77157:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77157:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77157:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7715701Trigger", 77157)
    this:ActorDestroy("Q7715704Trigger", 77157)
    this:ActorDestroy("Q7715706Trigger", 77157)
end

function Quest77157:ActorDestroy(arg1, arg2)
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

function Quest77157:OnSubStart7715703(arg1)
    print("OnSubStart7715703")
end

function Quest77157:OnSubFinish7715703(arg1)
    print("OnSubFinish7715703")
end

function Quest77157:OnSubStart7715701(arg1)
    print("OnSubStart7715701")
    actorMgr:CreateActorWithPos("Q7715701Trigger", "Actor/Gadget/Q7715701Trigger", 70900002, 0, points.Q7715701Trigger.pos, points.Q7715701Trigger.rot, true, false, 3, nil, 0, 77157)
end

function Quest77157:OnSubFinish7715701(arg1)
    print("OnSubFinish7715701")
    this:SetNavigationByMainId(77157, true)
end

function Quest77157:OnSubStart7715702(arg1)
    print("OnSubStart7715702")
end

function Quest77157:OnSubFinish7715702(arg1)
    print("OnSubFinish7715702")
end

function Quest77157:OnSubFailed7715702(arg1)
    print("OnSubFailed7715702")
    this:RecycleAllRes()
end

function Quest77157:OnSubStart7715704(arg1)
    print("OnSubStart7715704")
    actorMgr:CreateActorWithPos("Q7715704Trigger", "Actor/Gadget/Q7715704Trigger", 70900002, 0, points.Q7715704Trigger.pos, points.Q7715704Trigger.rot, true, false, 3, nil, 0, 77157)
end

function Quest77157:OnSubFinish7715704(arg1)
    print("OnSubFinish7715704")
end

function Quest77157:OnSubStart7715705(arg1)
    print("OnSubStart7715705")
end

function Quest77157:OnSubFinish7715705(arg1)
    print("OnSubFinish7715705")
end

function Quest77157:OnSubStart7715706(arg1)
    print("OnSubStart7715706")
    actorMgr:CreateActorWithPos("Q7715706Trigger", "Actor/Gadget/Q7715706Trigger", 70900002, 0, points.Q7715706Trigger.pos, points.Q7715706Trigger.rot, true, false, 3, nil, 0, 77157)
end

function Quest77157:OnSubFinish7715706(arg1)
    print("OnSubFinish7715706")
end

function Quest77157:OnSubStart7715707(arg1)
    print("OnSubStart7715707")
end

function Quest77157:OnSubFinish7715707(arg1)
    print("OnSubFinish7715707")
end

return Quest77157
