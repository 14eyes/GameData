require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77179 = class("Quest77179", QuestActorProxy)
Quest77179.defaultAlias = "Quest77179"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs
local points

function Quest77179:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77179:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7717901"] = self.OnSubStart7717901,
        ["7717903"] = self.OnSubStart7717903,
        ["7717902"] = self.OnSubStart7717902
    }
end

function Quest77179:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7717901"] = self.OnSubFinish7717901,
        ["7717903"] = self.OnSubFinish7717903,
        ["7717902"] = self.OnSubFinish7717902
    }
end

function Quest77179:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77179:Start()
    print("Start")
end

function Quest77179:OnDestroy()
    print("OnDestroy")
end

function Quest77179:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77179:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77179:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77179:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ClearNarratorTask()
    this:ActorDestroy("Q7717901Trigger", 77179)
end

function Quest77179:ActorDestroy(arg1, arg2)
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

function Quest77179:NpcDestroyWithDither(arg1, arg2)
    this:GetQuestNpcActor(arg2, 0):DestroyWithDitherEx(1)
    this:CallDelay(1, function(arg1_2)
        this:DestroyQuestNpcActor(arg2, arg1)
    end)
end

function Quest77179:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest77179:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    this:CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Quest77179:OnSubStart7717901(arg1)
    print("OnSubStart7717901")
    actorMgr:CreateActorWithPos("Q7717901Trigger", "Actor/Gadget/Q7717901Trigger", 70900002, 0, points._Q7717901TriggerPoint_.pos, points._Q7717901TriggerPoint_.rot, true, false, 3, nil, 0, 77179)
end

function Quest77179:OnSubFinish7717901(arg1)
    print("OnSubFinish7717901")
    this:SetNavigationByMainId(77179, true)
    this:QuestNarratorTask(datas.NarratorWithId_77179011, nil)
end

function Quest77179:OnSubStart7717903(arg1)
    print("OnSubStart7717903")
end

function Quest77179:OnSubFinish7717903(arg1)
    print("OnSubFinish7717903")
end

function Quest77179:OnSubStart7717902(arg1)
    print("OnSubStart7717902")
    this:CreateQuestNpc(arg1, npcs.Npc22757.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc22757.alias, 77179):DoFreeStyle(1070, true, nil, true, true, false, false)
    this:NpcCreateWithNpcTrigger(npcs.Npc22758.id, 0, 1.5, 7717902)
    this:GetQuestNpcActor(npcs.Npc22758.alias, 77179):DoFreeStyle(1070, true, nil, true, true, false, false)
end

function Quest77179:OnSubFinish7717902(arg1)
    print("OnSubFinish7717902")
    this:NpcDestroyWithDither(3, npcs.Npc22757.alias)
    this:NpcDestroyImmediately(3, npcs.Npc22758.alias)
end

return Quest77179
