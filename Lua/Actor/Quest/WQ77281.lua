require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77281 = class("Quest77281", QuestActorProxy)
Quest77281.defaultAlias = "Quest77281"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77281:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77281:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7728104"] = self.OnSubStart7728104,
        ["7728101"] = self.OnSubStart7728101,
        ["7728102"] = self.OnSubStart7728102,
        ["7728103"] = self.OnSubStart7728103
    }
end

function Quest77281:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7728104"] = self.OnSubFinish7728104,
        ["7728101"] = self.OnSubFinish7728101,
        ["7728102"] = self.OnSubFinish7728102,
        ["7728103"] = self.OnSubFinish7728103
    }
end

function Quest77281:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7728102"] = self.OnSubFailed7728102}
end

function Quest77281:Start()
    print("Start")
end

function Quest77281:OnDestroy()
    print("OnDestroy")
end

function Quest77281:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77281:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77281:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77281:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77281:OnSubStart7728104(arg1)
    print("OnSubStart7728104")
    actorUtils.FinishQuestWithParam({false}, {7728104})
end

function Quest77281:OnSubFinish7728104(arg1)
    print("OnSubFinish7728104")
end

function Quest77281:OnSubStart7728101(arg1)
    print("OnSubStart7728101")
end

function Quest77281:OnSubFinish7728101(arg1)
    print("OnSubFinish7728101")
    this:TransmitPlayerByData(arg1, 1, datas.TransmitData7728101, nil, nil, nil)
end

function Quest77281:OnSubStart7728102(arg1)
    print("OnSubStart7728102")
    this:NotifyTo(npcs.Npc3677.alias, 1, true)
end

function Quest77281:OnSubFinish7728102(arg1)
    print("OnSubFinish7728102")
    this:LightNotifyTo(npcs.Npc3677.alias, 0, true)
end

function Quest77281:OnSubFailed7728102(arg1)
    print("OnSubFailed7728102")
    this:RecycleAllRes()
    this:LightNotifyTo(npcs.Npc3677.alias, 0, true)
end

function Quest77281:OnSubStart7728103(arg1)
    print("OnSubStart7728103")
    actorUtils.FinishQuestWithParam({false}, {7728103})
end

function Quest77281:OnSubFinish7728103(arg1)
    print("OnSubFinish7728103")
end

return Quest77281
