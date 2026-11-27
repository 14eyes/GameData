require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77117 = class("Quest77117", QuestActorProxy)
Quest77117.defaultAlias = "Quest77117"
local clientData
local this
local mainID
local actorAlias
local npcs
local points

function Quest77117:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
    points = clientData.Points
end

function Quest77117:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7711701"] = self.OnSubStart7711701,
        ["7711702"] = self.OnSubStart7711702,
        ["7711703"] = self.OnSubStart7711703,
        ["7711704"] = self.OnSubStart7711704,
        ["7711705"] = self.OnSubStart7711705,
        ["7711706"] = self.OnSubStart7711706,
        ["7711707"] = self.OnSubStart7711707,
        ["7711708"] = self.OnSubStart7711708,
        ["7711709"] = self.OnSubStart7711709,
        ["7711710"] = self.OnSubStart7711710,
        ["7711711"] = self.OnSubStart7711711,
        ["7711712"] = self.OnSubStart7711712,
        ["7711713"] = self.OnSubStart7711713,
        ["7711714"] = self.OnSubStart7711714,
        ["7711715"] = self.OnSubStart7711715,
        ["7711716"] = self.OnSubStart7711716,
        ["7711717"] = self.OnSubStart7711717,
        ["7711718"] = self.OnSubStart7711718,
        ["7711719"] = self.OnSubStart7711719,
        ["7711720"] = self.OnSubStart7711720,
        ["7711721"] = self.OnSubStart7711721,
        ["7711722"] = self.OnSubStart7711722,
        ["7711723"] = self.OnSubStart7711723,
        ["7711724"] = self.OnSubStart7711724,
        ["7711725"] = self.OnSubStart7711725,
        ["7711726"] = self.OnSubStart7711726,
        ["7711727"] = self.OnSubStart7711727,
        ["7711728"] = self.OnSubStart7711728
    }
end

function Quest77117:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7711701"] = self.OnSubFinish7711701,
        ["7711702"] = self.OnSubFinish7711702,
        ["7711703"] = self.OnSubFinish7711703,
        ["7711704"] = self.OnSubFinish7711704,
        ["7711705"] = self.OnSubFinish7711705,
        ["7711706"] = self.OnSubFinish7711706,
        ["7711707"] = self.OnSubFinish7711707,
        ["7711708"] = self.OnSubFinish7711708,
        ["7711709"] = self.OnSubFinish7711709,
        ["7711710"] = self.OnSubFinish7711710,
        ["7711711"] = self.OnSubFinish7711711,
        ["7711712"] = self.OnSubFinish7711712,
        ["7711713"] = self.OnSubFinish7711713,
        ["7711714"] = self.OnSubFinish7711714,
        ["7711715"] = self.OnSubFinish7711715,
        ["7711716"] = self.OnSubFinish7711716,
        ["7711717"] = self.OnSubFinish7711717,
        ["7711718"] = self.OnSubFinish7711718,
        ["7711719"] = self.OnSubFinish7711719,
        ["7711720"] = self.OnSubFinish7711720,
        ["7711721"] = self.OnSubFinish7711721,
        ["7711722"] = self.OnSubFinish7711722,
        ["7711723"] = self.OnSubFinish7711723,
        ["7711724"] = self.OnSubFinish7711724,
        ["7711725"] = self.OnSubFinish7711725,
        ["7711726"] = self.OnSubFinish7711726,
        ["7711727"] = self.OnSubFinish7711727,
        ["7711728"] = self.OnSubFinish7711728
    }
end

function Quest77117:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest77117:Start()
    print("Start")
end

function Quest77117:OnDestroy()
    print("OnDestroy")
end

function Quest77117:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77117:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77117:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77117:OnMainPaused(arg1)
    print("OnMainPaused")
    this:ActorDestroy("Q7711701Trigger", nil)
    this:ActorDestroy("Q7711701Trigger", nil)
    this:ActorDestroy("Q7711701Trigger", nil)
    this:ActorDestroy("Q7711701Trigger", nil)
    this:ActorDestroy("Q7711701Trigger", nil)
    this:ActorDestroy("Q7711702Trigger", nil)
    this:ActorDestroy("Q7711708Trigger", nil)
    this:ActorDestroy("Q7711718Trigger", nil)
    this:ActorDestroy("Q7711724Trigger", nil)
end

function Quest77117:ActorDestroy(arg1, arg2)
    if arg2 == nil or arg2 == 0 then
        local actor = actorMgr:GetActor(arg1)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    else
        local str = arg1 .. tostring(questId)
        local actor = actorMgr:GetActor(str)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    end
end

function Quest77117:OnSubStart7711701(arg1)
    print("OnSubStart7711701")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
    actorMgr:CreateActorWithPos("Q7711701Trigger", "Actor/Gadget/Q7711701Trigger", 70900002, 0, points._Q7711701TriggerPoint_.pos, points._Q7711701TriggerPoint_.rot, true, false, 3, nil, 0, 77117)
    actorMgr:CreateActorWithPos("Q7711701Trigger", "Actor/Gadget/Q7711701Trigger", 70900002, 0, points._Q7711701TriggerPoint_.pos, points._Q7711701TriggerPoint_.rot, true, false, 3, nil, 0, 77117)
    actorMgr:CreateActorWithPos("Q7711701Trigger", "Actor/Gadget/Q7711701Trigger", 70900002, 0, points._Q7711701TriggerPoint_.pos, points._Q7711701TriggerPoint_.rot, true, false, 3, nil, 0, 0)
    actorMgr:CreateActorWithPos("Q7711701Trigger", "Actor/Gadget/Q7711701Trigger", 70900002, 0, points._Q7711701TriggerPoint_.pos, points._Q7711701TriggerPoint_.rot, true, false, 3, nil, 0, 0)
    actorMgr:CreateActorWithPos("Q7711701Trigger", "Actor/Gadget/Q7711701Trigger", 70900002, 0, points._Q7711701TriggerPoint_.pos, points._Q7711701TriggerPoint_.rot, true, false, 3, nil, 0, 0)
end

function Quest77117:OnSubFinish7711701(arg1)
    print("OnSubFinish7711701")
end

function Quest77117:OnSubStart7711702(arg1)
    print("OnSubStart7711702")
    actorMgr:CreateActorWithPos("Q7711702Trigger", "Actor/Gadget/Q7711702Trigger", 70900002, 0, points._Q7711702TriggerPoint_.pos, points._Q7711702TriggerPoint_.rot, true, false, 3, nil, 0, 77117)
end

function Quest77117:OnSubFinish7711702(arg1)
    print("OnSubFinish7711702")
end

function Quest77117:OnSubStart7711703(arg1)
    print("OnSubStart7711703")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711703(arg1)
    print("OnSubFinish7711703")
end

function Quest77117:OnSubStart7711704(arg1)
    print("OnSubStart7711704")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711704(arg1)
    print("OnSubFinish7711704")
end

function Quest77117:OnSubStart7711705(arg1)
    print("OnSubStart7711705")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711705(arg1)
    print("OnSubFinish7711705")
end

function Quest77117:OnSubStart7711706(arg1)
    print("OnSubStart7711706")
end

function Quest77117:OnSubFinish7711706(arg1)
    print("OnSubFinish7711706")
end

function Quest77117:OnSubStart7711707(arg1)
    print("OnSubStart7711707")
    this:CreateQuestNpc(arg1, npcs.Paimon.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711707(arg1)
    print("OnSubFinish7711707")
end

function Quest77117:OnSubStart7711708(arg1)
    print("OnSubStart7711708")
    actorMgr:CreateActorWithPos("Q7711708Trigger", "Actor/Gadget/Q7711708Trigger", 70900002, 0, points._Q7711708TriggerPoint_.pos, points._Q7711708TriggerPoint_.rot, true, false, 3, nil, 0, 77117)
end

function Quest77117:OnSubFinish7711708(arg1)
    print("OnSubFinish7711708")
end

function Quest77117:OnSubStart7711709(arg1)
    print("OnSubStart7711709")
end

function Quest77117:OnSubFinish7711709(arg1)
    print("OnSubFinish7711709")
end

function Quest77117:OnSubStart7711710(arg1)
    print("OnSubStart7711710")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711710(arg1)
    print("OnSubFinish7711710")
end

function Quest77117:OnSubStart7711711(arg1)
    print("OnSubStart7711711")
end

function Quest77117:OnSubFinish7711711(arg1)
    print("OnSubFinish7711711")
end

function Quest77117:OnSubStart7711712(arg1)
    print("OnSubStart7711712")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711712(arg1)
    print("OnSubFinish7711712")
end

function Quest77117:OnSubStart7711713(arg1)
    print("OnSubStart7711713")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711713(arg1)
    print("OnSubFinish7711713")
end

function Quest77117:OnSubStart7711714(arg1)
    print("OnSubStart7711714")
end

function Quest77117:OnSubFinish7711714(arg1)
    print("OnSubFinish7711714")
end

function Quest77117:OnSubStart7711715(arg1)
    print("OnSubStart7711715")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711715(arg1)
    print("OnSubFinish7711715")
end

function Quest77117:OnSubStart7711716(arg1)
    print("OnSubStart7711716")
end

function Quest77117:OnSubFinish7711716(arg1)
    print("OnSubFinish7711716")
end

function Quest77117:OnSubStart7711717(arg1)
    print("OnSubStart7711717")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711717(arg1)
    print("OnSubFinish7711717")
end

function Quest77117:OnSubStart7711718(arg1)
    print("OnSubStart7711718")
    actorMgr:CreateActorWithPos("Q7711718Trigger", "Actor/Gadget/Q7711718Trigger", 70900002, 0, points._Q7711718TriggerPoint_.pos, points._Q7711718TriggerPoint_.rot, true, false, 3, nil, 0, 77117)
end

function Quest77117:OnSubFinish7711718(arg1)
    print("OnSubFinish7711718")
end

function Quest77117:OnSubStart7711719(arg1)
    print("OnSubStart7711719")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711719(arg1)
    print("OnSubFinish7711719")
end

function Quest77117:OnSubStart7711720(arg1)
    print("OnSubStart7711720")
end

function Quest77117:OnSubFinish7711720(arg1)
    print("OnSubFinish7711720")
end

function Quest77117:OnSubStart7711721(arg1)
    print("OnSubStart7711721")
end

function Quest77117:OnSubFinish7711721(arg1)
    print("OnSubFinish7711721")
end

function Quest77117:OnSubStart7711722(arg1)
    print("OnSubStart7711722")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711722(arg1)
    print("OnSubFinish7711722")
end

function Quest77117:OnSubStart7711723(arg1)
    print("OnSubStart7711723")
end

function Quest77117:OnSubFinish7711723(arg1)
    print("OnSubFinish7711723")
end

function Quest77117:OnSubStart7711724(arg1)
    print("OnSubStart7711724")
    actorMgr:CreateActorWithPos("Q7711724Trigger", "Actor/Gadget/Q7711724Trigger", 70900002, 0, points._Q7711724TriggerPoint_.pos, points._Q7711724TriggerPoint_.rot, true, false, 3, nil, 0, 77117)
end

function Quest77117:OnSubFinish7711724(arg1)
    print("OnSubFinish7711724")
end

function Quest77117:OnSubStart7711725(arg1)
    print("OnSubStart7711725")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711725(arg1)
    print("OnSubFinish7711725")
end

function Quest77117:OnSubStart7711726(arg1)
    print("OnSubStart7711726")
end

function Quest77117:OnSubFinish7711726(arg1)
    print("OnSubFinish7711726")
end

function Quest77117:OnSubStart7711727(arg1)
    print("OnSubStart7711727")
end

function Quest77117:OnSubFinish7711727(arg1)
    print("OnSubFinish7711727")
end

function Quest77117:OnSubStart7711728(arg1)
    print("OnSubStart7711728")
    this:CreateQuestNpc(arg1, npcs.Npc22426.id, 0, false, 0)
end

function Quest77117:OnSubFinish7711728(arg1)
    print("OnSubFinish7711728")
end

return Quest77117
