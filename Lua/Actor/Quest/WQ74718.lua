require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest74718 = class("Quest74718", QuestActorProxy)
Quest74718.defaultAlias = "Quest74718"
local clientData
local this
local mainID
local actorAlias
local npcs

function Quest74718:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    npcs = clientData.Npcs
end

function Quest74718:OnSubStartHandlerBuild()
    self.subStartHandlers = {["7471801"] = self.OnSubStart7471801}
end

function Quest74718:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {["7471801"] = self.OnSubFinish7471801}
end

function Quest74718:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest74718:Start()
    print("Start")
end

function Quest74718:OnDestroy()
    print("OnDestroy")
end

function Quest74718:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest74718:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest74718:OnMainCanceled(arg1)
    print("OnMainCanceled")
    this:SafeDestroyQuestNpc(npcs.Npc31727.alias, 3)
    this:RecycleAllRes()
end

function Quest74718:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest74718:NpcDestroyImmediately(arg1, arg2)
    this:DestroyQuestNpcActor(arg2, arg1)
end

function Quest74718:OnSubStart7471801(arg1)
    print("OnSubStart7471801")
    this:CreateQuestNpc(arg1, npcs.Npc31727.id, 0, false, 0)
    this:GetQuestNpcActor(npcs.Npc31727.alias, 74718):DoFreeStyle(1190, true, nil, true, true, false, false)
end

function Quest74718:OnSubFinish7471801(arg1)
    print("OnSubFinish7471801")
    this:ShowBlackScreenWithDialogText(0.5, 1.5, 0.5, function(arg1)
        this:NpcDestroyImmediately(3, npcs.Npc31727.alias)
    end, nil, nil, 0, false, true)
end

return Quest74718
