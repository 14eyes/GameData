require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7039 = class("Quest7039", QuestActorProxy)
Quest7039.defaultAlias = "Quest7039"
local clientData
local this
local mainID
local actorAlias
local datas
local points

function Quest7039:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    points = clientData.Points
end

function Quest7039:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["703901"] = self.OnSubStart703901,
        ["703904"] = self.OnSubStart703904,
        ["703905"] = self.OnSubStart703905,
        ["703906"] = self.OnSubStart703906,
        ["703902"] = self.OnSubStart703902,
        ["703903"] = self.OnSubStart703903
    }
end

function Quest7039:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["703901"] = self.OnSubFinish703901,
        ["703904"] = self.OnSubFinish703904,
        ["703905"] = self.OnSubFinish703905,
        ["703906"] = self.OnSubFinish703906,
        ["703902"] = self.OnSubFinish703902,
        ["703903"] = self.OnSubFinish703903
    }
end

function Quest7039:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["703902"] = self.OnSubFailed703902}
end

function Quest7039:Start()
    print("Start")
end

function Quest7039:OnDestroy()
    print("OnDestroy")
end

function Quest7039:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest7039:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest7039:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest7039:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q703902_TriggerInReturn", 7039)
    this:ActorDestroy("Q703902_TriggerInReturn02", 7039)
    this:ActorDestroy("Q703902_TriggerInReturn03", 7039)
end

function Quest7039:ActorDestroy(arg1, arg2)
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

function Quest7039:OnSubStart703901(arg1)
    print("OnSubStart703901")
    actorUtils.FinishQuestWithParam({false}, {703901})
end

function Quest7039:OnSubFinish703901(arg1)
    print("OnSubFinish703901")
end

function Quest7039:OnSubStart703904(arg1)
    print("OnSubStart703904")
    actorUtils.FinishQuestWithParam({false}, {703904})
end

function Quest7039:OnSubFinish703904(arg1)
    print("OnSubFinish703904")
end

function Quest7039:OnSubStart703905(arg1)
    print("OnSubStart703905")
    actorUtils.FinishQuestWithParam({false}, {703905})
end

function Quest7039:OnSubFinish703905(arg1)
    print("OnSubFinish703905")
end

function Quest7039:OnSubStart703906(arg1)
    print("OnSubStart703906")
end

function Quest7039:OnSubFinish703906(arg1)
    print("OnSubFinish703906")
end

function Quest7039:OnSubStart703902(arg1)
    print("OnSubStart703902")
    actorMgr:CreateActorWithPos("Q703902_TriggerInReturn", "Actor/Gadget/Q703902_TriggerInReturn", 70900002, 0, points._Q703902_TriggerInReturnPoint_.pos, points._Q703902_TriggerInReturnPoint_.rot, true, false, 20374, nil, 0, 7039)
    actorMgr:CreateActorWithPos("Q703902_TriggerInReturn02", "Actor/Gadget/Q703902_TriggerInReturn02", 70900002, 0, points._Q703902_TriggerInReturn02Point_.pos, points._Q703902_TriggerInReturn02Point_.rot, true, false, 20374, nil, 0, 7039)
    actorMgr:CreateActorWithPos("Q703902_TriggerInReturn03", "Actor/Gadget/Q703902_TriggerInReturn03", 70900002, 0, points._Q703902_TriggerInReturn03Point_.pos, points._Q703902_TriggerInReturn03Point_.rot, true, false, 20374, nil, 0, 7039)
end

function Quest7039:OnSubFinish703902(arg1)
    print("OnSubFinish703902")
    this:ActorDestroy("Q703902_TriggerInReturn", 7039)
    this:ActorDestroy("Q703902_TriggerInReturn02", 7039)
    this:ActorDestroy("Q703902_TriggerInReturn03", 7039)
end

function Quest7039:OnSubFailed703902(arg1)
    print("OnSubFailed703902")
    this:RecycleAllRes()
    this:ActorDestroy("Q703902_TriggerInReturn", 7039)
    this:ActorDestroy("Q703902_TriggerInReturn02", 7039)
    this:ActorDestroy("Q703902_TriggerInReturn03", 7039)
end

function Quest7039:OnSubStart703903(arg1)
    print("OnSubStart703903")
    actorUtils.FinishQuestWithParam({false}, {703903})
end

function Quest7039:OnSubFinish703903(arg1)
    print("OnSubFinish703903")
end

return Quest7039
