require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77304 = class("Quest77304", QuestActorProxy)
Quest77304.defaultAlias = "Quest77304"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77304:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77304:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7730401"] = self.OnSubStart7730401,
        ["7730408"] = self.OnSubStart7730408,
        ["7730414"] = self.OnSubStart7730414,
        ["7730402"] = self.OnSubStart7730402,
        ["7730416"] = self.OnSubStart7730416,
        ["7730403"] = self.OnSubStart7730403,
        ["7730409"] = self.OnSubStart7730409,
        ["7730418"] = self.OnSubStart7730418,
        ["7730415"] = self.OnSubStart7730415,
        ["7730404"] = self.OnSubStart7730404,
        ["7730417"] = self.OnSubStart7730417,
        ["7730405"] = self.OnSubStart7730405,
        ["7730410"] = self.OnSubStart7730410,
        ["7730411"] = self.OnSubStart7730411,
        ["7730412"] = self.OnSubStart7730412,
        ["7730413"] = self.OnSubStart7730413,
        ["7730406"] = self.OnSubStart7730406,
        ["7730407"] = self.OnSubStart7730407
    }
end

function Quest77304:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7730401"] = self.OnSubFinish7730401,
        ["7730408"] = self.OnSubFinish7730408,
        ["7730414"] = self.OnSubFinish7730414,
        ["7730402"] = self.OnSubFinish7730402,
        ["7730416"] = self.OnSubFinish7730416,
        ["7730403"] = self.OnSubFinish7730403,
        ["7730409"] = self.OnSubFinish7730409,
        ["7730418"] = self.OnSubFinish7730418,
        ["7730415"] = self.OnSubFinish7730415,
        ["7730404"] = self.OnSubFinish7730404,
        ["7730417"] = self.OnSubFinish7730417,
        ["7730405"] = self.OnSubFinish7730405,
        ["7730410"] = self.OnSubFinish7730410,
        ["7730411"] = self.OnSubFinish7730411,
        ["7730412"] = self.OnSubFinish7730412,
        ["7730413"] = self.OnSubFinish7730413,
        ["7730406"] = self.OnSubFinish7730406,
        ["7730407"] = self.OnSubFinish7730407
    }
end

function Quest77304:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7730406"] = self.OnSubFailed7730406}
end

function Quest77304:Start()
    print("Start")
end

function Quest77304:OnDestroy()
    print("OnDestroy")
end

function Quest77304:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77304:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77304:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77304:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q77304FinishTrigger", 77304)
    this:ActorDestroy("Q7730410Trigger", 77304)
end

function Quest77304:InvokeOnInteraction(arg1)
    print("InvokeOnInteraction")
    if arg1 == 7730403 then
        actorUtils.FinishQuestID(false, 7730401)
    end

    if arg1 == 7730405 then
        actorUtils.FinishQuestID(false, 7730401)
        actorUtils.FinishQuestID(false, 7730408)
    end

    if arg1 == 7730410 then
        actorUtils.FinishQuestID(false, 7730403)
    end

    if arg1 == 7730411 then
        actorUtils.FinishQuestID(false, 7730403)
        actorUtils.FinishQuestID(false, 7730409)
    end
end

function Quest77304:ActorDestroy(arg1, arg2)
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

function Quest77304:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77304:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77304:OnSubStart7730401(arg1)
    print("OnSubStart7730401")
    this:CreateQuestNpc(arg1, npcs.Npc3753.id, 0, false, 0)
end

function Quest77304:OnSubFinish7730401(arg1)
    print("OnSubFinish7730401")
end

function Quest77304:OnSubStart7730408(arg1)
    print("OnSubStart7730408")
    this:CreateQuestNpc(arg1, npcs.Npc3753.id, 0, false, 0)
end

function Quest77304:OnSubFinish7730408(arg1)
    print("OnSubFinish7730408")
end

function Quest77304:OnSubStart7730414(arg1)
    print("OnSubStart7730414")
end

function Quest77304:OnSubFinish7730414(arg1)
    print("OnSubFinish7730414")
end

function Quest77304:OnSubStart7730402(arg1)
    print("OnSubStart7730402")
    this:CreateQuestNpc(arg1, npcs.Npc3753.id, 0, false, 0)
end

function Quest77304:OnSubFinish7730402(arg1)
    print("OnSubFinish7730402")
end

function Quest77304:OnSubStart7730416(arg1)
    print("OnSubStart7730416")
end

function Quest77304:OnSubFinish7730416(arg1)
    print("OnSubFinish7730416")
end

function Quest77304:OnSubStart7730403(arg1)
    print("OnSubStart7730403")
    this:CreateQuestNpc(arg1, npcs.Npc3753.id, 0, false, 0)
end

function Quest77304:OnSubFinish7730403(arg1)
    print("OnSubFinish7730403")
end

function Quest77304:OnSubStart7730409(arg1)
    print("OnSubStart7730409")
    this:CreateQuestNpc(arg1, npcs.Npc3753.id, 0, false, 0)
end

function Quest77304:OnSubFinish7730409(arg1)
    print("OnSubFinish7730409")
end

function Quest77304:OnSubStart7730418(arg1)
    print("OnSubStart7730418")
end

function Quest77304:OnSubFinish7730418(arg1)
    print("OnSubFinish7730418")
end

function Quest77304:OnSubStart7730415(arg1)
    print("OnSubStart7730415")
end

function Quest77304:OnSubFinish7730415(arg1)
    print("OnSubFinish7730415")
end

function Quest77304:OnSubStart7730404(arg1)
    print("OnSubStart7730404")
    this:CreateQuestNpc(arg1, npcs.Npc3753.id, 0, false, 0)
end

function Quest77304:OnSubFinish7730404(arg1)
    print("OnSubFinish7730404")
end

function Quest77304:OnSubStart7730417(arg1)
    print("OnSubStart7730417")
end

function Quest77304:OnSubFinish7730417(arg1)
    print("OnSubFinish7730417")
end

function Quest77304:OnSubStart7730405(arg1)
    print("OnSubStart7730405")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7730405, 0, 15, 1, npcs.Npc3753.id)
end

function Quest77304:OnSubFinish7730405(arg1)
    print("OnSubFinish7730405")
    this:NotifyTo(npcs.Npc3753.alias, 1, true)
    this:NpcDestroyImmediately(3, npcs.Npc3753.alias)
    this:GetQuestNpcActor(npcs.Npc3753.alias, 77304):HideSelf()
end

function Quest77304:OnSubStart7730410(arg1)
    print("OnSubStart7730410")
    actorMgr:CreateActorWithPos("Q7730410Trigger", "Actor/Gadget/Q7730410Trigger", 70900002, 0, points._Q7730410TriggerPoint_.pos, points._Q7730410TriggerPoint_.rot, true, false, 3, nil, 0, 77304)
    this:GetQuestNpcActor(npcs.Npc3753.alias, 77304):HideSelf()
end

function Quest77304:OnSubFinish7730410(arg1)
    print("OnSubFinish7730410")
    this:ActorDestroy("Q7730410Trigger", 77304)
end

function Quest77304:OnSubStart7730411(arg1)
    print("OnSubStart7730411")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7730411, 0, 5, 1, npcs.Paimon.id)
    this:GetQuestNpcActor(npcs.Npc3753.alias, 77304):HideSelf()
end

function Quest77304:OnSubFinish7730411(arg1)
    print("OnSubFinish7730411")
    this:NpcDestroyImmediately(3, npcs.Paimon.alias)
end

function Quest77304:OnSubStart7730412(arg1)
    print("OnSubStart7730412")
    this:GetQuestNpcActor(npcs.Npc3753.alias, 77304):HideSelf()
end

function Quest77304:OnSubFinish7730412(arg1)
    print("OnSubFinish7730412")
end

function Quest77304:OnSubStart7730413(arg1)
    print("OnSubStart7730413")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7730413, 0, 8, 1, npcs.Npc3753.id)
    this:GetQuestNpcActor(npcs.Npc3753.alias, 77304):HideSelf()
end

function Quest77304:OnSubFinish7730413(arg1)
    print("OnSubFinish7730413")
    this:NpcDestroyImmediately(3, npcs.Npc3753.alias)
end

function Quest77304:OnSubStart7730406(arg1)
    print("OnSubStart7730406")
end

function Quest77304:OnSubFinish7730406(arg1)
    print("OnSubFinish7730406")
end

function Quest77304:OnSubFailed7730406(arg1)
    print("OnSubFailed7730406")
    this:RecycleAllRes()
end

function Quest77304:OnSubStart7730407(arg1)
    print("OnSubStart7730407")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7730407, 0, 10, 2, npcs.Npc3753.id)
end

function Quest77304:OnSubFinish7730407(arg1)
    print("OnSubFinish7730407")
    this:LightNotifyTo(npcs.Npc3753.alias, 0, true)
    actorMgr:CreateActorWithPos("Q77304FinishTrigger", "Actor/Gadget/Q77304FinishTrigger", 70900002, 0, points._Q77304FinishTriggerPoint_.pos, points._Q77304FinishTriggerPoint_.rot, true, false, 3, nil, 0, 77304)
    if this:GetQuestGlobalVar(7701501) == 1 then
        this:QuestNarratorTask(datas.NarratorEnd, nil)
    end
end

return Quest77304
