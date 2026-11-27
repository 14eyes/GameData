require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77276 = class("Quest77276", QuestActorProxy)
Quest77276.defaultAlias = "Quest77276"
local clientData
local this
local mainID
local actorAlias
local points

function Quest77276:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    points = clientData.Points
end

function Quest77276:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7727601"] = self.OnSubStart7727601,
        ["7727602"] = self.OnSubStart7727602,
        ["7727603"] = self.OnSubStart7727603,
        ["7727604"] = self.OnSubStart7727604
    }
end

function Quest77276:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7727601"] = self.OnSubFinish7727601,
        ["7727602"] = self.OnSubFinish7727602,
        ["7727603"] = self.OnSubFinish7727603,
        ["7727604"] = self.OnSubFinish7727604
    }
end

function Quest77276:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77276:Start()
    print("Start")
end

function Quest77276:OnDestroy()
    print("OnDestroy")
end

function Quest77276:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77276:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77276:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77276:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7727601Trigger", 77276)
end

function Quest77276:ActorDestroy(arg1, arg2)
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

function Quest77276:OnSubStart7727601(arg1)
    print("OnSubStart7727601")
    actorMgr:CreateActorWithPos("Q7727601Trigger", "Actor/Gadget/Q7727601Trigger", 70900002, 0, points._Q7727601TriggerPoint_.pos, points._Q7727601TriggerPoint_.rot, true, false, 3, nil, 0, 77276)
end

function Quest77276:OnSubFinish7727601(arg1)
    print("OnSubFinish7727601")
    this:ActorDestroy("Q7727601Trigger", 77276)
end

function Quest77276:OnSubStart7727602(arg1)
    print("OnSubStart7727602")
end

function Quest77276:OnSubFinish7727602(arg1)
    print("OnSubFinish7727602")
end

function Quest77276:OnSubStart7727603(arg1)
    print("OnSubStart7727603")
end

function Quest77276:OnSubFinish7727603(arg1)
    print("OnSubFinish7727603")
end

function Quest77276:OnSubStart7727604(arg1)
    print("OnSubStart7727604")
end

function Quest77276:OnSubFinish7727604(arg1)
    print("OnSubFinish7727604")
end

return Quest77276
