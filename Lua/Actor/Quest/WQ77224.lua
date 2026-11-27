require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77224 = class("Quest77224", QuestActorProxy)
Quest77224.defaultAlias = "Quest77224"
local clientData
local this
local mainID
local actorAlias
local points

function Quest77224:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    points = clientData.Points
end

function Quest77224:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7722401"] = self.OnSubStart7722401,
        ["7722404"] = self.OnSubStart7722404,
        ["7722402"] = self.OnSubStart7722402,
        ["7722403"] = self.OnSubStart7722403
    }
end

function Quest77224:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7722401"] = self.OnSubFinish7722401,
        ["7722404"] = self.OnSubFinish7722404,
        ["7722402"] = self.OnSubFinish7722402,
        ["7722403"] = self.OnSubFinish7722403
    }
end

function Quest77224:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77224:Start()
    print("Start")
end

function Quest77224:OnDestroy()
    print("OnDestroy")
end

function Quest77224:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77224:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77224:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77224:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q77224Trigger", 77224)
end

function Quest77224:ActorDestroy(arg1, arg2)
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

function Quest77224:OnSubStart7722401(arg1)
    print("OnSubStart7722401")
    actorUtils.FinishQuestID(false, 7722401)
    this:DisableMainPageByQuest(false, "RealDisableAll")
end

function Quest77224:OnSubFinish7722401(arg1)
    print("OnSubFinish7722401")
    this:DisableMainPageByQuest(true, "RealDisableAll")
end

function Quest77224:OnSubStart7722404(arg1)
    print("OnSubStart7722404")
end

function Quest77224:OnSubFinish7722404(arg1)
    print("OnSubFinish7722404")
    this:DisableMainPageByQuest(false, "RealDisableAll")
end

function Quest77224:OnSubStart7722402(arg1)
    print("OnSubStart7722402")
    actorMgr:CreateActorWithPos("Q77224Trigger", "Actor/Gadget/Q77224Trigger", 70900002, 0, points._Q77224TriggerPoint_.pos, points._Q77224TriggerPoint_.rot, true, false, 3, nil, 0, 77224)
end

function Quest77224:OnSubFinish7722402(arg1)
    print("OnSubFinish7722402")
end

function Quest77224:OnSubStart7722403(arg1)
    print("OnSubStart7722403")
end

function Quest77224:OnSubFinish7722403(arg1)
    print("OnSubFinish7722403")
end

return Quest77224
