require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77280 = class("Quest77280", QuestActorProxy)
Quest77280.defaultAlias = "Quest77280"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77280:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77280:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7728004"] = self.OnSubStart7728004,
        ["7728001"] = self.OnSubStart7728001,
        ["7728002"] = self.OnSubStart7728002,
        ["7728003"] = self.OnSubStart7728003
    }
end

function Quest77280:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7728004"] = self.OnSubFinish7728004,
        ["7728001"] = self.OnSubFinish7728001,
        ["7728002"] = self.OnSubFinish7728002,
        ["7728003"] = self.OnSubFinish7728003
    }
end

function Quest77280:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7728002"] = self.OnSubFailed7728002}
end

function Quest77280:Start()
    print("Start")
end

function Quest77280:OnDestroy()
    print("OnDestroy")
end

function Quest77280:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77280:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77280:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77280:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77280:OnSubStart7728004(arg1)
    print("OnSubStart7728004")
    actorUtils.FinishQuestWithParam({false}, {7728004})
end

function Quest77280:OnSubFinish7728004(arg1)
    print("OnSubFinish7728004")
end

function Quest77280:OnSubStart7728001(arg1)
    print("OnSubStart7728001")
end

function Quest77280:OnSubFinish7728001(arg1)
    print("OnSubFinish7728001")
    this:TransmitPlayerByData(arg1, 1, datas.TransmitData7728001, nil, nil, nil)
end

function Quest77280:OnSubStart7728002(arg1)
    print("OnSubStart7728002")
    this:NotifyTo(npcs.Npc3677.alias, 1, true)
end

function Quest77280:OnSubFinish7728002(arg1)
    print("OnSubFinish7728002")
    this:LightNotifyTo(npcs.Npc3677.alias, 0, true)
end

function Quest77280:OnSubFailed7728002(arg1)
    print("OnSubFailed7728002")
    this:RecycleAllRes()
    this:LightNotifyTo(npcs.Npc3677.alias, 0, true)
end

function Quest77280:OnSubStart7728003(arg1)
    print("OnSubStart7728003")
    actorUtils.FinishQuestWithParam({false}, {7728003})
end

function Quest77280:OnSubFinish7728003(arg1)
    print("OnSubFinish7728003")
end

return Quest77280
