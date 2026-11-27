require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77229 = class("Quest77229", QuestActorProxy)
Quest77229.defaultAlias = "Quest77229"
local clientData
local this
local mainID
local actorAlias
local npcs
local points

function Quest77229:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77229:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7722901"] = self.OnSubStart7722901,
        ["7722902"] = self.OnSubStart7722902,
        ["7722903"] = self.OnSubStart7722903,
        ["7722904"] = self.OnSubStart7722904,
        ["7722905"] = self.OnSubStart7722905,
        ["7722906"] = self.OnSubStart7722906
    }
end

function Quest77229:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7722901"] = self.OnSubFinish7722901,
        ["7722902"] = self.OnSubFinish7722902,
        ["7722903"] = self.OnSubFinish7722903,
        ["7722904"] = self.OnSubFinish7722904,
        ["7722905"] = self.OnSubFinish7722905,
        ["7722906"] = self.OnSubFinish7722906
    }
end

function Quest77229:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77229:Start()
    print("Start")
end

function Quest77229:OnDestroy()
    print("OnDestroy")
end

function Quest77229:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77229:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77229:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77229:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7722904Trigger", 77229)
end

function Quest77229:ActorDestroy(arg1, arg2)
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

function Quest77229:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77229:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77229:NpcCreateWithNpcTriggerAndBlackscreen(arg1, arg2, arg3, arg4, arg5)
    this:CreateQuestNpcWithTriggerBlack("Q" .. arg1 .. "N" .. arg5 .. "Trigger", arg1, arg5, arg2, arg3, arg4, 2)
end

function Quest77229:OnSubStart7722901(arg1)
    print("OnSubStart7722901")
    this:CreateQuestNpc(arg1, npcs.Npc22936.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22936.alias, 77229):DoFreeStyle(1190, true, nil, true, true, false, false)
end

function Quest77229:OnSubFinish7722901(arg1)
    print("OnSubFinish7722901")
    this:NpcDestroyImmediately(3, npcs.Npc22936.alias)
    this:SetNavigationByMainId(77229, true)
end

function Quest77229:OnSubStart7722902(arg1)
    print("OnSubStart7722902")
end

function Quest77229:OnSubFinish7722902(arg1)
    print("OnSubFinish7722902")
end

function Quest77229:OnSubStart7722903(arg1)
    print("OnSubStart7722903")
    this:NpcCreateWithNpcTrigger(npcs.Npc22937.id, 0, 10, 7722903)
end

function Quest77229:OnSubFinish7722903(arg1)
    print("OnSubFinish7722903")
    this:NpcDestroyImmediately(3, npcs.Npc22937.alias)
end

function Quest77229:OnSubStart7722904(arg1)
    print("OnSubStart7722904")
end

function Quest77229:OnSubFinish7722904(arg1)
    print("OnSubFinish7722904")
end

function Quest77229:OnSubStart7722905(arg1)
    print("OnSubStart7722905")
    actorMgr:CreateActorWithPos("Q7722904Trigger", "Actor/Gadget/Q7722904Trigger", 70900002, 0, points._Q7722904TriggerPoint_.pos, points._Q7722904TriggerPoint_.rot, true, false, 3, nil, 0, 77229)
end

function Quest77229:OnSubFinish7722905(arg1)
    print("OnSubFinish7722905")
end

function Quest77229:OnSubStart7722906(arg1)
    print("OnSubStart7722906")
    this:NpcCreateWithNpcTriggerAndBlackscreen(7722906, 0, 15, 0, npcs.Npc22937.id)
end

function Quest77229:OnSubFinish7722906(arg1)
    print("OnSubFinish7722906")
    this:NpcDestroyImmediately(3, npcs.Npc22937.alias)
end

return Quest77229
